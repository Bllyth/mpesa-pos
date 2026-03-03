<?php
/**
 * Tuma Payment Modal View
 * Used for initiating M-Pesa STK Push payments during sales
 * 
 * @var float $amount
 * @var int $sale_id
 */
?>

<div class="modal fade" id="tuma_payment_modal" tabindex="-1" role="dialog" aria-labelledby="tumaPaymentModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="tumaPaymentModalLabel">
                    <span class="glyphicon glyphicon-phone"></span> <?= lang('Tuma.initiate_payment') ?>
                </h4>
            </div>
            <div class="modal-body">
                <div id="tuma_payment_form_container">
                    <p class="text-muted"><?= lang('Tuma.instructions') ?></p>
                    
                    <form id="tuma_payment_form" class="form-horizontal">
                        <input type="hidden" id="tuma_sale_id" name="sale_id" value="">
                        
                        <div class="form-group">
                            <label for="tuma_amount" class="col-sm-4 control-label"><?= lang('Tuma.amount') ?></label>
                            <div class="col-sm-8">
                                <div class="input-group">
                                    <span class="input-group-addon"><?= esc($config['currency_symbol'] ?? 'KES') ?></span>
                                    <input type="text" class="form-control" id="tuma_amount" name="amount" readonly>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="tuma_phone" class="col-sm-4 control-label"><?= lang('Tuma.phone_number') ?> <span class="text-danger">*</span></label>
                            <div class="col-sm-8">
                                <div class="input-group">
                                    <span class="input-group-addon"><span class="glyphicon glyphicon-phone"></span></span>
                                    <input type="tel" class="form-control" id="tuma_phone" name="phone" 
                                           placeholder="<?= lang('Tuma.phone_placeholder') ?>" required>
                                </div>
                                <span class="help-block text-muted small"><?= lang('Tuma.phone_placeholder') ?></span>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="tuma_description" class="col-sm-4 control-label"><?= lang('Common.description') ?></label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control" id="tuma_description" name="description" 
                                       placeholder="Payment description (optional)">
                            </div>
                        </div>
                    </form>
                </div>
                
                <div id="tuma_payment_status_container" style="display: none;">
                    <div class="text-center">
                        <div id="tuma_status_pending" style="display: none;">
                            <span class="glyphicon glyphicon-refresh glyphicon-spin" style="font-size: 48px; color: #337ab7;"></span>
                            <h4><?= lang('Tuma.waiting_prompt') ?></h4>
                            <p class="text-muted"><?= lang('Tuma.enter_pin') ?></p>
                        </div>
                        
                        <div id="tuma_status_success" style="display: none;">
                            <span class="glyphicon glyphicon-ok-circle" style="font-size: 48px; color: #5cb85c;"></span>
                            <h4><?= lang('Tuma.payment_success') ?></h4>
                            <div id="tuma_receipt_info" class="well well-sm text-left" style="margin-top: 15px;">
                                <p><strong><?= lang('Tuma.receipt_number') ?>:</strong> <span id="tuma_receipt_number"></span></p>
                                <p><strong><?= lang('Tuma.amount') ?>:</strong> <span id="tuma_paid_amount"></span></p>
                                <p><strong><?= lang('Tuma.payment_time') ?>:</strong> <span id="tuma_payment_time"></span></p>
                            </div>
                        </div>
                        
                        <div id="tuma_status_failed" style="display: none;">
                            <span class="glyphicon glyphicon-remove-circle" style="font-size: 48px; color: #d9534f;"></span>
                            <h4><?= lang('Tuma.payment_failed') ?></h4>
                            <p id="tuma_error_message" class="text-danger"></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal" id="tuma_cancel_btn">
                    <?= lang('Tuma.cancel') ?>
                </button>
                <button type="button" class="btn btn-primary" id="tuma_pay_btn">
                    <span class="glyphicon glyphicon-send"></span> <?= lang('Tuma.pay_now') ?>
                </button>
                <button type="button" class="btn btn-warning" id="tuma_retry_btn" style="display: none;">
                    <span class="glyphicon glyphicon-repeat"></span> <?= lang('Tuma.retry') ?>
                </button>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
