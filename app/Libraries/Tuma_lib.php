<?php

namespace App\Libraries;

use Config\OSPOS;
use Config\Services;
use CodeIgniter\HTTP\CURLRequest;

/**
 * Tuma Payment Gateway Library
 * 
 * Handles authentication and STK push payments via Tuma API
 * API Documentation: https://api.tuma.co.ke
 */
class Tuma_lib
{
    private const API_BASE_URL = 'https://api.tuma.co.ke';
    private const AUTH_ENDPOINT = '/auth/token';
    private const STK_PUSH_ENDPOINT = '/payment/stk-push';

    private array $config;
    private ?string $token = null;
    private ?string $lastError = null;
    private CURLRequest $client;

    public function __construct()
    {
        $this->config = config(OSPOS::class)->settings;
        $this->client = Services::curlrequest([
            'timeout' => 30,
            'connect_timeout' => 10
        ]);
    }

    /**
     * Check if Tuma payment gateway is enabled
     */
    public function is_enabled(): bool
    {
        return isset($this->config['tuma_enabled']) && $this->config['tuma_enabled'] == '1';
    }

    /**
     * Get the configured email for Tuma API
     */
    public function get_email(): string
    {
        return $this->config['tuma_email'] ?? '';
    }

    /**
     * Get the configured API key for Tuma API (decrypted)
     */
    public function get_api_key(): string
    {
        if (!isset($this->config['tuma_api_key']) || empty($this->config['tuma_api_key'])) {
            return '';
        }

        if (check_encryption()) {
            $encrypter = Services::encrypter();
            try {
                return $encrypter->decrypt($this->config['tuma_api_key']);
            } catch (\Exception $e) {
                log_message('error', 'Tuma: Failed to decrypt API key: ' . $e->getMessage());
                return '';
            }
        }

        return $this->config['tuma_api_key'];
    }

    /**
     * Get the callback URL for Tuma payments
     */
    public function get_callback_url(): string
    {
        return $this->config['tuma_callback_url'] ?? base_url('tuma/callback');
    }

    /**
     * Get the last error message
     */
    public function get_last_error(): ?string
    {
        return $this->lastError;
    }

    /**
     * Authenticate with Tuma API and get access token
     */
    public function authenticate(): bool
    {
        $email = $this->get_email();
        $api_key = $this->get_api_key();

        if (empty($email) || empty($api_key)) {
            $this->lastError = 'Tuma API credentials not configured';
            log_message('error', 'Tuma: ' . $this->lastError);
            return false;
        }

        try {
            $response = $this->client->post(self::API_BASE_URL . self::AUTH_ENDPOINT, [
                'headers' => [
                    'Content-Type' => 'application/json',
                    'Accept' => 'application/json'
                ],
                'json' => [
                    'email' => $email,
                    'api_key' => $api_key
                ]
            ]);

            $body = json_decode($response->getBody(), true);

            if ($response->getStatusCode() === 200 && isset($body['success']) && $body['success'] === true) {
                $this->token = $body['data']['token'] ?? null;
                
                if ($this->token) {
                    log_message('info', 'Tuma: Authentication successful');
                    return true;
                }
            }

            $this->lastError = $body['message'] ?? 'Authentication failed';
            log_message('error', 'Tuma: ' . $this->lastError);
            return false;

        } catch (\Exception $e) {
            $this->lastError = 'Authentication request failed: ' . $e->getMessage();
            log_message('error', 'Tuma: ' . $this->lastError);
            return false;
        }
    }

