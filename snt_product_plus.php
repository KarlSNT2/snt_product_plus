<?php


if (!defined('_PS_VERSION_')) {
    exit;
}

class Snt_product_plus extends Module
{
    protected $config_form = false;
    private $templateFile; // Add for PPT feature

    public function __construct()
    {
        $this->name    = 'snt_product_plus';
        $this->tab     = 'front_office_features';
        $this->version = '2.0.0';
        $this->author  = 'SNT2';
        $this->need_instance = 0;

        $this->bootstrap = true;

        parent::__construct();

        // Chargement des traductions après parent::__construct()
        $this->displayName = $this->l('SNT Product Plus');
        $this->description = $this->l('Module combining Product Page Templates and Product Scroll Bar features');
        $this->confirmUninstall = $this->l('Are you sure you want to uninstall?');

        $this->ps_versions_compliancy = array('min' => '1.6', 'max' => _PS_VERSION_);

        $this->loadTranslations();
    }


    public function install()
    {
        // Add configuration values
        Configuration::updateValue('SNT_PRODUCT_PLUS_PPT_ENABLED', true);
        Configuration::updateValue('SNT_TOOL_ON_PRODUCT_SCROLL_BAR', true);
        Configuration::updateValue('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET', 600);
        Configuration::updateValue('SNT_ONSCROLLPRODUCTBAR_PRICEMODE', true);

        // load sql install.php
        require_once(dirname(__FILE__).'/sql/install.php');

        return parent::install() &&
            $this->registerHook('header') &&
            $this->registerHook('displayBackOfficeHeader') &&
            $this->registerHook('DisplayOnScrollProductBar') &&
            $this->registerHook('displayAdminProductsExtra') &&
            $this->registerHook('actionProductUpdate') &&
            $this->registerHook('displayPPTemplate') &&
            $this->registerHook('displayOspbCta');
    }



    public function uninstall()
    {
        // Remove all configuration values
        Configuration::deleteByName('SNT_PRODUCT_PLUS_PPT_ENABLED');
        Configuration::deleteByName('SNT_TOOL_ON_PRODUCT_SCROLL_BAR');
        Configuration::deleteByName('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET');
        Configuration::deleteByName('SNT_ONSCROLLPRODUCTBAR_PRICEMODE');

        // load sql uninstall.php
        require_once(dirname(__FILE__).'/sql/uninstall.php');

        return parent::uninstall();
    }


    public function getContent()
    {
        // Handle AJAX request for saving product template
        if (Tools::getValue('ajax') && Tools::getValue('action') === 'saveProductTemplate') {
            $this->ajaxProcessSaveProductTemplate();
        }

        $output = '';

        if (((bool)Tools::isSubmit('submitSnt_product_plusModule')) == true) {
            if ($this->postProcess()) {
                $output .= $this->displayConfirmation($this->l('Settings updated successfully'));
            } else {
                $output .= $this->displayError($this->l('Error updating settings'));
            }
        }

        $this->context->smarty->assign('module_dir', $this->_path);

        $output .= $this->renderForm();

        return $output;
    }

    public function ajaxProcessSaveProductTemplate()
    {
        $id_product = (int)Tools::getValue('id_product');
        $id_template = (int)Tools::getValue('id_template');

        if (!$id_product) {
            die(json_encode(['success' => false, 'message' => 'Invalid product ID']));
        }

        // Check if product exists in snt_ppt table
        $sql = "SELECT id_product FROM "._DB_PREFIX_."snt_ppt WHERE id_product = ".$id_product;
        $result = Db::getInstance()->getRow($sql);

        if (!$result) {
            // Product doesn't exist - insert new entry
            $sql = "INSERT INTO `"._DB_PREFIX_."snt_ppt` (`id_product`, `id_template`)
                    VALUES (".$id_product.", ".$id_template.")";
        } else {
            // Product exists - update template
            $sql = "UPDATE `"._DB_PREFIX_."snt_ppt`
                    SET `id_template` = ".$id_template."
                    WHERE `id_product` = ".$id_product;
        }

        if (Db::getInstance()->execute($sql)) {
            die(json_encode(['success' => true, 'message' => 'Template saved']));
        } else {
            die(json_encode(['success' => false, 'message' => 'Database error']));
        }
    }

