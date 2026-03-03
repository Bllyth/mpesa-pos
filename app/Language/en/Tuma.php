<?php

return [
    // Payment method name
    'tuma' => 'Tuma (M-Pesa)',
    'tuma_mobile_money' => 'Tuma Mobile Money',
    
    // Configuration
    'config_title' => 'Tuma Payment Gateway',
    'config_description' => 'Configure Tuma payment gateway for M-Pesa STK Push payments',
    'enabled' => 'Enable Tuma Payments',
    'email' => 'Tuma Account Email',
    'email_placeholder' => 'your_company_email@gmail.com',
    'api_key' => 'Tuma API Key',
    'api_key_placeholder' => 'Enter your Tuma API key',
    'api_key_help' => 'Your API key from Tuma dashboard. This will be stored encrypted.',
    'callback_url' => 'Callback URL',
    'callback_url_help' => 'URL where Tuma will send payment notifications. Leave empty for default.',
    'test_connection' => 'Test Connection',
    'test_success' => 'Successfully connected to Tuma API',
    'test_failed' => 'Failed to connect to Tuma API',
    
    // Payment initiation
    'initiate_payment' => 'Pay via M-Pesa',
    'phone_number' => 'M-Pesa Number',
    'phone_placeholder' => '07XXXXXXXX or 254XXXXXXXXX',
    'phone_required' => 'Phone number is required',
    'phone_invalid' => 'Invalid phone number format. Use format: 07XXXXXXXX or 254XXXXXXXXX',
    'invalid_amount' => 'Amount must be greater than zero',
    'amount' => 'Amount',
    
    // Payment status
    'payment_pending' => 'Payment pending. Please check your phone for the M-Pesa prompt.',
    'payment_success' => 'Payment successful',
    'payment_failed' => 'Payment failed',
    'payment_cancelled' => 'Payment was cancelled',
    'payment_timeout' => 'Payment request timed out',
    
    // Status messages
    'status_pending' => 'Pending',
    'status_completed' => 'Completed',
    'status_failed' => 'Failed',
    'status_cancelled' => 'Cancelled',
    
    // Errors
    'not_enabled' => 'Tuma payment gateway is not enabled',
    'not_configured' => 'Tuma payment gateway is not configured. Please configure API credentials.',
    'auth_failed' => 'Failed to authenticate with Tuma API',
    'stk_push_failed' => 'Failed to initiate M-Pesa payment',
    'connection_error' => 'Unable to connect to Tuma API. Please try again.',
    
    // Receipt/Transaction info
    'receipt_number' => 'M-Pesa Receipt',
    'transaction_id' => 'Transaction ID',
    'merchant_request_id' => 'Merchant Request ID',
    'checkout_request_id' => 'Checkout Request ID',
    'payment_time' => 'Payment Time',
    
    // History
    'payment_history' => 'Tuma Payment History',
    'no_payments' => 'No Tuma payments found for this sale',
    
    // Instructions
    'instructions' => 'Enter your M-Pesa number to receive a payment prompt on your phone.',
    'waiting_prompt' => 'Waiting for M-Pesa prompt...',
    'enter_pin' => 'Please enter your M-Pesa PIN on your phone to complete the payment.',
    
    // Buttons
    'pay_now' => 'Send M-Pesa Prompt',
    'cancel' => 'Cancel',
    'retry' => 'Retry',
    'check_status' => 'Check Status',
    
    // Config saved
    'config_saved' => 'Tuma configuration saved successfully',
    'config_save_failed' => 'Failed to save Tuma configuration'
];
