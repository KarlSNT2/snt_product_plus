{if Context::getContext()->isMobile() == 1}
    {* Version mobile *}
    <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh" class="d-flex justify-content-end w-100">
        <input type="hidden" name="token" value="{$static_token}">
        <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
        <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id">
        <button class="btn btn-primary add-to-cart" data-button-action="add-to-cart" type="submit" {if !$product.add_to_cart_url}disabled{/if}>
        <i class="material-icons shopping_cart">shopping_cart</i>
        </button>
    </form>
{else}
    {* Version desktop *}
    <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">
        <input type="hidden" name="token" value="{$static_token}">
        <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
        <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id">
        {block name='product_add_to_cart'}
        {include file='catalog/_partials/product-add-to-cart.tpl'}
        {/block}
    </form>
{/if}