<?php

namespace App\Models;

use CodeIgniter\Database\ResultInterface;
use CodeIgniter\Model;

/**
 * Tuma Payment Model
 * 
 * Handles database operations for Tuma payment records and their relationships
 */
class Tuma_payment extends Model
{
    protected $table = 'tuma_pos_tuma_payments';
    protected $primaryKey = 'tuma_payment_id';
    protected $useAutoIncrement = true;
    protected $useSoftDeletes = false;
    protected $allowedFields = [
        'sale_id',
        'phone',
        'amount',
        'merchant_request_id',
        'checkout_request_id',
        'mpesa_receipt_number',
        'status',
        'result_code',
        'result_description',
        'description',
        'created_at',
        'updated_at'
    ];

    /**
     * Save a new payment record
     * 
     * @param array $data Payment data
     * @return bool|int
     */
    public function save_payment(array $data)
    {
        $builder = $this->db->table($this->table);
        
        if ($builder->insert($data)) {
            $insert_id = $this->db->insertID();
            log_message('info', 'Tuma: Payment saved with ID: ' . $insert_id);
            return $insert_id;
        }
        
        log_message('error', 'Tuma: Failed to save payment - ' . $this->db->error()['message']);
        return false;
    }

    /**
     * Get payment by merchant request ID
     * 
     * @param string $merchant_request_id
     * @return object|null
     */
    public function get_by_merchant_request_id(string $merchant_request_id): ?object
    {
        $builder = $this->db->table($this->table);
        $builder->where('merchant_request_id', $merchant_request_id);
        
        $result = $builder->get();
        
        if ($result->getNumRows() > 0) {
            return $result->getRow();
        }
        
        return null;
    }

    /**
     * Get payment by checkout request ID
     * 
     * @param string $checkout_request_id
     * @return object|null
     */
    public function get_by_checkout_request_id(string $checkout_request_id): ?object
    {
        $builder = $this->db->table($this->table);
        $builder->where('checkout_request_id', $checkout_request_id);
        
        $result = $builder->get();
        
        if ($result->getNumRows() > 0) {
            return $result->getRow();
        }
        
        return null;
    }

    /**
     * Get all payments for a sale
     * 
     * @param int $sale_id
     * @return array
     */
    public function get_by_sale_id(int $sale_id): array
    {
        $builder = $this->db->table($this->table);
        $builder->where('sale_id', $sale_id);
        $builder->orderBy('created_at', 'DESC');
        
        return $builder->get()->getResult();
    }

    /**
     * Update payment by request ID
     * 
     * @param string|null $merchant_request_id
     * @param string|null $checkout_request_id
     * @param array $data
     * @return bool
     */
    public function update_by_request_id(?string $merchant_request_id, ?string $checkout_request_id, array $data): bool
    {
        $builder = $this->db->table($this->table);
        
        if ($merchant_request_id) {
            $builder->where('merchant_request_id', $merchant_request_id);
        } elseif ($checkout_request_id) {
            $builder->where('checkout_request_id', $checkout_request_id);
        } else {
            return false;
        }
        
        return $builder->update($data);
    }

    /**
     * Update sale_id for a payment by checkout_request_id
     * 
     * @param string $checkout_request_id
     * @param int $sale_id
     * @return bool
     */
    public function update_sale_id_by_checkout_request_id(string $checkout_request_id, int $sale_id): bool
    {
        $builder = $this->db->table($this->table);
        $builder->where('checkout_request_id', $checkout_request_id);
        
        return $builder->update(['sale_id' => $sale_id, 'updated_at' => date('Y-m-d H:i:s')]);
    }

    /**
     * Get successful payments for a sale
     * 
     * @param int $sale_id
     * @return array
     */
    public function get_successful_payments(int $sale_id): array
    {
        $builder = $this->db->table($this->table);
        $builder->where('sale_id', $sale_id);
        $builder->where('status', 'completed');
        $builder->where('result_code', 0);
        $builder->orderBy('created_at', 'DESC');
        
        return $builder->get()->getResultArray();
    }

    /**
     * Get total amount paid via Tuma for a sale
     * 
     * @param int $sale_id
     * @return float
     */
    public function get_total_paid(int $sale_id): float
    {
        $builder = $this->db->table($this->table);
        $builder->selectSum('amount');
        $builder->where('sale_id', $sale_id);
        $builder->where('status', 'completed');
        $builder->where('result_code', 0);
        
        $result = $builder->get()->getRow();
        
        return (float) ($result->amount ?? 0);
    }

    /**
     * Check if a payment exists with the given merchant request ID
     * 
     * @param string $merchant_request_id
     * @return bool
     */
    public function exists(string $merchant_request_id): bool
    {
        $builder = $this->db->table($this->table);
        $builder->where('merchant_request_id', $merchant_request_id);
        
        return $builder->countAllResults() > 0;
    }

    /**
     * Get pending payments (for status checking)
     * 
     * @param int $minutes_old Maximum age in minutes
     * @return array
     */
    public function get_pending_payments(int $minutes_old = 30): array
    {
        $builder = $this->db->table($this->table);
        $builder->where('status', 'pending');
        $builder->where('created_at >=', date('Y-m-d H:i:s', strtotime("-{$minutes_old} minutes")));
        $builder->orderBy('created_at', 'ASC');
        
        return $builder->get()->getResultArray();
    }

    /**
     * Get all payments with pagination
     * 
     * @param int $limit
     * @param int $offset
     * @return ResultInterface
     */
    public function get_all_payments(int $limit = 100, int $offset = 0): ResultInterface
    {
        $builder = $this->db->table($this->table);
        $builder->orderBy('created_at', 'DESC');
        $builder->limit($limit, $offset);
        
        return $builder->get();
    }
}
