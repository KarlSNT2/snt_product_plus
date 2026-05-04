<div class="main-product-details md-bottom tpl-combo" id="mainProduct">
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

              {*{include file='catalog/_partials/product-information.tpl'} *}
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
                      <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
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
                *}
                      {block name='product_add_to_cart'}
                        {*{include file='catalog/_partials/product-add-to-cart.tpl'}*}
                        <div class="product-add-to-cart {if !$product.add_to_cart_url}add-to-cart-disabled{/if}">
                          {if !$configuration.is_catalog}

                            {if isset($product_AddToCartLayout) && $product_AddToCartLayout == 'normal'}

                              {block name='product_quantity'}
                                <div class="product-quantity-touchspin row sm-bottom">
                                  <label class="form-control-label col-3">{l s='Quantity' d='Shop.Theme.Catalog'}</label>
                                  <div class="col-9">
                                    <div class="qty">
                                      <input type="number" name="qty" id="quantity_wanted" value="{$product.quantity_wanted}"
                                        class="form-control" min="{$product.minimal_quantity}"
                                        aria-label="{l s='Quantity' d='Shop.Theme.Actions'}" />
                                    </div>
                                  </div>
                                </div>
                              {/block}

                              {block name='product_minimal_quantity'}
                                <div class="product-minimal-quantity">
                                  {if $product.minimal_quantity > 1}
                                    <p class="product-minimal-quantity-text">
                                      <i>{l
                                                                                      s='The minimum purchase order quantity for the product is %quantity%.'
                                                                                      d='Shop.Theme.Checkout'
                                                                                      sprintf=['%quantity%' => $product.minimal_quantity]
                                                                                    }</i>
                                    </p>
                                  {/if}
                                </div>
                              {/block}

                              {block name='product_add_to_cart_button'}

                                <div class="product-add-to-cart-button mb-2 row">
                                  <div class="add col-12 col-md-9 col-xl-10">
                                    <button class="btn add-to-cart" data-button-action="add-to-cart" type="submit"
                                      {if !$product.add_to_cart_url}disabled{/if}>
                                      <i
                                        class="material-icons shopping-cart">shopping_cart</i><span>{l s='Add to cart' d='Shop.Theme.Actions'}</span>
                                      <span class="js-waitting-add-to-cart page-loading-overlay add-to-cart-loading">
                                        <span class="page-loading-backdrop d-flex align-items-center justify-content-center">
                                          <span
                                            class="uil-spin-css"><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span></span>
                                        </span>
                                      </span>
                                    </button>
                                  </div>
                                </div>
                              {/block}

                              {hook h='displayProductActions' product=$product}

                            {else}

                              <div class="inline-style d-flex align-items-center container-tmpl-2">
                                {block name='product_quantity'}
                                  <div class="product-quantity-touchspin">
                                    <div class="qty">
                                      <input type="number" name="qty" id="quantity_wanted" value="{$product.quantity_wanted}"
                                        class="form-control" min="{$product.minimal_quantity}"
                                        aria-label="{l s='Quantity' d='Shop.Theme.Actions'}" />
                                    </div>
                                  </div>
                                {/block}

                                <div class="d-flex align-items-center container-double-action">

                                  {block name='product_add_to_cart_button'}
                                    <div class="add">
                                      <button class="btn add-to-cart" data-button-action="add-to-cart" type="submit"
                                        {if !$product.add_to_cart_url}disabled{/if}>
                                        <i
                                          class="material-icons shopping-cart">shopping_cart</i><span>{l s='Add to cart' d='Shop.Theme.Actions'}</span>
                                        <span class="js-waitting-add-to-cart page-loading-overlay add-to-cart-loading">
                                          <span class="page-loading-backdrop d-flex align-items-center justify-content-center">
                                            <span
                                              class="uil-spin-css"><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span></span>
                                          </span>
                                        </span>
                                      </button>
                                    </div>
                                  {/block}

                                  <div class="btn-add-devis w-100">
                                    <button type="button" class="btn btn-primary w-100" data-bs-toggle="modal"
                                      data-bs-target="#devisModal">
                                      <i class="material-icons">description</i>
                                      Demander un devis
                                    </button>

                                    <!-- Modal -->
                                    <div class="modal fade" id="devisModal" tabindex="-1" role="dialog"
                                      aria-labelledby="devisModalLabel" aria-hidden="true">
                                      <div class="modal-dialog" role="document">
                                        <div class="modal-content">
                                          <div class="modal-header">
                                            <span class="modal-title h5" id="devisModalLabel">Demande de devis</span>
                                            <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                                              <span aria-hidden="true">&times;</span>
                                            </button>
                                          </div>
                                          <div class="modal-body">
                                            <!-- Contenu de la modal -->
                                            <p>Entrez les informations nécessaires pour votre demande de devis:</p>
                                            <p style="margin-bottom: 8%;"><span id="hubspot-abot"> </span></p>
                                            <div>
                                              <script charset="utf-8" src="//js.hsforms.net/forms/v2.js"></script>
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
                                  </div>
                                </div>

                                {hook h='displayProductActions' product=$product}
                              </div>

                              {block name='product_minimal_quantity'}
                                <div class="product-minimal-quantity">
                                  {if $product.minimal_quantity > 1}
                                    <p class="product-minimal-quantity-text">
                                      <i>{l
                                                                                      s='The minimum purchase order quantity for the product is %quantity%.'
                                                                                      d='Shop.Theme.Checkout'
                                                                                      sprintf=['%quantity%' => $product.minimal_quantity]
                                                                                    }</i>
                                    </p>
                                  {/if}
                                </div>
                              {/block}


                            {/if}



                            {block name='product_availability'}
                              {if $product.show_availability && $product.availability_message}
                                <div class="js-product-availability-source d-none">
                                  {**STS stock web **}
                                  <span><a class="stock-web-collapse" data-toggle="collapse" href="#stock-web-info" role="button"
                                      aria-expanded="false" aria-controls="collapseExample">
                                      {l s='Stock web' d='Shop.Theme.Global'} <span class="badge badge-info">?</span>
                                    </a></span>
                                  {**/STS stock web **}
                                  <span id="product-availability">
                                    {if $product.availability == 'available' && $product.quantity > 0}
                                      <span class="product-availability product-available">
                                        <i class="material-icons">check</i>&nbsp;{$product.availability_message}
                                      </span>
                                    {elseif $product.availability == 'last_remaining_items'}
                                      <span class="product-availability product-last-itemso">
                                        <i class="material-icons">notifications_active</i>&nbsp;{$product.availability_message}
                                      </span>
                                    {elseif $product.availability == 'available' && $product.quantity <= 0}
                                      <span class="product-availability product-available-order">
                                        <i class="material-icons">new_releases</i>&nbsp;{$product.availability_message}
                                      </span>
                                    {elseif isset($product.quantity_all_versions) && $product.quantity_all_versions <= 0}
                                      <span class="product-availability product-available-order">
                                        <i class="material-icons">block</i>&nbsp;{$product.availability_message}
                                      </span>
                                    {else}
                                      <span class="product-availability product-unavailable">
                                        <i class="material-icons">error_outline</i>&nbsp;{$product.availability_message}
                                      </span>
                                    {/if}
                                  </span>

                                  {**STS stock web **}
                                  <div class="collapse" id="stock-web-info">
                                    <div class="card card-body">
                                      {l s='stock-web-ProductPage-info' d='Shop.Theme.Global'}
                                    </div>
                                  </div>
                                  {**STS stock web **}
                                </div>
                              {/if}
                            {/block}
                          {/if}



                        </div>

                        {*{include file='catalog/_partials/product-add-to-cart.tpl'}*}
                      {/block}

                      {block name='product_refresh'}{/block}

                    </form>
                  {/block}
                </div>
              </div><!-- /product-information -->
              {*{include file='catalog/_partials/product-information.tpl'} *}

              {block name='product_description_short'}
                <div id="product-description-short-{$product.id}"
                  class="product-description-short d-inline-block typo sm-bottom" itemprop="description">
                  {$product.description_short nofilter} </div>
              {/block}

              {include file='catalog/_partials/product-accessories.tpl'}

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