var TumaPayment = {
    merchantRequestId: null,
    checkoutRequestId: null,
    checkStatusInterval: null,
    
    init: function() {
        var self = this;
        
        $('#tuma_pay_btn').click(function() {
            self.initiatePayment();
        });
        
        $('#tuma_retry_btn').click(function() {
            self.resetForm();
        });
        
        $('#tuma_payment_modal').on('hidden.bs.modal', function() {
            self.cleanup();
        });
    },
    
    show: function(amount, saleId) {
        this.resetForm();
        $('#tuma_amount').val(amount);
        $('#tuma_sale_id').val(saleId || '');
        $('#tuma_payment_modal').modal('show');
    },
    
    initiatePayment: function() {
        var self = this;
        var phone = $('#tuma_phone').val().trim();
        var amount = $('#tuma_amount').val();
        var saleId = $('#tuma_sale_id').val();
        var description = $('#tuma_description').val().trim();
        
        if (!phone) {
            $.notify({message: '<?= lang('Tuma.phone_required') ?>'}, {type: 'danger'});
            return;
        }
        
        // Show pending status
        this.showStatus('pending');
        
        $.ajax({
            url: '<?= base_url('tuma/initiate') ?>',
            type: 'POST',
            dataType: 'json',
            data: {
                phone: phone,
                amount: amount,
                sale_id: saleId,
                description: description || 'Payment for Sale #' + saleId
            },
            success: function(response) {
                if (response.success) {
                    self.merchantRequestId = response.data.merchant_request_id;
                    self.checkoutRequestId = response.data.checkout_request_id;
                    
                    // STK push sent successfully - start polling for payment completion
                    self.startStatusCheck();
                } else {
                    self.showError(response.message || '<?= lang('Tuma.stk_push_failed') ?>');
                }
            },
            error: function(xhr, status, error) {
                self.showError('<?= lang('Tuma.connection_error') ?>');
            }
        });
    },
    
    startStatusCheck: function() {
        var self = this;
        var checkCount = 0;
        var maxChecks = 60; // Check for up to 2 minutes (every 2 seconds)
        
        this.checkStatusInterval = setInterval(function() {
            checkCount++;
            
            if (checkCount >= maxChecks) {
                self.stopStatusCheck();
                self.showError('<?= lang('Tuma.payment_timeout') ?>');
                return;
            }
            
            if (self.checkoutRequestId) {
                $.ajax({
                    url: '<?= base_url('tuma/status') ?>/' + self.checkoutRequestId,
                    type: 'GET',
                    dataType: 'json',
                    success: function(response) {
                        if (response.success && response.data) {
                            var status = response.data.status;
                            var resultCode = response.data.result_code;
                            
                            if (status === 'completed' && resultCode === 0) {
                                self.stopStatusCheck();
                                self.showSuccess(response.data);
                            } else if (status === 'failed' || (resultCode !== null && resultCode !== 0)) {
                                self.stopStatusCheck();
                                self.showError(response.data.result_desc || response.data.failure_reason || '<?= lang('Tuma.payment_failed') ?>');
                            }
                            // If still pending, continue polling
                        }
                    }
                });
            }
        }, 2000);
    },
    
    stopStatusCheck: function() {
        if (this.checkStatusInterval) {
            clearInterval(this.checkStatusInterval);
            this.checkStatusInterval = null;
        }
    },
    
    showStatus: function(status) {
        $('#tuma_payment_form_container').hide();
        $('#tuma_payment_status_container').show();
        $('#tuma_status_pending, #tuma_status_success, #tuma_status_failed').hide();
        $('#tuma_status_' + status).show();
        
        if (status === 'pending') {
            $('#tuma_pay_btn').hide();
            $('#tuma_retry_btn').hide();
        }
    },
    
    showSuccess: function(data) {
        this.showStatus('success');
        $('#tuma_receipt_number').text(data.mpesa_receipt_number || 'N/A');
        $('#tuma_paid_amount').text(data.amount || $('#tuma_amount').val());
        $('#tuma_payment_time').text(data.timestamp || new Date().toLocaleString());
        $('#tuma_retry_btn').hide();
        
        $.notify({message: '<?= lang('Tuma.payment_success') ?>'}, {type: 'success'});
        
        // Add the payment to the sale
        this.addPaymentToSale(data);
        
        // Trigger payment completion event
        $(document).trigger('tuma:payment:success', [data]);
    },
    
    addPaymentToSale: function(data) {
        // Submit the payment to the sales system
        var amount = data.amount || $('#tuma_amount').val();
        
        // Set the payment type and amount in the form
        $('#payment_types').val('<?= lang('Sales.tuma') ?>');
        $('#amount_tendered').val(amount);
        
        // Set the checkout_request_id for linking Tuma payment to sale
        if (this.checkoutRequestId) {
            $('input[name="tuma_checkout_request_id"]').val(this.checkoutRequestId);
        }
        
        // Close modal after a short delay and submit the payment
        var self = this;
        setTimeout(function() {
            $('#tuma_payment_modal').modal('hide');
            // Submit the add payment form
            $('#add_payment_form').submit();
        }, 2000);
    },
    
    showError: function(message) {
        this.showStatus('failed');
        $('#tuma_error_message').text(message);
        $('#tuma_retry_btn').show();
        
        $.notify({message: message}, {type: 'danger'});
    },
    
    resetForm: function() {
        this.stopStatusCheck();
        this.merchantRequestId = null;
        this.checkoutRequestId = null;
        $('#tuma_payment_form_container').show();
        $('#tuma_payment_status_container').hide();
        $('#tuma_pay_btn').show();
        $('#tuma_retry_btn').hide();
        $('#tuma_phone').val('');
        $('#tuma_description').val('');
    },
    
    cleanup: function() {
        this.stopStatusCheck();
        this.merchantRequestId = null;
    }
};

$(document).ready(function() {
    TumaPayment.init();
});
</script>
