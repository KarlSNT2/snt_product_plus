<div class="main-product-details md-bottom" id="mainProduct">
    {assign var='hook_product_3rd_column' value={hook h='displayProduct3rdColumn'}}
    {if strpos($hook_product_3rd_column, 'data-key-zone-product-extra-fields') == false}
        {assign var='hook_product_3rd_column' value=false}
    {/if}
    <div class="row"> {block name='product_left'}
            <div class="product-left col-12 col-md-6 {if $hook_product_3rd_column}col-xl-4{/if}">
                <section class="product-left-content"> {block name='product_cover_thumbnails'}
                        {include file='catalog/_partials/product-cover-thumbnails.tpl'}
                    {/block}

                    {hook h='displayAfterProductThumbs2'}

                    {block name='product_flags'}
                        {include file='catalog/_partials/product-flags.tpl'}
                    {/block} </section>
            </div>
        {/block}

        {block name='product_right'}
            <div class="product-right col-12 col-md-6 {if $hook_product_3rd_column}col-xl-8{/if}">
                <section class="product-right-content"> {block name='page_header_container'}
                        {block name='page_header'}
                            <h1 class="page-heading" itemprop="name">{block name='page_title'}{$product.name}{/block}</h1>
                        {/block}
                    {/block}
                    <div class="row">
                        <div class="col-12 {if $hook_product_3rd_column}col-xl-8{/if}">

                            <div class="product-availability-top mb-3 js-product-availability-destination"></div>

                            {block name='product_additional_info'}
                                {include file='catalog/_partials/product-additional-info.tpl'}
                            {/block}
                            {* SNT2 - /product-add-to-cart *}
                            <div class="product-information light-box-bg sm-bottom">
                                {if $product.is_customizable && count($product.customizations.fields)}
                                    {block name='product_customization'}
                                        {include file="catalog/_partials/product-customization.tpl" customizations=$product.customizations}
                                    {/block}
                                {/if}

                                <div class="product-actions">
                                    {block name='product_buy'}
                                        <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">

                                            <input type="hidden" name="token" value="{$static_token}">
                                            <input type="hidden" name="id_product" value="{$product.id}"
                                                id="product_page_product_id">
                                            <input type="hidden" name="id_customization" value="{$product.id_customization}"
                                                id="product_customization_id">

                                            {block name='product_variants'}
                                                {include file='catalog/_partials/product-variants.tpl'}
                                            {/block}

                                            {block name='product_pack'}
                                                {if $packItems}
                                                    <section class="product-pack md-bottom">
                                                        <label>{l s='This pack contains' d='Shop.Theme.Catalog'}</label>
                                                        <div class="pack-product-items">
                                                            {foreach from=$packItems item="product_pack"}
                                                                {include file='catalog/_partials/miniatures/pack-product.tpl' product=$product_pack}
                                                            {/foreach}
                                                        </div>
                                                    </section>
                                                {/if}
                                            {/block}

                                            {block name='product_discounts'}
                                                {include file='catalog/_partials/product-discounts.tpl'}
                                            {/block}

                                            {block name='product_prices'}
                                                {include file='catalog/_partials/product-prices.tpl'}
                                            {/block}
                                            {* SNT2 - Désactive le compteur date de promotion
                        {if isset($product_enableCountdown) && $product_enableCountdown}
                        <div class="js-product-countdown" data-specific-prices-to="{if isset($product.specific_prices) && isset($product.specific_prices.to) && $product.specific_prices.to != '0000-00-00 00:00:00'}{$product.specific_prices.to}{/if}"></div>
                        {/if}
                *} <div class="d-flex justify-content-center mb-4">
                                                <button type="button" class="btn btn-primary" data-bs-toggle="modal"
                                                    data-bs-target="#devisModal">
                                                    <i class="material-icons">description</i>
                                                    Demander un devis
                                                </button>
                                                <div>

                                                    <!-- Modal -->
                                                    <div class="modal fade" id="devisModal" tabindex="-1" role="dialog"
                                                        aria-labelledby="devisModalLabel" aria-hidden="true">
                                                        <div class="modal-dialog" role="document">
                                                            <div class="modal-content">
                                                                <div class="modal-header">
                                                                    <span class="modal-title h5" id="devisModalLabel">Demande de
                                                                        devis</span>
                                                                    <button type="button" class="close" data-bs-dismiss="modal"
                                                                        aria-label="Close">
                                                                        <span aria-hidden="true">&times;</span>
                                                                    </button>
                                                                </div>
                                                                <div class="modal-body">
                                                                    <!-- Contenu de la modal -->
                                                                    <p>Entrez les informations nécessaires pour votre demande de
                                                                        devis:</p>
                                                                    <p style="margin-bottom: 8%;"><span id="hubspot-abot">
                                                                        </span></p>
                                                                    <div>
                                                                        <script charset="utf-8"
                                                                            src="//js.hsforms.net/forms/v2.js"></script>
                                                                        <script>
                                                                            // <![CDATA[
                                                                            hbspt.forms.create({
                                                                                region: "na1",
                                                                                portalId: "7048501",
                                                                                formId: "76b77e19-eba8-4b25-8d30-bd15ecf86ea2"
                                                                            });
                                                                            // ]]>
                                                                        </script>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    {block name='product_refresh'}{/block}

                                        </form>
                                    {/block}
                                </div>
                            </div><!-- /product-information -->

                            {* SNT2 - /product-add-to-cart *}

                            {block name='product_description_short'}
                                <div id="product-description-short-{$product.id}"
                                    class="product-description-short d-inline-block typo sm-bottom" itemprop="description">
                                    {$product.description_short nofilter} </div>
                            {/block}

                            {*{include file='catalog/_partials/product-accessories.tpl'}*}
                            {block name='product_accessories'}
                                {if $accessories}
                                    {if $accessories|count >= 3}
                                        <div id="productAccordions" class="product-accordions js-product-accordions sm-bottom"
                                            role="tablist" aria-multiselectable="true">
                                            <div class="panel">
                                                <div class="panel-heading" role="tab" id="headingAttachments">
                                                    <p class="panel-title h5">
                                                        <a data-toggle="collapse" data-parent="#productAccordions"
                                                            href="#collapseAttachments" aria-expanded="false"
                                                            aria-controls="collapseAttachments">
                                                            <span>{l s='Disponible en' d='Shop.Theme.Catalog'} {$accessories|count}
                                                                {l s='autre(s) version(s)' d='Shop.Theme.Catalog'}</span>
                                                        </a>
                                                    </p>
                                                </div>
                                                <div id="collapseAttachments" class="product-attachments-block panel-collapse collapse"
                                                    role="tabpanel" aria-labelledby="headingAttachments">
                                                    <div class="panel-content">
                                                        <section class="product-accessories mb-2 clearfix sm-bottom">
                                                            <div class="product-list">
                                                                <div class="product-list-wrapper clearfix simple table-view">
                                                                    {foreach from=$accessories item="product_accessory"}
                                                                        {include file='catalog/_partials/miniatures/product-product-list.tpl' product=$product_accessory}
                                                                    {/foreach}
                                                                </div>
                                                            </div>
                                                        </section>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    {else}
                                        <section class="product-accessories mb-2 clearfix sm-bottom">
                                            <div class="title-block">
                                                <span>{l s='Disponible en' d='Shop.Theme.Catalog'} {$accessories|count}
                                                    {l s='autre(s) version(s)' d='Shop.Theme.Catalog'}</span>
                                            </div>
                                            <div class="product-list">
                                                <div class="product-list-wrapper clearfix simple table-view">
                                                    {foreach from=$accessories item="product_accessory"}
                                                        {include file='catalog/_partials/miniatures/product-product-list.tpl' product=$product_accessory}
                                                    {/foreach}
                                                </div>
                                            </div>
                                        </section>
                                    {/if}
                                {/if}
                            {/block}

                            {*{include file='catalog/_partials/product-accessories.tpl'}*}
                        </div>
                        {if $hook_product_3rd_column}
                            <div class="col-12 col-xl-4"> {$hook_product_3rd_column nofilter} </div>
                        {/if}
                    </div>
                {**block name='hook_display_reassurance'}
          <div class="reassurance-hook"> {hook h='displayReassurance'} </div>
          {/block**}
                <div class="product-attributes mb-2 js-product-attributes-destination"></div>

                {block name='product_out_of_stock'}
                    <div class="product-out-of-stock"> {hook h='actionProductOutOfStock' product=$product} </div>
                {/block}
                <div class="alma-product"></div>
                {hook h='displayProductAdditionalInfo2' product=$product}
            </section>
            <!-- /product-right-content -->
            <div class="attributes"> {$product.reference}
            </div>
        </div>
        <!-- /product-right -->
        {/block}
    </div>
    <!-- /row -->
    <div class="js-product-refresh-pending-query page-loading-overlay main-product-details-loading">
        <div class="page-loading-backdrop d-flex align-items-center justify-content-center"> <span
                class="uil-spin-css"><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span></span>
        </div>
    </div>
</div>