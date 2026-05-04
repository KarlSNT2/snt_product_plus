<div class="eol-product">
  {block name='main_product_details'}
    <div class="main-product-details shadow-box md-bottom js-product-container" id="mainProduct">
      <div class="row">
        {block name='product_left'}
          <div class="product-left col-12 col-md-6 {if $hook_product_3rd_column}col-xl-4{/if}">
            <section class="product-left-content">
              {block name='product_cover_thumbnails'}
                {include file='catalog/_partials/product-cover-thumbnails.tpl'}
              {/block}
            </section>
          </div>
        {/block}

        {block name='product_right'}
          <div class="product-right col-12 col-md-6 {if $hook_product_3rd_column}col-xl-8{/if}">
            <section class="product-right-content">
              {block name='page_header_container'}
                {block name='page_header'}
                  <h1 class="page-heading">{block name='page_title'}{$product.name}{/block}</h1>
                {/block}
              {/block}

              <div class="row">
                <div class="col-12 {if $hook_product_3rd_column}col-xl-8{/if}">

                  {hook h='displayEndOfLifeCE'}

                  {block name='product_description_short'}
                    <div id="product-description-short-{$product.id}" class="product-description-short typo sm-bottom">
                      {$product.description_short nofilter}
                    </div>
                  {/block}

                  <div class="row" style="margin-bottom: 15px;">
                    {if isset($product.features) && $product.features}
                      {counter start=0 assign="count"}
                      {assign var="visibleFeatures" value=[]}

                      {* Première boucle pour collecter toutes les caractéristiques visibles *}
                      {foreach from=$product.features item=feature}
                        {if isset($feature.name) && $feature.name|strstr:"mainfeat"}
                          {append var='visibleFeatures' value=$feature}
                        {/if}
                      {/foreach}

                      {* Nombre total de caractéristiques visibles (limité à 4) *}
                      {assign var="totalVisible" value=$visibleFeatures|@count}
                      {if $totalVisible > 4}
                        {assign var="totalVisible" value=4}
                      {/if}

                      <div class="product-features">
                        {foreach from=$visibleFeatures item=feature name=features}
                          {if $smarty.foreach.features.index < 4}
                            <span class="product-feature-value feature-{$feature.id_feature}">
                              {$feature.value}{if $smarty.foreach.features.index < $totalVisible - 1}{/if}
                            </span>
                          {/if}
                        {/foreach}
                      </div>
                    {/if}
                  </div>
                </div>
              </div>
            </section><!-- /product-right-content -->
            <div class="attributes" style="text-align: end; font-style: italic; color: #c7c7c7; font-size: 12px">
              {$product.reference}
            </div>
          </div><!-- /product-right -->
        {/block}
      </div><!-- /row -->
    </div><!-- /main-product-details -->
  {/block}
  {hook h='displayProductsCE'}
  {block name='main_product_bottom'}
    <div class="main-product-bottom md-bottom">
      {if !empty($modules.zonethememanager.product_info_layout)}
        {if $modules.zonethememanager.product_info_layout == 'accordions'}
          {include file='catalog/_partials/product-bottom-accordions.tpl'}

        {elseif $modules.zonethememanager.product_info_layout == 'tabs'}
          {include file='catalog/_partials/product-bottom-tabs.tpl'}

        {else}
          {include file='catalog/_partials/product-bottom-normal.tpl'}

        {/if}
      {/if}
    </div>
  {/block}
</div>