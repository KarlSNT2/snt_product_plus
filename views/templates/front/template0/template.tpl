<div class="main-product-details md-bottom" id="mainProduct"> {assign var='hook_product_3rd_column' value={hook h='displayProduct3rdColumn'}}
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
              
              {include file='catalog/_partials/product-information.tpl'}           
              
              {block name='product_description_short'}
              <div id="product-description-short-{$product.id}" class="product-description-short d-inline-block typo sm-bottom" itemprop="description"> {$product.description_short nofilter} </div>
              {/block}
              
              {include file='catalog/_partials/product-accessories.tpl'}

               </div>
            {if $hook_product_3rd_column}
            <div class="col-12 col-xl-4"> {$hook_product_3rd_column nofilter} </div>
            {/if} </div>
          {**block name='hook_display_reassurance'}
          <div class="reassurance-hook"> {hook h='displayReassurance'} </div>
          {/block**}
          <div class="product-attributes mb-2 js-product-attributes-destination"></div>

          {block name='product_out_of_stock'}
          <div class="product-out-of-stock"> {hook h='actionProductOutOfStock' product=$product} </div>
          {/block}
          <div class="alma-product"></div>
          {hook h='displayProductAdditionalInfo2' product=$product} </section>
        <!-- /product-right-content --> 
        		<div class="attributes"> {$product.reference}
		</div>
      </div>
      <!-- /product-right --> 
      {/block} </div>
    <!-- /row -->
    
    <div class="js-product-refresh-pending-query page-loading-overlay main-product-details-loading">
      <div class="page-loading-backdrop d-flex align-items-center justify-content-center"> <span class="uil-spin-css"><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span><span><span></span></span></span> </div>
    </div>
  </div>