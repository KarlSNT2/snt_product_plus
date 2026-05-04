<?php

$sql = array();

$sql[] = 'CREATE TABLE IF NOT EXISTS `'._DB_PREFIX_.'snt_ppt` (
    `id_product` int(10) unsigned NOT NULL,
    `id_template` int(10) unsigned NOT NULL DEFAULT 0,
    PRIMARY KEY (`id_product`)
) ENGINE='._MYSQL_ENGINE_.' DEFAULT CHARSET=utf8;';

$sql[] = 'CREATE TABLE IF NOT EXISTS `'._DB_PREFIX_.'snt_ppt_templates` (
    `id_template` int(10) unsigned NOT NULL,
    `folder_name` varchar(255) NOT NULL,
    `friendly_name` varchar(255) DEFAULT NULL,
    `ospb` tinyint(1) NOT NULL DEFAULT 0,
    `mobile_sticky_bottom` tinyint(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id_template`)
) ENGINE='._MYSQL_ENGINE_.' DEFAULT CHARSET=utf8;';

// Add default template (0)
$sql[] = 'INSERT IGNORE INTO `'._DB_PREFIX_.'snt_ppt_templates` 
    (`id_template`, `folder_name`, `friendly_name`, `ospb`, `mobile_sticky_bottom`) 
    VALUES (0, "template0", "Default Theme Template", 1, 0);';

foreach ($sql as $query) {
    if (Db::getInstance()->execute($query) == false) {
        return false;
    }
}
