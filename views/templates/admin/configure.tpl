{*
* 2007-2025 PrestaShop
*
* NOTICE OF LICENSE
*
* This source file is subject to the Academic Free License (AFL 3.0)
* that is bundled with this package in the file LICENSE.txt.
* It is also available through the world-wide-web at this URL:
* http://opensource.org/licenses/afl-3.0.php
* If you did not receive a copy of the license and are unable to
* obtain it through the world-wide-web, please send an email
* to license@prestashop.com so we can send you a copy immediately.
*
* DISCLAIMER
*
* Do not edit or add to this file if you wish to upgrade PrestaShop to newer
* versions in the future. If you wish to customize PrestaShop for your
* needs please refer to http://www.prestashop.com for more information.
*
*  @author    PrestaShop SA <contact@prestashop.com>
*  @copyright 2007-2025 PrestaShop SA
*  @license   http://opensource.org/licenses/afl-3.0.php  Academic Free License (AFL 3.0)
*  International Registered Trademark & Property of PrestaShop SA
*}

{addJsDef previewText=$smarty.capture.default|escape:'javascript':'UTF-8'}

<div class="panel">
	<h3><i class="icon icon-cogs"></i> {l s='SNT Product Plus Configuration' mod='snt_product_plus'}</h3>
	
	<div class="panel-body">
		<div class="row">
			<div class="col-md-6">
				<div class="feature-block">
					<h4>{l s='Product Page Template' mod='snt_product_plus'}</h4>
					<p>{l s='Allows you to select different templates for product pages' mod='snt_product_plus'}</p>
					<p><strong>{l s='Status:' mod='snt_product_plus'}</strong> 
						{if $SNT_PRODUCT_PLUS_PPT_ENABLED}
							<span class="label label-success">{l s='Enabled' mod='snt_product_plus'}</span>
						{else}
							<span class="label label-danger">{l s='Disabled' mod='snt_product_plus'}</span>
						{/if}
					</p>
					
					{if !empty($templates)}
						<div class="template-list">
							<h5>{l s='Available Templates:' mod='snt_product_plus'}</h5>
							<div class="row">
								{foreach $templates as $template}
									<div class="col-md-12">
										<div class="template-item">
											<span class="template-number">#{$template.id}</span>
											<span class="template-name">{$template.name}</span>
											<span class="template-file">({$template.file})</span>
											<button class="btn btn-default preview-template" data-template-id="{$template.id}">
												<i class="icon-eye"></i> {l s='Preview' mod='snt_product_plus'}
											</button>
										</div>
									</div>
								{/foreach}
							</div>
						</div>
					{else}
						<div class="alert alert-warning">
							{l s='No templates found in the templates directory.' mod='snt_product_plus'}
						</div>
					{/if}
				</div>
			</div>
			
			<div class="col-md-6">
				<div class="feature-block">
					<h4>{l s='Product Scroll Bar' mod='snt_product_plus'}</h4>
					<p>{l s='Displays a floating bar with product information while scrolling' mod='snt_product_plus'}</p>
					<p><strong>{l s='Status:' mod='snt_product_plus'}</strong> 
						{if $SNT_TOOL_ON_PRODUCT_SCROLL_BAR}
							<span class="label label-success">{l s='Enabled' mod='snt_product_plus'}</span>
						{else}
							<span class="label label-danger">{l s='Disabled' mod='snt_product_plus'}</span>
						{/if}
					</p>
				</div>
			</div>
		</div>
	</div>
</div>

{* Modal pour la prévisualisation *}
<div class="modal fade" id="template-preview-modal" tabindex="-1">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal">&times;</button>
				<h4 class="modal-title">{l s='Template Preview' mod='snt_product_plus'}</h4>
			</div>
			<div class="modal-body">
				<div class="preview-product-name"></div>
				<div class="preview-content"></div>
			</div>
		</div>
	</div>
</div>