    protected function renderForm()
    {
        $helper = new HelperForm();

        $helper->show_toolbar = false;
        $helper->table = $this->table;
        $helper->module = $this;
        $helper->default_form_language = $this->context->language->id;
        $helper->allow_employee_form_lang = Configuration::get('PS_BO_ALLOW_EMPLOYEE_FORM_LANG', 0);

        $helper->identifier = $this->identifier;
        $helper->submit_action = 'submitSnt_product_plusModule';
        $helper->currentIndex = $this->context->link->getAdminLink('AdminModules', false)
            .'&configure='.$this->name.'&tab_module='.$this->tab.'&module_name='.$this->name;
        $helper->token = Tools::getAdminTokenLite('AdminModules');

        $helper->tpl_vars = array(
            'fields_value' => $this->getConfigFormValues(), /* Add values for your inputs */
            'languages' => $this->context->controller->getLanguages(),
            'id_language' => $this->context->language->id,
        );

        return $helper->generateForm(array($this->getConfigForm()));
    }



    protected function getConfigForm()
    {
        $templates = $this->scanTemplates();

        return array(
            'form' => array(
                'legend' => array(
                    'title' => $this->l('SNT Product Plus Configuration'),
                    'icon' => 'icon-cogs',
                ),
                'tabs' => array(
                    'general' => $this->l('General Settings'),
                    'scrollbar' => $this->l('Scroll Bar Settings'),
                    'templates' => $this->l('Templates Management'),
                ),
                'input' => array_merge(
                    [
                        // Description pour l'onglet General Settings
                        array(
                            'tab' => 'general',
                            'type' => 'html',
                            'name' => 'general_description',
                            'html_content' => '<div class="alert alert-info">'.
                                $this->l('Configure the general behavior of the module. Enable or disable the main features: Product Page Templates and Product Scroll Bar.').
                                '<br><br>'.
                                '<strong>'.$this->l('Installation Instructions:').'</strong>'.
                                '<ul>'.
                                '<li>'.$this->l('For Product Templates: Add the hook in your theme\'s product.tpl file (theme/ZOneChild/templates/catalog/product.tpl)').'</li>'.
                                '<li>'.$this->l('For Scroll Bar: Add the hook between "main_product_details" and "main_product_bottom" blocks').'</li>'.
                                '</ul>'.
                                '</div>'
                        ),
                        // Paramètres généraux existants
                        array(
                            'tab' => 'general',
                            'type' => 'switch',
                            'label' => $this->l('Product Page Template Feature'),
                            'name' => 'SNT_PRODUCT_PLUS_PPT_ENABLED',
                            'is_bool' => true,
                            'desc' => $this->l('Enable/disable product page template feature'),
                            'values' => array(
                                array(
                                    'id' => 'active_on',
                                    'value' => true,
                                    'label' => $this->l('Enabled')
                                ),
                                array(
                                    'id' => 'active_off',
                                    'value' => false,
                                    'label' => $this->l('Disabled')
                                )
                            ),
                        ),
                        array(
                            'tab' => 'general',
                            'type' => 'switch',
                            'label' => $this->l('Product Scroll Bar Feature'),
                            'name' => 'SNT_TOOL_ON_PRODUCT_SCROLL_BAR',
                            'is_bool' => true,
                            'desc' => $this->l('Enable/disable product scroll bar feature'),
                            'values' => array(
                                array(
                                    'id' => 'active_on',
                                    'value' => true,
                                    'label' => $this->l('Enabled')
                                ),
                                array(
                                    'id' => 'active_off',
                                    'value' => false,
                                    'label' => $this->l('Disabled')
                                )
                            ),
                        ),
                        // Description pour l'onglet Scroll Bar Settings
                        array(
                            'tab' => 'scrollbar',
                            'type' => 'html',
                            'name' => 'scrollbar_description',
                            'html_content' => '<div class="alert alert-info">'.
                                $this->l('Configure the Product Scroll Bar appearance and behavior. Set the scroll offset and price display preferences.').
                                '<br><br>'.
                                '<strong>'.$this->l('Installation:').'</strong><br>'.
                                $this->l('Add this hook in your theme\'s product.tpl file between "main_product_details" and "main_product_bottom" blocks:').
                                '<pre class="bg-light p-2 mt-2">{hook h="DisplayOnScrollProductBar"}</pre>'.
                                '</div>'
                        ),
                        // Paramètres de la barre de défilement existants
                        array(
                            'tab' => 'scrollbar',
                            'type' => 'text',
                            'label' => $this->l('Scroll Bar Offset'),
                            'name' => 'SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET',
                            'desc' => $this->l('Vertical scroll position (in pixels) when the bar appears'),
                            'class' => 'fixed-width-sm',
                        ),
                        array(
                            'tab' => 'scrollbar',
                            'type' => 'switch',
                            'label' => $this->l('Price Display Mode'),
                            'name' => 'SNT_ONSCROLLPRODUCTBAR_PRICEMODE',
                            'is_bool' => true,
                            'desc' => $this->l('Choose between tax included or excluded prices'),
                            'values' => array(
                                array(
                                    'id' => 'active_on',
                                    'value' => true,
                                    'label' => $this->l('Tax included')
                                ),
                                array(
                                    'id' => 'active_off',
                                    'value' => false,
                                    'label' => $this->l('Tax excluded')
                                )
                            ),
                        ),
                        // Description pour l'onglet Templates Management
                        array(
                            'tab' => 'templates',
                            'type' => 'html',
                            'name' => 'templates_description',
                            'html_content' => '<div class="alert alert-info">'.
                                $this->l('Manage your product templates here. Each template can have its own product page layout and scroll bar design. Template 0 is the default theme template and cannot be modified.').
                                '<br><br>'.
                                '<strong>'.$this->l('Installation:').'</strong><br>'.
                                $this->l('Add this code to your theme\'s product.tpl file: (theme/ZOneChild/templates/catalog/product.tpl)').
                                '<pre class="bg-light p-2 mt-2">{* detect if the hook : displayPPTemplate is used *}
{assign var=\'pptValue\' value={hook h=\'displayPPTemplate\'}}
{if $pptValue}
    {$pptValue nofilter}
{else}
    [...] Bloc standard [...]
{/if}</pre>'.
                                '<br>'.
                                '<strong>'.$this->l('Template structure:').'</strong>'.
                                '<ul>'.
                                '<li><strong>template.tpl</strong> - '.$this->l('Main product page template').'</li>'.
                                '<li><strong>ospb.tpl</strong> - '.$this->l('Scroll bar template').'</li>'.
                                '</ul>'.
                                '<br>'.
                                '<strong class="text-warning">'.$this->l('Important Note:').'</strong><br>'.
                                $this->l('When modifying themes, you might need to remove includes and integrate child file content directly into the parent file.').
                                '</div>'
                        ),
                        // Tableau des templates
                        array(
                            'tab' => 'templates',
                            'type' => 'html',
                            'name' => 'template_table',
                            'html_content' => $this->generateTemplateTable($templates),
                        ),
                    ]
                ),
                'submit' => array(
                    'title' => $this->l('Save'),
                    'class' => 'btn btn-default pull-right'
                ),
            ),
        );
    }

    /**
     * Set values for the inputs.
     */
    protected function getConfigFormValues()
    {
        $values = array(
            'SNT_PRODUCT_PLUS_PPT_ENABLED' => Configuration::get('SNT_PRODUCT_PLUS_PPT_ENABLED'),
            'SNT_TOOL_ON_PRODUCT_SCROLL_BAR' => Configuration::get('SNT_TOOL_ON_PRODUCT_SCROLL_BAR'),
            'SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET' => Configuration::get('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET'),
            'SNT_ONSCROLLPRODUCTBAR_PRICEMODE' => Configuration::get('SNT_ONSCROLLPRODUCTBAR_PRICEMODE'),
        );

        // Add template names
        $templates = $this->getTemplateNames();
        foreach ($templates as $id => $name) {
            $values['template_name_'.$id] = $name['friendly_name'];
        }

        return $values;
    }

    /**
     * Save form data.
     */
    protected function postProcess()
    {
        $form_values = $this->getConfigFormValues();

        foreach (array_keys($form_values) as $key) {
            if (strpos($key, 'template_name_') === 0) {
                $template_id = (int)substr($key, strlen('template_name_'));
                $new_name = pSQL(Tools::getValue($key));
                
                // Récupérer les valeurs des switches OSPB et mobile_sticky_bottom pour ce template
                $ospb_value = (int)Tools::getValue('ospb_'.$template_id);
                $mobile_sticky_bottom_value = (int)Tools::getValue('mobile_sticky_bottom_'.$template_id);
                
                // Mise à jour du friendly_name, de l'état OSPB et de la position mobile
                $sql = "UPDATE `"._DB_PREFIX_."snt_ppt_templates` 
                        SET `friendly_name` = '".pSQL($new_name)."',
                            `ospb` = ".$ospb_value.",
                            `mobile_sticky_bottom` = ".$mobile_sticky_bottom_value."
                        WHERE id_template = ".(int)$template_id;
                Db::getInstance()->execute($sql);
            } else {
                Configuration::updateValue($key, Tools::getValue($key));
            }
        }

        return true;
    }

    public function hookDisplayOnScrollProductBar()
    {
        // Check if feature is enabled and we're on a product page
        if (!Configuration::get('SNT_TOOL_ON_PRODUCT_SCROLL_BAR') || 
            $this->context->controller->php_self !== 'product') {
            return;
        }

        // Get product template and check if OSPB is enabled for it
        $id_product = (int)Tools::getValue('id_product');
        $sql = "SELECT t.ospb, t.id_template, t.mobile_sticky_bottom 
                FROM "._DB_PREFIX_."snt_ppt p 
                LEFT JOIN "._DB_PREFIX_."snt_ppt_templates t ON p.id_template = t.id_template 
                WHERE p.id_product = ".$id_product;
        $result = Db::getInstance()->getRow($sql);
        
        // If no template assigned, get default template (0) settings
        if (!$result) {
            $sql = "SELECT ospb, mobile_sticky_bottom 
                    FROM "._DB_PREFIX_."snt_ppt_templates 
                    WHERE id_template = 0";
            $result = Db::getInstance()->getRow($sql);
            $result['id_template'] = 0;
        }
        
        // If template has OSPB disabled, don't show the bar
        if (!$result['ospb']) {
            return;
        }

        $this->context->smarty->assign([
            'data_ospb_offset' => Configuration::get('SNT_ONSCROLLPRODUCTBAR_PAGEYOFFSET'),
            'data_ospb_pricemode' => Configuration::get('SNT_ONSCROLLPRODUCTBAR_PRICEMODE'),
            'mobile_sticky_bottom' => (bool)$result['mobile_sticky_bottom']
        ]);

        return $this->display(__FILE__, 'snt_OnScrollProductBar.tpl');
    }


    /**
    * Add the CSS & JavaScript files you want to be loaded in the BO.
    */
    public function hookDisplayBackOfficeHeader()
    {
        if (Tools::getValue('configure') == $this->name) {
            $this->context->controller->addJS($this->_path.'views/js/back.js');
            $this->context->controller->addCSS($this->_path.'views/css/back.css');
        }
    }

    /**
     * Add the CSS & JavaScript files you want to be added on the FO.
     */
    public function hookHeader()
    {
        // Add OnScrollProductBar assets if we're on a product page
        if($this->context->controller->php_self == 'product') {

            // Get current product ID from URL
            $id_product = (int)Tools::getValue('id_product');
            
            // Check if OSPB is enabled and get position for this product in DB
            $sql = "SELECT t.ospb, t.mobile_sticky_bottom FROM "._DB_PREFIX_."snt_ppt_templates t 
                   LEFT JOIN "._DB_PREFIX_."snt_ppt p ON p.id_template = t.id_template 
                   WHERE p.id_product = ".$id_product;
            $result = Db::getInstance()->getRow($sql);

            // If no specific template, check default template
            if (!$result) {
                $sql = "SELECT ospb, mobile_sticky_bottom FROM "._DB_PREFIX_."snt_ppt_templates 
                        WHERE id_template = 0";
                $result = Db::getInstance()->getRow($sql);
            }

            // Add scroll bar assets if enabled for this product
            if ($result && $result['ospb']) {
                $this->context->controller->addJS($this->_path.'/views/js/frontProductBar.js');
                $this->context->controller->addCSS($this->_path.'/views/css/frontProductBar.css');
                
                // Add has-product-bar-bottom class if mobile_sticky_bottom is enabled
                if ($result['mobile_sticky_bottom']) {
                    $this->context->smarty->assign('zoneBodyClasses', 'has-product-bar-bottom');
                }
            }
        }

        // Existing front.js and front.css
        $this->context->controller->addJS($this->_path.'/views/js/front.js');
        $this->context->controller->addCSS($this->_path.'/views/css/front.css');
    }

    public function hookDisplayAdminProductsExtra(array $params)
    {
        // Check if PPT feature is enabled
        if (!Configuration::get('SNT_PRODUCT_PLUS_PPT_ENABLED')) {
            return;
        }

        $id_product = (int)$params['id_product'];
        
        // Get PPT template
        $sql = "SELECT id_template FROM "._DB_PREFIX_."snt_ppt WHERE id_product = ". $id_product;
        $result = Db::getInstance()->getRow($sql);
        $id_template = $result ? $result['id_template'] : 0;

        // Get all templates with their names
        $templates = $this->scanTemplates();
        
        // Format templates for select options
        $template_options = array();
        
        foreach ($templates as $template) {
            $template_options[] = array(
                'id' => $template['id'],
                'name' => $template['name'] ?: sprintf($this->l('Template %d'), $template['id'])
            );
        }

        $this->context->smarty->assign(array(
            'id_template' => $id_template,
            'id_product' => $id_product,
            'template_options' => $template_options,
            'link' => $this->context->link,
            'module_name' => $this->name
        ));

        return $this->display(__FILE__, 'views/templates/admin/products_extra.tpl');
    }

    public function hookActionProductUpdate($params)
    {
        $id_product = (int)$params['id_product'];

        // Vérifier si le champ selectTmpPage a été soumis
        if (!Tools::getIsset('selectTmpPage')) {
            return;
        }

        $selectTmpPage = (int)Tools::getValue('selectTmpPage');

        // Check if product exists in snt_ppt table
        $sql = "SELECT id_product FROM "._DB_PREFIX_."snt_ppt WHERE id_product = ". $id_product;
        $result = Db::getInstance()->executeS($sql);

        if (empty($result)) {
            // Product doesn't exist in table - create new entry
            $sql = "INSERT INTO `"._DB_PREFIX_."snt_ppt` (`id_product`, `id_template`)
                    VALUES (". $id_product.", ". $selectTmpPage .")";
            Db::getInstance()->execute($sql);
        } else {
            // Product exists - update template
            $sql = "UPDATE "._DB_PREFIX_."snt_ppt
                    SET id_template = ". $selectTmpPage ."
                    WHERE id_product = ". $id_product;
            Db::getInstance()->execute($sql);
        }
    }

    public function hookDisplayPPTemplate($params)
    {
        // Check if feature is enabled
        if (!Configuration::get('SNT_PRODUCT_PLUS_PPT_ENABLED')) {
            return;
        }

        // Check if we're in preview mode
        $preview_template = (int)Tools::getValue('preview_template');
        if ($preview_template > 0) {
            $this->context->smarty->assign([
                'is_preview_mode' => true,
                'template_id' => $preview_template
            ]);
            return $this->display(__FILE__, 'views/templates/front/template'.$preview_template.'.tpl');
        }

        // Normal mode
        $id_product = (int)Tools::getValue('id_product');
        if (!$id_product) {
            return;
        }

        $sql = "SELECT id_template FROM "._DB_PREFIX_."snt_ppt WHERE id_product = ". $id_product;
        $result = Db::getInstance()->getRow($sql);
        
        if ($result && $result['id_template'] > 0) {
            $this->context->smarty->assign([
                'is_preview_mode' => false,
                'template_id' => $result['id_template']
            ]);
            return $this->display(__FILE__, 'views/templates/front/template'.$result['id_template'].'/template.tpl');
        }
    }

    private function scanTemplates()
    {
        $templates = array();
        $templatePath = _PS_MODULE_DIR_ . $this->name . '/views/templates/front/';
        $templateNames = $this->getTemplateNames();
        
        $foundTemplateIds = array(0);
        
        // Template natif (0)
        $hasDefaultOspb = file_exists($templatePath . 'template0/ospb.tpl');
        
        // Récupérer le nom personnalisé du template 0 s'il existe
        $defaultName = isset($templateNames[0]) && !empty($templateNames[0]['friendly_name']) ? 
            $templateNames[0]['friendly_name'] : 
            $this->l('Default Theme Template');
        
        $templates[] = array(
            'id' => 0,
            'folder' => 'template0',
            'name' => $defaultName,
            'has_template' => true,
            'has_ospb' => $hasDefaultOspb,
            'last_modified' => $hasDefaultOspb ? date('Y-m-d H:i:s', filemtime($templatePath . 'template0/ospb.tpl')) : null,
            'is_native' => true,
            'ospb' => $hasDefaultOspb ? $templateNames[0]['ospb'] : false,
            'mobile_sticky_bottom' => $hasDefaultOspb ? $templateNames[0]['mobile_sticky_bottom'] : false
        );

        if (is_dir($templatePath)) {
            $folders = scandir($templatePath);
            foreach ($folders as $folder) {
                if ($folder !== '.' && $folder !== '..' && is_dir($templatePath . $folder)) {
                    if (preg_match('/^template(\d+)$/', $folder, $matches)) {
                        $templateId = (int)$matches[1];
                        if ($templateId === 0) continue;
                        
                        $foundTemplateIds[] = $templateId;
                        
                        $hasTemplate = file_exists($templatePath . $folder . '/template.tpl');
                        $hasOspb = file_exists($templatePath . $folder . '/ospb.tpl');
                        $lastModified = max(
                            $hasTemplate ? filemtime($templatePath . $folder . '/template.tpl') : 0,
                            $hasOspb ? filemtime($templatePath . $folder . '/ospb.tpl') : 0
                        );

                        // Si ospb.tpl n'existe pas, on force ospb et mobile_sticky_bottom à false
                        if (!$hasOspb && isset($templateNames[$templateId])) {
                            $sql = "UPDATE `"._DB_PREFIX_."snt_ppt_templates` 
                                    SET `ospb` = 0, 
                                        `mobile_sticky_bottom` = 0 
                                    WHERE id_template = ".$templateId;
                            Db::getInstance()->execute($sql);
                            
                            // Mettre à jour les valeurs en mémoire
                            $templateNames[$templateId]['ospb'] = false;
                            $templateNames[$templateId]['mobile_sticky_bottom'] = false;
                        }
                        
                        $templates[] = array(
                            'id' => $templateId,
                            'folder' => $folder,
                            'name' => isset($templateNames[$templateId]) ? 
                                $templateNames[$templateId]['friendly_name'] : 
                                'Template ' . $templateId,
                            'has_template' => $hasTemplate,
                            'has_ospb' => $hasOspb,
                            'last_modified' => $lastModified ? date('Y-m-d H:i:s', $lastModified) : null,
                            'is_native' => false,
                            'ospb' => $hasOspb ? (isset($templateNames[$templateId]) ? $templateNames[$templateId]['ospb'] : false) : false,
                            'mobile_sticky_bottom' => $hasOspb ? (isset($templateNames[$templateId]) ? $templateNames[$templateId]['mobile_sticky_bottom'] : false) : false
                        );

                        if (!isset($templateNames[$templateId])) {
                            $sql = "INSERT IGNORE INTO `"._DB_PREFIX_."snt_ppt_templates` 
                                    (`id_template`, `folder_name`, `friendly_name`, `ospb`, `mobile_sticky_bottom`) 
                                    VALUES ($templateId, '".pSQL($folder)."', '', 0, 0)";
                            Db::getInstance()->execute($sql);
                        }
                    }
                }
            }
        }

        // Supprimer les templates qui n'existent plus
        if (!empty($foundTemplateIds)) {
            $sql = "UPDATE `"._DB_PREFIX_."snt_ppt` 
                    SET id_template = 0 
                    WHERE id_template NOT IN (" . implode(',', $foundTemplateIds) . ")";
            Db::getInstance()->execute($sql);

            $sql = "DELETE FROM `"._DB_PREFIX_."snt_ppt_templates` 
                    WHERE id_template NOT IN (" . implode(',', $foundTemplateIds) . ")";
            Db::getInstance()->execute($sql);
        }
        
        return $templates;
    }

    private function getTemplateNames()
    {
        $names = array();
        $sql = "SELECT * FROM `"._DB_PREFIX_."snt_ppt_templates`";
        $results = Db::getInstance()->executeS($sql);
        
        if ($results) {
            foreach ($results as $row) {
                $names[$row['id_template']] = array(
                    'folder_name' => $row['folder_name'],
                    'friendly_name' => $row['friendly_name'],
                    'ospb' => $row['ospb'],
                    'mobile_sticky_bottom' => $row['mobile_sticky_bottom']
                );
            }
        }
        
        return $names;
    }

    private function generateTemplateTable($templates)
    {
        $html = '<div class="table-responsive-wrapper">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>'.$this->l('ID').'</th>
                        <th>'.$this->l('Name').'</th>
                        <th>'.$this->l('Folder').'</th>
                        <th>'.$this->l('Scroll Bar').'</th>
                        <th>'.$this->l('Mobile Position').'</th>
                        <th>'.$this->l('Last Modified').'</th>
                    </tr>
                </thead>
                <tbody>';
        
        foreach ($templates as $template) {
            $rowClass = '';
            $switchDisabled = !$template['has_ospb'] ? ' disabled="disabled"' : '';
            
            $html .= '<tr class="'.$rowClass.'">
                <td>'.$template['id'].'</td>
                <td>
                    <input type="text" 
                        name="template_name_'.$template['id'].'" 
                        class="template-name" 
                        data-id="'.$template['id'].'" 
                        value="'.htmlspecialchars($template['name']).'" 
                        placeholder="'.$this->l('Enter template name').'">
                </td>
                <td>'.$template['folder'].'</td>
                <td>
                    <div class="switch prestashop-switch fixed-width-lg">
                        <input type="radio" name="ospb_'.$template['id'].'" id="ospb_'.$template['id'].'_on" value="1" '.($template['ospb'] ? 'checked="checked"' : '').$switchDisabled.'>
                        <label for="ospb_'.$template['id'].'_on">'.$this->l('Yes').'</label>
                        <input type="radio" name="ospb_'.$template['id'].'" id="ospb_'.$template['id'].'_off" value="0" '.(!$template['ospb'] ? 'checked="checked"' : '').$switchDisabled.'>
                        <label for="ospb_'.$template['id'].'_off">'.$this->l('No').'</label>
                        <a class="slide-button btn"></a>
                    </div>
                    '.(!$template['has_ospb'] ? '<div class="text-muted small">'.$this->l('No ospb.tpl file found').'</div>' : '').'
                </td>
                <td>
                    <div class="switch prestashop-switch fixed-width-lg">
                        <input type="radio" name="mobile_sticky_bottom_'.$template['id'].'" id="mobile_sticky_bottom_'.$template['id'].'_on" value="1" '.($template['mobile_sticky_bottom'] ? 'checked="checked"' : '').$switchDisabled.'>
                        <label for="mobile_sticky_bottom_'.$template['id'].'_on">'.$this->l('Bottom').'</label>
                        <input type="radio" name="mobile_sticky_bottom_'.$template['id'].'" id="mobile_sticky_bottom_'.$template['id'].'_off" value="0" '.(!$template['mobile_sticky_bottom'] ? 'checked="checked"' : '').$switchDisabled.'>
                        <label for="mobile_sticky_bottom_'.$template['id'].'_off">'.$this->l('Top').'</label>
                        <a class="slide-button btn"></a>
                    </div>
                    '.(!$template['has_ospb'] ? '<div class="text-muted small">'.$this->l('Mobile position requires ospb.tpl').'</div>' : '').'
                </td>
                <td>'.($template['last_modified'] ?: '-').'</td>
            </tr>';
        }
        
        $html .= '</tbody></table></div>';
        
        return $html;
    }

    private function getRandomProduct()
    {
        $sql = "SELECT p.id_product, pl.name, p.reference 
                FROM "._DB_PREFIX_."product p 
                LEFT JOIN "._DB_PREFIX_."product_lang pl ON (p.id_product = pl.id_product) 
                WHERE pl.id_lang = ".(int)$this->context->language->id." 
                AND p.active = 1 
                ORDER BY RAND() 
                LIMIT 1";
                
        return Db::getInstance()->getRow($sql);
    }

    public function ajaxProcessPreviewTemplate()
    {
        $template_id = (int)Tools::getValue('template_id');
        $product = $this->getRandomProduct();
        
        if (!$product) {
            die(json_encode([
                'error' => true,
                'message' => $this->l('No product found')
            ]));
        }

        // Generate preview URL
        $previewUrl = $this->context->link->getProductLink($product['id_product'], null, null, null, null, null, null, null);
        $previewUrl .= (strpos($previewUrl, '?') !== false ? '&' : '?') . 'preview_template=' . $template_id;

        die(json_encode([
            'error' => false,
            'preview_url' => $previewUrl,
            'product_name' => $product['name']
        ]));
    }

    public function ajaxProcessUpdateTemplateName()
    {
        $template_id = (int)Tools::getValue('template_id');
        $new_name = pSQL(Tools::getValue('name'));
        
        // Permettre un nom vide (NULL)
        $sql = "UPDATE `"._DB_PREFIX_."snt_ppt_templates` 
                SET `friendly_name` = " . ($new_name ? "'".pSQL($new_name)."'" : "NULL") . "
                WHERE id_template = ".(int)$template_id;
                
        if (Db::getInstance()->execute($sql)) {
            die(json_encode([
                'error' => false,
                'message' => $this->l('Template name updated successfully')
            ]));
        }
        
        die(json_encode([
            'error' => true,
            'message' => $this->l('Error updating template name')
        ]));
    }

    public function loadTranslations()
    {
        if (file_exists(_PS_MODULE_DIR_.$this->name.'/translations/'.$this->context->language->iso_code.'.php')) {
            include_once(_PS_MODULE_DIR_.$this->name.'/translations/'.$this->context->language->iso_code.'.php');
            return true;
        }
        return false;
    }

    public function hookDisplayOspbCta($params)
    {
        // Get product ID from params
        $id_product = (int)$params['id_product'];
        

        // Get configuration from database
        $sql = 'SELECT id_template FROM ' . _DB_PREFIX_ . 'snt_ppt 
                WHERE id_product = ' . $id_product;
        $template_number = Db::getInstance()->getValue($sql);
        
        // Default to template 0 if no configuration found
        $template_number = $template_number ?: 0;

        // Return the appropriate template
        return $this->display(__FILE__, 'views/templates/front/template'.$template_number.'/ospb.tpl');

    }
}
