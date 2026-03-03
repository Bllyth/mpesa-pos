<?php

namespace App\Controllers;

use App\Libraries\Tuma_lib;
use App\Models\Appconfig;
use App\Models\Tuma_payment;
use Config\OSPOS;
use Config\Services;
use ReflectionException;

/**
 * Tuma Payment Gateway Controller
 * 
 * Handles Tuma payment API endpoints and callbacks
 */
class Tuma extends Secure_Controller
{
    private Tuma_lib $tuma_lib;
    private Tuma_payment $tuma_payment;
    private Appconfig $appconfig;
    private array $config;

    public function __construct()
    {
        parent::__construct('sales');

        $this->tuma_lib = new Tuma_lib();
        $this->tuma_payment = model(Tuma_payment::class);
        $this->appconfig = model(Appconfig::class);
        $this->config = config(OSPOS::class)->settings;
    }

    /**
     * Initiate STK Push payment
     * POST /tuma/initiate
     */
    public function postInitiate(): void
    {
        $amount = (float) $this->request->getPost('amount');
        $phone = $this->request->getPost('phone', FILTER_SANITIZE_FULL_SPECIAL_CHARS);
        $sale_id = $this->request->getPost('sale_id', FILTER_SANITIZE_NUMBER_INT);
        $description = $this->request->getPost('description', FILTER_SANITIZE_FULL_SPECIAL_CHARS);

        if (empty($phone)) {
            echo json_encode([
                'success' => false,
                'message' => lang('Tuma.phone_required')
            ]);
            return;
        }

        if ($amount <= 0) {
            echo json_encode([
                'success' => false,
                'message' => lang('Tuma.invalid_amount')
            ]);
            return;
        }

        // Format description
        if (empty($description)) {
            $description = 'Payment for Sale #' . ($sale_id ?? 'N/A');
        }

        // Initiate STK Push
        $result = $this->tuma_lib->initiate_stk_push($amount, $phone, $description);

        if ($result['success']) {
            // Log the payment attempt
            $payment_data = [
                'sale_id' => $sale_id,
                'phone' => $this->tuma_lib->format_phone_number($phone),
                'amount' => $amount,
                'merchant_request_id' => $result['data']['merchant_request_id'] ?? null,
                'checkout_request_id' => $result['data']['checkout_request_id'] ?? null,
                'mpesa_receipt_number' => $result['data']['mpesa_receipt_number'] ?? null,
                'status' => $result['data']['status'] ?? 'pending',
                'description' => $description,
                'created_at' => date('Y-m-d H:i:s')
            ];

            $this->tuma_payment->save_payment($payment_data);
        }

        echo json_encode($result);
    }

    /**
     * Handle callback from Tuma API
     * POST /tuma/callback
     * This endpoint should be publicly accessible (no auth required)
     */
    public function postCallback(): void
    {
        // Get raw JSON input
        $json = file_get_contents('php://input');
        $payload = json_decode($json, true);

        if (!$payload) {
            log_message('error', 'Tuma Callback: Invalid JSON payload');
            http_response_code(400);
            echo json_encode(['success' => false, 'message' => 'Invalid payload']);
            return;
        }

        log_message('info', 'Tuma Callback received: ' . $json);

        // Process the callback
        $result = $this->tuma_lib->process_callback($payload);

        // Update payment record
        $merchant_request_id = $result['merchant_request_id'] ?? null;
        $checkout_request_id = $result['checkout_request_id'] ?? null;

        if ($merchant_request_id || $checkout_request_id) {
            $update_data = [
                'status' => $result['status'],
                'mpesa_receipt_number' => $result['mpesa_receipt_number'] ?? null,
                'result_code' => $result['result_code'] ?? ($result['success'] ? 0 : -1),
                'result_description' => $result['message'],
                'updated_at' => date('Y-m-d H:i:s')
            ];

            $this->tuma_payment->update_by_request_id($merchant_request_id, $checkout_request_id, $update_data);
        }

        echo json_encode(['success' => true, 'message' => 'Callback processed']);
    }

    /**
     * Check payment status
     * GET /tuma/status/{checkout_request_id}
     */
    public function getStatus(string $checkout_request_id = ''): void
    {
        if (empty($checkout_request_id)) {
            echo json_encode([
                'success' => false,
                'message' => 'Checkout request ID is required'
            ]);
            return;
        }

        $payment = $this->tuma_payment->get_by_checkout_request_id($checkout_request_id);

        if (!$payment) {
            // Payment record not found - return pending status so polling continues
            echo json_encode([
                'success' => true,
                'data' => [
                    'status' => 'pending',
                    'checkout_request_id' => $checkout_request_id
                ]
            ]);
            return;
        }

        // Return payment data with proper field names for JavaScript
        echo json_encode([
            'success' => true,
            'data' => [
                'status' => $payment->status ?? 'pending',
                'result_code' => isset($payment->result_code) ? (int)$payment->result_code : null,
                'result_desc' => $payment->result_description ?? null,
                'mpesa_receipt_number' => $payment->mpesa_receipt_number ?? null,
                'amount' => $payment->amount ?? null,
                'checkout_request_id' => $payment->checkout_request_id ?? null,
                'merchant_request_id' => $payment->merchant_request_id ?? null
            ]
        ]);
    }

    /**
     * Get payment history for a sale
     * GET /tuma/history/{sale_id}
     */
    public function getHistory(int $sale_id = 0): void
    {
        if ($sale_id <= 0) {
            echo json_encode([
                'success' => false,
                'message' => 'Valid sale ID is required'
            ]);
            return;
        }

        $payments = $this->tuma_payment->get_by_sale_id($sale_id);

        echo json_encode([
            'success' => true,
            'data' => $payments
        ]);
    }

    /**
     * Test Tuma API connection
     * POST /tuma/test
     */
    public function postTest(): void
    {
        $result = $this->tuma_lib->test_connection();
        echo json_encode($result);
    }

    /**
     * Save Tuma configuration
     * POST /tuma/saveConfig
     * @throws ReflectionException
     */
    public function postSaveConfig(): void
    {
        $tuma_enabled = $this->request->getPost('tuma_enabled') != null;
        $tuma_email = $this->request->getPost('tuma_email', FILTER_SANITIZE_EMAIL);
        $tuma_api_key = $this->request->getPost('tuma_api_key', FILTER_SANITIZE_FULL_SPECIAL_CHARS);
        $tuma_callback_url = $this->request->getPost('tuma_callback_url', FILTER_SANITIZE_URL);

        // Encrypt API key if provided
        $encrypted_api_key = '';
        if (!empty($tuma_api_key)) {
            if (check_encryption()) {
                $encrypter = Services::encrypter();
                $encrypted_api_key = $encrypter->encrypt($tuma_api_key);
            } else {
                $encrypted_api_key = $tuma_api_key;
            }
        }

        $batch_save_data = [
            'tuma_enabled' => $tuma_enabled ? '1' : '0',
            'tuma_email' => strtolower($tuma_email),
            'tuma_callback_url' => $tuma_callback_url ?: base_url('tuma/callback')
        ];

        // Only update API key if a new one was provided
        if (!empty($tuma_api_key)) {
            $batch_save_data['tuma_api_key'] = $encrypted_api_key;
        }

        $success = $this->appconfig->batch_save($batch_save_data);

        echo json_encode([
            'success' => $success,
            'message' => lang($success ? 'Config.saved_successfully' : 'Config.saved_unsuccessfully')
        ]);
    }
}