    /**
     * Initiate STK Push payment
     * 
     * @param float $amount Payment amount
     * @param string $phone Phone number in format 254XXXXXXXXX
     * @param string $description Payment description
     * @param string|null $callback_url Optional custom callback URL
     * @return array Response array with status and data
     */
    public function initiate_stk_push(float $amount, string $phone, string $description, ?string $callback_url = null): array
    {
        if (!$this->is_enabled()) {
            return [
                'success' => false,
                'message' => 'Tuma payment gateway is not enabled'
            ];
        }

        // Authenticate if we don't have a token
        if (!$this->token && !$this->authenticate()) {
            return [
                'success' => false,
                'message' => $this->lastError ?? 'Authentication failed'
            ];
        }

        // Validate phone number format
        $phone = $this->format_phone_number($phone);
        if (!$phone) {
            return [
                'success' => false,
                'message' => 'Invalid phone number format. Use format: 254XXXXXXXXX'
            ];
        }

        // Validate amount
        if ($amount <= 0) {
            return [
                'success' => false,
                'message' => 'Amount must be greater than zero'
            ];
        }

        $callback = $callback_url ?? $this->get_callback_url();

        try {
            $response = $this->client->post(self::API_BASE_URL . self::STK_PUSH_ENDPOINT, [
                'headers' => [
                    'Content-Type' => 'application/json',
                    'Accept' => 'application/json',
                    'Authorization' => 'Bearer ' . $this->token
                ],
                'json' => [
                    'amount' => $amount,
                    'phone' => $phone,
                    'callback_url' => $callback,
                    'description' => $description
                ]
            ]);

            $body = json_decode($response->getBody(), true);
            $status_code = $response->getStatusCode();

            // Check for successful response
            if ($status_code === 200 || $status_code === 201) {
                // Check if this is an STK push initiation response (has success: true and data with request IDs)
                if (isset($body['success']) && $body['success'] === true && isset($body['data'])) {
                    // STK Push initiated successfully - waiting for customer to complete
                    log_message('info', 'Tuma: STK Push initiated - Checkout: ' . ($body['data']['checkout_request_id'] ?? 'N/A'));
                    return [
                        'success' => true,
                        'message' => $body['message'] ?? 'Payment request sent. Complete payment on your phone.',
                        'data' => [
                            'status' => 'pending',
                            'merchant_request_id' => $body['data']['merchant_request_id'] ?? null,
                            'checkout_request_id' => $body['data']['checkout_request_id'] ?? null,
                            'customer_message' => $body['data']['customer_message'] ?? null,
                            'amount' => $amount
                        ]
                    ];
                }
                
                // Check if this is a completed payment response (callback format)
                $result_code = $body['result_code'] ?? -1;
                if ($result_code === 0 && isset($body['status']) && $body['status'] === 'completed') {
                    log_message('info', 'Tuma: Payment completed - Receipt: ' . ($body['mpesa_receipt_number'] ?? 'N/A'));
                    return [
                        'success' => true,
                        'message' => $body['result_desc'] ?? 'Payment processed successfully',
                        'data' => [
                            'status' => 'completed',
                            'merchant_request_id' => $body['merchant_request_id'] ?? null,
                            'checkout_request_id' => $body['checkout_request_id'] ?? null,
                            'mpesa_receipt_number' => $body['mpesa_receipt_number'] ?? null,
                            'amount' => $body['amount'] ?? $amount,
                            'timestamp' => $body['timestamp'] ?? date('Y-m-d H:i:s')
                        ]
                    ];
                }
                
                // Payment failed
                $failure_reason = $body['failure_reason'] ?? $body['result_desc'] ?? $body['message'] ?? 'Payment failed';
                log_message('error', 'Tuma: STK Push failed - ' . $failure_reason);
                return [
                    'success' => false,
                    'message' => $failure_reason,
                    'data' => [
                        'status' => $body['status'] ?? 'failed',
                        'result_code' => $result_code,
                        'merchant_request_id' => $body['merchant_request_id'] ?? null,
                        'checkout_request_id' => $body['checkout_request_id'] ?? null
                    ]
                ];
            }

            $this->lastError = $body['message'] ?? 'STK Push request failed';
            log_message('error', 'Tuma: ' . $this->lastError);
            return [
                'success' => false,
                'message' => $this->lastError
            ];

        } catch (\Exception $e) {
            $this->lastError = 'STK Push request failed: ' . $e->getMessage();
            log_message('error', 'Tuma: ' . $this->lastError);
            return [
                'success' => false,
                'message' => $this->lastError
            ];
        }
    }

    /**
     * Format phone number to Kenyan format (254XXXXXXXXX)
     * 
     * @param string $phone Input phone number
     * @return string|false Formatted phone number or false if invalid
     */
    public function format_phone_number(string $phone)
    {
        // Remove any spaces, dashes, or other characters
        $phone = preg_replace('/[^0-9]/', '', $phone);

        // Handle different formats
        if (strlen($phone) === 9 && substr($phone, 0, 1) === '7') {
            // Format: 7XXXXXXXX -> 254XXXXXXXXX
            return '254' . $phone;
        } elseif (strlen($phone) === 10 && substr($phone, 0, 1) === '0') {
            // Format: 07XXXXXXXX -> 254XXXXXXXXX
            return '254' . substr($phone, 1);
        } elseif (strlen($phone) === 12 && substr($phone, 0, 3) === '254') {
            // Already in correct format
            return $phone;
        } elseif (strlen($phone) === 13 && substr($phone, 0, 4) === '+254') {
            // Format: +254XXXXXXXXX -> 254XXXXXXXXX
            return substr($phone, 1);
        }

        return false;
    }

    /**
     * Process callback from Tuma API
     * 
     * @param array $payload Callback payload
     * @return array Processed callback data
     */
    public function process_callback(array $payload): array
    {
        log_message('info', 'Tuma: Processing callback - ' . json_encode($payload));

        $result_code = $payload['result_code'] ?? -1;
        $status = $payload['status'] ?? 'unknown';

        if ($result_code === 0 && $status === 'completed') {
            return [
                'success' => true,
                'status' => 'completed',
                'merchant_request_id' => $payload['merchant_request_id'] ?? null,
                'checkout_request_id' => $payload['checkout_request_id'] ?? null,
                'mpesa_receipt_number' => $payload['mpesa_receipt_number'] ?? null,
                'amount' => $payload['amount'] ?? 0,
                'timestamp' => $payload['timestamp'] ?? date('Y-m-d H:i:s'),
                'message' => $payload['result_desc'] ?? 'Payment successful'
            ];
        }

        return [
            'success' => false,
            'status' => $status,
            'result_code' => $result_code,
            'merchant_request_id' => $payload['merchant_request_id'] ?? null,
            'checkout_request_id' => $payload['checkout_request_id'] ?? null,
            'message' => $payload['failure_reason'] ?? $payload['result_desc'] ?? 'Payment failed',
            'timestamp' => $payload['timestamp'] ?? date('Y-m-d H:i:s')
        ];
    }

    /**
     * Test connection to Tuma API
     * 
     * @return array Test result
     */
    public function test_connection(): array
    {
        if ($this->authenticate()) {
            return [
                'success' => true,
                'message' => 'Successfully connected to Tuma API'
            ];
        }

        return [
            'success' => false,
            'message' => $this->lastError ?? 'Failed to connect to Tuma API'
        ];
    }
}
