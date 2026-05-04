<?php
if (!defined('_PS_VERSION_')) {
    exit;
}

function upgrade_module_1_2_0($module)
{
    // Add new configuration values if they don't exist
    if (!Configuration::hasKey('SNT_PRODUCT_PLUS_PPT_ENABLED')) {
        Configuration::updateValue('SNT_PRODUCT_PLUS_PPT_ENABLED', true);
    }
    if (!Configuration::hasKey('SNT_TOOL_ON_PRODUCT_SCROLL_BAR')) {
        Configuration::updateValue('SNT_TOOL_ON_PRODUCT_SCROLL_BAR', true);
    }
    if (!Configuration::hasKey('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET')) {
        Configuration::updateValue('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET', 600);
    }
    if (!Configuration::hasKey('SNT_ONSCROLLPRODUCTBAR_PRICEMODE')) {
        Configuration::updateValue('SNT_ONSCROLLPRODUCTBAR_PRICEMODE', true);
    }

    // Create PPT table if it doesn't exist
    $sql = "CREATE TABLE IF NOT EXISTS `"._DB_PREFIX_."snt_ppt` (
        `id_product` int(10) unsigned NOT NULL,
        `id_template` int(10) unsigned NOT NULL,
        PRIMARY KEY (`id_product`)
    ) ENGINE="._MYSQL_ENGINE_." DEFAULT CHARSET=utf8;";
    
    if (!Db::getInstance()->execute($sql)) {
        return false;
    }

    // Fill table with existing products if empty
    $result = Db::getInstance()->executeS("SELECT COUNT(*) as count FROM `"._DB_PREFIX_."snt_ppt`");
    if ($result[0]['count'] == 0) {
        $sql = "SELECT id_product FROM "._DB_PREFIX_."product";
        $ids = Db::getInstance()->executeS($sql);
        foreach ($ids as $id) {
            $sql = "INSERT IGNORE INTO `"._DB_PREFIX_."snt_ppt` (`id_product`, `id_template`)
                    VALUES (". $id['id_product'].", 0)";
            if (!Db::getInstance()->execute($sql)) {
                return false;
            }
        }
    }

    // Register new hooks if needed
    if (!$module->isRegisteredInHook('DisplayOnScrollProductBar')) {
        $module->registerHook('DisplayOnScrollProductBar');
    }
    if (!$module->isRegisteredInHook('displayPPTemplate')) {
        $module->registerHook('displayPPTemplate');
    }
    if (!$module->isRegisteredInHook('displayAdminProductsExtra')) {
        $module->registerHook('displayAdminProductsExtra');
    }
    if (!$module->isRegisteredInHook('actionProductUpdate')) {
        $module->registerHook('actionProductUpdate');
    }

    return true;
} 