<div class="panel product-tab" id="snt-product-plus-panel">
    <h3>{l s='Product Page Template' mod='snt_product_plus'}</h3>
    <div class="form-group">
        <label class="control-label col-lg-3">
            {l s='Template' mod='snt_product_plus'}
        </label>
        <div class="col-lg-9">
            <select name="selectTmpPage" id="selectTmpPage" class="form-control fixed-width-xl" data-product-id="{$id_product}">
                {foreach from=$template_options item=template}
                    <option value="{$template.id}" {if $id_template == $template.id}selected{/if}>
                        {$template.name|escape:'html':'UTF-8'}
                    </option>
                {/foreach}
            </select>
        </div>
    </div>
    <div class="form-group">
        <div class="col-lg-9 col-lg-offset-3">
            <button type="button" id="snt-save-template-btn" class="btn btn-primary">
                <i class="material-icons">save</i>
                {l s='Save template' mod='snt_product_plus'}
            </button>
            <span id="snt-save-status" style="margin-left: 15px;"></span>
        </div>
    </div>
</div>

<script type="text/javascript">
(function() {
    var productId = document.getElementById('selectTmpPage').getAttribute('data-product-id');
    var ajaxUrl = '{$link->getAdminLink('AdminModules', true, [], ['configure' => $module_name, 'ajax' => 1, 'action' => 'saveProductTemplate'])|escape:'javascript':'UTF-8'}';

    function saveTemplate() {
        var select = document.getElementById('selectTmpPage');
        var currentValue = select.value;
        var statusEl = document.getElementById('snt-save-status');
        var btn = document.getElementById('snt-save-template-btn');

        btn.disabled = true;
        statusEl.innerHTML = '<span style="color:#999;"><i class="material-icons" style="font-size:14px;vertical-align:middle;">hourglass_empty</i> {l s='Saving...' mod='snt_product_plus' js=1}</span>';

        var xhr = new XMLHttpRequest();
        xhr.open('POST', ajaxUrl, true);
        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                btn.disabled = false;
                if (xhr.status === 200) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            statusEl.innerHTML = '<span style="color:green;"><i class="material-icons" style="font-size:14px;vertical-align:middle;">check_circle</i> {l s='Template saved!' mod='snt_product_plus' js=1}</span>';
                        } else {
                            statusEl.innerHTML = '<span style="color:red;"><i class="material-icons" style="font-size:14px;vertical-align:middle;">error</i> {l s='Error saving template' mod='snt_product_plus' js=1}</span>';
                        }
                    } catch(e) {
                        statusEl.innerHTML = '<span style="color:red;"><i class="material-icons" style="font-size:14px;vertical-align:middle;">error</i> {l s='Error' mod='snt_product_plus' js=1}</span>';
                    }
                } else {
                    statusEl.innerHTML = '<span style="color:red;"><i class="material-icons" style="font-size:14px;vertical-align:middle;">error</i> {l s='Server error' mod='snt_product_plus' js=1}</span>';
                }
                setTimeout(function() {
                    statusEl.innerHTML = '';
                }, 4000);
            }
        };

        xhr.send('id_product=' + productId + '&id_template=' + currentValue);
    }

    document.getElementById('snt-save-template-btn').addEventListener('click', saveTemplate);
})();
</script> 