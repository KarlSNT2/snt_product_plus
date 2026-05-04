{* Mobile version *}
{if Context::getContext()->isMobile() == 1}
  {if Context::getContext()->getDevice() != 2}
    <div id="ospb" class="mobile container {if $mobile_sticky_bottom}sticky-bottom{/if}" data-offset="{$data_ospb_offset}">
        <div class="col d-flex">
          <div class="col-2 col-md-1 ospb-img d-none d-sm-block"> <img
                  src    = "{$product.cover.bySize.small_default.url}"
                  alt    = "{$product.cover.legend|default: $product.name}"
                  width  = "auto"
                  height = "50px"
                > </div>
          <div class="ospb-name-mobile"> <span><strong>{$product.name|truncate:30:"..."}</strong></span>
          <div id="ospb-select-categories-mobile"></div>
        </div>
        <div class="product-information col-4 col-md-3 col-lg-3 d-flex justify-content-end align-items-center p-0">
          {hook h='displayOspbCta' id_product=$product.id}
        </div>
      </div>
    </div>
  {/if}
{* Desktop version *}
{else}
  <div id="ospb" class="desktop container" data-offset="{$data_ospb_offset}">
    <div class="row d-flex justify-content-between align-items-center">
      <div class="col-2 col-md-1 ospb-img d-none d-sm-block"> <img
              src    = "{$product.cover.bySize.small_default.url}"
              alt    = "{$product.cover.legend|default: $product.name}"
              width  = "auto"
              height = "50px"
            > </div>
      <div class="ospb-name col-sm-2"> <span><strong>{$product.name|truncate:30:"...":true}</strong></span>
      {if $groups}<span><a href="#">Voir toutes les déclinaisons</a></span>{/if}
    </div>
        <div class="d-flex align-items-center gap-4 col-8 col-sm-5">
            <i style="font-size: 2rem;" class="material-icons chevron_left">chevron_left</i>
            <div id="ospb-summury-container" class="d-flex justify-content-between align-items-center w-100 gap-3 position-relative">
                <div id="selection-pill" class="rounded-pill position-absolute" style="transition:all ease .4s; width:180px; height:45px; z-index:-1; background-color: #f7f7f7; padding: 8px 32px;"></div>
            </div>
            <i style="font-size: 2rem;" class="material-icons chevron_right">chevron_right</i>
        </div>
        <div class="ospb-price">
            {if !$product.show_price}
                {* Don't display price if show_price is false *}
            {else}
                {if $data_ospb_pricemode}
                    {$product.price} <span class="tax-label-next-price">TTC</span>
                {else}
                    {if strpos($product.price_tax_exc, '.') === false}
                        {$product.price_tax_exc},00 {$currency.sign}<span class="tax-label-next-price">HT</span>
                    {else}
                        {$product.price_tax_exc|replace:'.':','} {$currency.sign}<span class="tax-label-next-price">HT</span>
                    {/if}
                {/if}
            {/if}
        </div>
      <div class="product-information col-4 col-md-3 col-lg-3 d-flex justify-content-end">
        {hook h='displayOspbCta' id_product=$product.id}
      </div>
    </div>
  </div>
{/if}
