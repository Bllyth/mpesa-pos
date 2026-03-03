<?php
/**
 * Tuma Payment Gateway Configuration View
 * @var array $config
 * @var string $controller_name
 */

$tuma_enabled = $config['tuma_enabled'] ?? '0';
$tuma_email = $config['tuma_email'] ?? '';
$tuma_callback_url = $config['tuma_callback_url'] ?? base_url('tuma/callback');
?>

<?= form_open('tuma/saveConfig/', ['id' => 'tuma_config_form', 'class' => 'form-horizontal']) ?>
    <div id="config_wrapper">
        <fieldset id="config_info">

            <div id="required_fields_message"><?= lang('Common.fields_required_message') ?></div>
            <div id="tuma_header"><?= lang('Tuma.config_title') ?></div>
            <p class="text-muted"><?= lang('Tuma.config_description') ?></p>
            <ul id="tuma_error_message_box" class="error_message_box"></ul>

            <div class="form-group form-group-sm">
                <?= form_label(lang('Tuma.enabled'), 'tuma_enabled', ['class' => 'control-label col-xs-2']) ?>
                <div class="col-xs-4">
                    <?= form_checkbox([
                        'name'    => 'tuma_enabled',
                        'id'      => 'tuma_enabled',
                        'value'   => '1',
                        'checked' => $tuma_enabled == '1'
                    ]) ?>
                </div>
            </div>

            <div class="form-group form-group-sm">
                <?= form_label(lang('Tuma.email'), 'tuma_email', ['class' => 'control-label col-xs-2 required']) ?>
                <div class="col-xs-4">
                    <div class="input-group">
                        <span class="input-group-addon input-sm">
                            <span class="glyphicon glyphicon-envelope"></span>
                        </span>
                        <?= form_input([
                            'name'        => 'tuma_email',
                            'id'          => 'tuma_email',
                            'class'       => 'form-control input-sm',
                            'value'       => $tuma_email,
                            'placeholder' => lang('Tuma.email_placeholder')
                        ]) ?>
                    </div>
                </div>
            </div>

            <div class="form-group form-group-sm">
                <?= form_label(lang('Tuma.api_key'), 'tuma_api_key', ['class' => 'control-label col-xs-2 required']) ?>
                <div class="col-xs-4">
                    <div class="input-group">
                        <span class="input-group-addon input-sm">
                            <span class="glyphicon glyphicon-lock"></span>
                        </span>
                        <?= form_password([
                            'name'        => 'tuma_api_key',
                            'id'          => 'tuma_api_key',
                            'class'       => 'form-control input-sm',
                            'value'       => '',
                            'placeholder' => lang('Tuma.api_key_placeholder')
                        ]) ?>
                    </div>
                </div>
                <div class="col-xs-4">
                    <span class="help-block"><?= lang('Tuma.api_key_help') ?></span>
                </div>
            </div>

            <div class="form-group form-group-sm">
                <?= form_label(lang('Tuma.callback_url'), 'tuma_callback_url', ['class' => 'control-label col-xs-2']) ?>
                <div class="col-xs-4">
                    <div class="input-group">
                        <span class="input-group-addon input-sm">
                            <span class="glyphicon glyphicon-link"></span>
                        </span>
                        <?= form_input([
                            'name'        => 'tuma_callback_url',
                            'id'          => 'tuma_callback_url',
                            'class'       => 'form-control input-sm',
                            'value'       => $tuma_callback_url,
                            'placeholder' => base_url('tuma/callback')
                        ]) ?>
                    </div>
                </div>
                <div class="col-xs-4">
                    <span class="help-block"><?= lang('Tuma.callback_url_help') ?></span>
                </div>
            </div>

            <div class="form-group form-group-sm">
                <div class="col-xs-offset-2 col-xs-4">
                    <button type="button" id="test_tuma_connection" class="btn btn-info btn-sm">
                        <span class="glyphicon glyphicon-refresh"></span> <?= lang('Tuma.test_connection') ?>
                    </button>
                </div>
            </div>

            <?= form_submit([
                'name'  => 'submit_tuma',
                'id'    => 'submit_tuma',
                'value' => lang('Common.submit'),
                'class' => 'btn btn-primary btn-sm pull-right'
            ]) ?>

        </fieldset>
    </div>
<?= form_close() ?>

<script type="text/javascript">
    $(document).ready(function() {
        // Test connection button
        $('#test_tuma_connection').click(function() {
            var btn = $(this);
            btn.prop('disabled', true);
            btn.find('.glyphicon').addClass('glyphicon-spin');
            
            $.post("<?= base_url('tuma/test') ?>", {},
                function(response) {
                    $.notify({
                        message: response.message
                    }, {
                        type: response.success ? 'success' : 'danger'
                    });
                },
                'json'
            ).always(function() {
                btn.prop('disabled', false);
                btn.find('.glyphicon').removeClass('glyphicon-spin');
            });
        });

        // Form validation and submit
        $('#tuma_config_form').validate($.extend(form_support.handler, {
            submitHandler: function(form) {
                $(form).ajaxSubmit({
                    success: function(response) {
                        $.notify({
                            message: response.message
                        }, {
                            type: response.success ? 'success' : 'danger'
                        });
                    },
                    dataType: 'json'
                });
            },
            rules: {
                tuma_email: {
                    required: function() {
                        return $('#tuma_enabled').is(':checked');
                    },
                    email: true
                }
            },
            errorLabelContainer: '#tuma_error_message_box'
        }));
    });
</script>
