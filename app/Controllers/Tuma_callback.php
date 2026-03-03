<?php

namespace App\Controllers;

use App\Libraries\Tuma_lib;
use App\Models\Tuma_payment;
use CodeIgniter\Controller;

/**
 * Tuma Callback Controller
 * 
 * Handles public callbacks from Tuma API (no authentication required)
 */
class Tuma_callback extends Controller
{
    private Tuma_lib $tuma_lib;
    private Tuma_payment $tuma_payment;

    public function __construct()
    {
        $this->tuma_lib = new Tuma_lib();
        $this->tuma_payment = model(Tuma_payment::class);
    }

    /**
     * Handle callback from Tuma API
     * POST /tuma/callback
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
}
