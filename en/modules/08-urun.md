# Products, Prices and Units

[← Home](../README.md) · [Türkçe](../../moduller/08-urun.md) · 21 tables

| Table | Description |
|---|---|
| [`product_template`](#product_template) | Product templates (product records) |
| [`product_product`](#product_product) | Product variants (the item that is actually moved) |
| [`product_category`](#product_category) | Product categories |
| [`product_attribute`](#product_attribute) | Product attributes (such as color or size) |
| [`product_attribute_value`](#product_attribute_value) | Attribute values (such as red or XL) |
| [`product_attribute_custom_value`](#product_attribute_custom_value) | Custom values typed by the customer on orders |
| [`product_template_attribute_line`](#product_template_attribute_line) | Attributes used on products |
| [`product_template_attribute_value`](#product_template_attribute_value) | Attribute values used on products and their extra prices |
| [`product_pricelist`](#product_pricelist) | Pricelists |
| [`product_pricelist_item`](#product_pricelist_item) | Pricelist rules |
| [`product_supplierinfo`](#product_supplierinfo) | Vendor prices |
| [`product_uom`](#product_uom) | Other units and barcodes of the product |
| [`product_combo`](#product_combo) | Combo choice groups |
| [`product_combo_item`](#product_combo_item) | Products in a combo group |
| [`product_document`](#product_document) | Product documents |
| [`product_tag`](#product_tag) | Product tags |
| [`product_base_unit`](#product_base_unit) | Units used in unit price display |
| [`product_value`](#product_value) | Product cost changes |
| [`uom_uom`](#uom_uom) | Units of measure |
| [`barcode_nomenclature`](#barcode_nomenclature) | Barcode rule sets |
| [`barcode_rule`](#barcode_rule) | Barcode rules |

## product_template

Product templates (product records)

> Odoo model `product.template`, added by the `product` module.

> The name, category, sales price and unit are here. Stock, order and invoice lines are linked to the variant (`product_product`), not to the template. Even a product without variants has one variant row.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Product name [translatable] |
| `default_code` | varchar |  | Internal reference (item code); set if the template has a single variant |
| `type` | varchar |  | Type (consu: Goods, service: Service, combo: Combo) |
| `description` | jsonb |  | Internal note [translatable] |
| `description_purchase` | jsonb |  | Purchase description [translatable] |
| `description_sale` | jsonb |  | Sales description [translatable] |
| `service_tracking` | varchar |  | Record to create when the order is confirmed. Values: `no`, `event`, `partnership`, `subcontract`, `repair`, `event_booth`, `task_global_project`, `task_in_project`, `project_only`, `course` |
| `is_storable` | boolean |  | Is inventory tracked? This field tells whether goods are kept in stock |
| `categ_id` | integer |  | Product category |
| `list_price` | double precision |  | Sales price (excluding variant extra prices) |
| `volume` | numeric |  | Volume |
| `weight` | numeric |  | Weight |
| `sale_ok` | boolean |  | Can it be sold? |
| `purchase_ok` | boolean |  | Can it be purchased? |
| `uom_id` | integer |  | Base unit of measure of the product; stock is kept in this unit |
| `company_id` | integer |  | Company; empty means all companies |
| `has_configurable_attributes` | boolean |  | Does it have configurable attributes? |
| `product_properties` | jsonb |  | Values of the properties |
| `property_account_income_id` | jsonb |  | Income account; the category's if empty [per company, `account` module] |
| `property_account_expense_id` | jsonb |  | Expense account; the category's if empty [per company, `account` module] |
| `property_stock_production` | jsonb |  | Production location [per company, `stock` module] |
| `property_stock_inventory` | jsonb |  | Inventory adjustment location [per company, `stock` module] |
| `responsible_id` | jsonb |  | Responsible user [per company, `stock` module] |
| `tracking` | varchar |  | Tracking (lot: By lot, serial: By serial number); not tracked if empty [`stock` module] |
| `lot_sequence_id` | integer |  | Lot or serial number sequence [`stock` module] |
| `description_picking` | jsonb |  | Description printed on transfers [translatable, `stock` module] |
| `description_pickingout` | jsonb |  | Description printed on deliveries [translatable, `stock` module] |
| `description_pickingin` | jsonb |  | Description printed on receipts [translatable, `stock` module] |
| `can_be_expensed` | boolean |  | Can it be entered as an expense? [`hr_expense` module] |
| `available_in_pos` | boolean |  | Is it sold at the point of sale? [`point_of_sale` module] |
| `to_weight` | boolean |  | Is it weighed at the point of sale? [`point_of_sale` module] |
| `public_description` | jsonb |  | Description shown at the point of sale [translatable, `point_of_sale` module] |
| `use_expiration_date` | boolean |  | Track the expiration date? [`product_expiry` module] |
| `expiration_time` | integer |  | Number of days from receipt to the expiration date [`product_expiry` module] |
| `use_time` | integer |  | How many days before expiration the best-before date falls [`product_expiry` module] |
| `removal_time` | integer |  | How many days before expiration it is removed from stock [`product_expiry` module] |
| `alert_time` | integer |  | How many days before expiration an alert is raised [`product_expiry` module] |
| `purchase_method` | varchar |  | Vendor bill control (purchase: Ordered quantity, receive: Received quantity) [`purchase` module] |
| `purchase_line_warn_msg` | text |  | Warning on purchase lines [`purchase` module] |
| `lot_valuated` | boolean |  | Is the cost kept per lot? [`stock_account` module] |
| `service_type` | varchar |  | Delivered quantity of the service (manual: Manual, milestones: Project milestone, timesheet: Timesheet) [`sale` module] |
| `sale_line_warn_msg` | text |  | Warning on sales lines [`sale` module] |
| `reinvoice_policy` | varchar |  | Reinvoicing expenses to the customer (no: No, cost: At cost, sales_price: At sales price) [`sale` module] |
| `sale_delay` | jsonb |  | Customer lead time (days) [per company, `sale` module] |
| `landed_cost_ok` | boolean |  | Is it a landed cost? [`stock_landed_costs` module] |
| `description_ecommerce` | jsonb |  | eCommerce description [translatable, `website_sale` module] |
| `website_sequence` | integer |  | Position in the shop [`website_sale` module] |
| `website_ribbon_id` | integer |  | Ribbon in the shop [`website_sale` module] |
| `compare_list_price` | numeric |  | Price shown struck through [`website_sale` module] |
| `allow_out_of_stock_order` | boolean |  | Sell when out of stock? [`website_sale` module] |
| `available_threshold` | double precision |  | Threshold below which the remaining quantity is shown [`website_sale` module] |
| `show_availability` | boolean |  | Show the remaining quantity? [`website_sale` module] |
| `out_of_stock_message` | jsonb |  | Out-of-stock message [translatable, `website_sale` module] |
| `publish_date` | timestamp |  | Publication time [`website_sale` module] |
| `project_template_id` | jsonb |  | Project template [per company, `sale_project` module] |
| `task_template_id` | jsonb |  | Task template [per company, `sale_project` module] |
| `split_method_landed_cost` | varchar |  | Split method of the landed cost [`stock_landed_costs` module] |
| `invoice_policy` | varchar |  | Invoicing policy (order: Ordered quantity, delivery: Delivered quantity) [`sale` module] |
| `pos_sequence` | integer |  | Position at the point of sale [`point_of_sale` module] |
| `email_template_id` | integer |  | Product email sent with the invoice [`product_email_template` module] |
| `grade_id` | integer |  | Partner level given to the buyer [`partnership` module] |
| `self_order_available` | boolean |  | Show it in self-ordering? [`pos_self_order` module] |
| `product_add_mode` | varchar |  | Variant selection on orders (configurator: One by one, matrix: Through a grid) [`sale_product_matrix` module] |
| `suggest_optional_products` | boolean |  | Suggest optional products automatically? [`website_sale` module] |
| `suggest_accessory_products` | boolean |  | Suggest accessories automatically? [`website_sale` module] |
| `suggest_alternative_products` | boolean |  | Suggest similar products automatically? [`website_sale` module] |
| `suggested_products_last_update` | timestamp |  | Last time the suggestions were computed [`website_sale` module] |
| `website_size_x` | integer |  | Width it takes up in the shop [`website_sale` module] |
| `website_size_y` | integer |  | Height it takes up in the shop [`website_sale` module] |
| `minimum_quantity` | integer |  | Minimum order quantity in the shop [`website_sale` module] |
| `variants_default_code` | varchar |  | Internal references of the variants (for searching) [`website_sale` module] |
| `service_upsell_threshold` | double precision |  | Consumption ratio that triggers the upsell warning [`sale_timesheet` module] |
| `barcode` | varchar |  | Barcode |
| `can_image_1024_be_zoomed` | boolean |  | Can the image be zoomed? |
| `is_favorite` | boolean |  | Is it a favorite? |
| `base_unit_count` | numeric |  | Quantity contained in the product, for displaying the unit price |
| `base_unit_id` | integer |  | Unit used for displaying the unit price |
| `l10n_tr_default_sales_return_account_id` | jsonb |  | Sales return account for Turkey [per company, `l10n_tr` module] |
| `project_id` | jsonb |  | Project [per company, `sale_project` module] |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale` module] |
| `is_published` | boolean |  | Published on the website? [`website_sale` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_sale` module] |
| `published_date` | timestamp |  | Time of publication [`website_sale` module] |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? [`website_sale` module] |
| `website_meta_title` | jsonb |  | Search engine title [translatable, `website_sale` module] |
| `website_meta_description` | jsonb |  | Search engine description [translatable, `website_sale` module] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable, `website_sale` module] |
| `website_meta_og_img` | varchar |  | Image for social media sharing [`website_sale` module] |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable, `website_sale` module] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |
| `rating_last_value` | double precision |  | Last rating received [`website_sale` module] |
| `website_description` | jsonb |  | Description shown on the website [translatable, `website_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `categ_id` | [`product_category`](#product_category) | Equals product_category.id |
| `uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `property_account_income_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_expense_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_stock_production` | [`stock_location`](09-stok.md#stock_location) | The per-company value inside the jsonb equals stock_location.id |
| `property_stock_inventory` | [`stock_location`](09-stok.md#stock_location) | The per-company value inside the jsonb equals stock_location.id |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | The per-company value inside the jsonb equals res_users.id |
| `lot_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `website_ribbon_id` | [`product_ribbon`](18-web-magaza.md#product_ribbon) | Equals product_ribbon.id |
| `project_template_id` | [`project_project`](13-proje.md#project_project) | The per-company value inside the jsonb equals project_project.id |
| `task_template_id` | [`project_task`](13-proje.md#project_task) | The per-company value inside the jsonb equals project_task.id |
| `email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `grade_id` | [`res_partner_grade`](01-kisi-sirket-kullanici.md#res_partner_grade) | Equals res_partner_grade.id |
| `base_unit_id` | [`product_base_unit`](#product_base_unit) | Equals product_base_unit.id |
| `l10n_tr_default_sales_return_account_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | The per-company value inside the jsonb equals project_project.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## product_product

Product variants (the item that is actually moved)

> Odoo model `product.product`, added by the `product` module.

> `product_id` on order, stock and invoice lines points to this table. For the name and category, go to `product_template` through `product_tmpl_id`.

> Odoo also shows `product.template` fields on this model, but they are stored in `product_template`, linked through `product_tmpl_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `default_code` | varchar |  | Internal reference (item code) |
| `product_tmpl_id` | integer |  | Product template |
| `barcode` | varchar |  | Barcode |
| `standard_price` | jsonb |  | Unit cost (company currency); separate for each company [per company] |
| `lst_price` | double precision |  | Sales price of the variant |
| `combination_indices` | varchar |  | Numbers of the attribute values that form the variant |
| `volume` | numeric |  | Volume |
| `weight` | numeric |  | Weight |
| `lot_properties_definition` | jsonb |  | Definition of the properties on lots [`stock` module] |
| `hs_code` | varchar |  | HS code [`stock_delivery` module] |
| `country_of_origin` | integer |  | Country of origin [`stock_delivery` module] |
| `can_image_variant_1024_be_zoomed` | boolean |  | Can the variant image be zoomed? |
| `variant_ribbon_id` | integer |  | Variant-specific ribbon [`website_sale` module] |
| `is_favorite` | boolean |  | Is it a favorite? |
| `base_unit_count` | numeric |  | Quantity contained in the product, for displaying the unit price |
| `base_unit_id` | integer |  | Unit used for displaying the unit price |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | Equals product_template.id |
| `country_of_origin` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `variant_ribbon_id` | [`product_ribbon`](18-web-magaza.md#product_ribbon) | Equals product_ribbon.id |
| `base_unit_id` | [`product_base_unit`](#product_base_unit) | Equals product_base_unit.id |

## product_category

Product categories

> Odoo model `product.category`, added by the `product` module.

> Accounts and the costing method are set on the category.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `product_properties_definition` | jsonb |  | Definition of the properties on products |
| `property_account_income_categ_id` | jsonb |  | Income account [per company, `account` module] |
| `property_account_expense_categ_id` | jsonb |  | Expense account [per company, `account` module] |
| `property_valuation` | jsonb |  | Inventory valuation (periodic: Periodic, real_time: Perpetual) [per company, `account` module] |
| `property_stock_valuation_account_id` | jsonb |  | Stock valuation account [per company, `account` module] |
| `property_stock_journal` | jsonb |  | Stock journal [per company, `account` module] |
| `property_cost_method` | jsonb |  | Costing method (standard: Standard price, average: Average cost, fifo: First in, first out) [per company, `account` module] |
| `property_price_difference_account_id` | jsonb |  | Price difference account [per company, `account` module] |
| `property_account_bills_to_receive_id` | jsonb |  | Goods received, bill pending account [per company, `purchase` module] |
| `property_account_billed_not_received_id` | jsonb |  | Billed but not received account [per company, `purchase` module] |
| `property_stock_account_production_cost_id` | jsonb |  | Production cost account [per company, `mrp_account` module] |
| `property_account_invoices_to_issue_id` | jsonb |  | Invoices to issue account [per company, `sale` module] |
| `property_account_invoiced_not_delivered_id` | jsonb |  | Invoiced but not delivered account [per company, `sale` module] |
| `packaging_reserve_method` | varchar |  | Packaging reservation (full: Full packagings only, partial: Can be split) [`stock` module] |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `removal_strategy_id` | integer |  | Removal strategy [`stock` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `property_account_income_categ_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_expense_categ_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_stock_valuation_account_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_stock_journal` | [`account_journal`](02-muhasebe.md#account_journal) | The per-company value inside the jsonb equals account_journal.id |
| `property_price_difference_account_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_bills_to_receive_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_billed_not_received_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_stock_account_production_cost_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_invoices_to_issue_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_invoiced_not_delivered_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `parent_id` | [`product_category`](#product_category) | Equals product_category.id |
| `removal_strategy_id` | [`product_removal`](09-stok.md#product_removal) | Equals product_removal.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_attribute

Product attributes (such as color or size)

> Odoo model `product.attribute`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `create_variant` | varchar |  | Variant creation (always: Immediately, dynamic: When ordered, no_variant: Never) |
| `display_type` | varchar |  | Selector type (radio: Radio buttons, pills: Pills, select: List, color: Color, multi: Multiple choice, image: Image, range: Range) |
| `visibility` | varchar |  | Visible in the shop filter?. Values: `visible`, `hidden` [`website_sale` module] |
| `preview_variants` | varchar |  | Preview on the product card (visible: Visible, hidden: Hidden, hover: On hover) [`website_sale` module] |
| `is_thumbnail_visible` | boolean |  | Show thumbnails? [`website_sale` module] |
| `external_identifier` | varchar |  | Identifier used in external product feeds [`website_sale` module] |
| `category_id` | integer |  | Category [`website_sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`product_attribute_category`](18-web-magaza.md#product_attribute_category) | Equals product_attribute_category.id |

## product_attribute_value

Attribute values (such as red or XL)

> Odoo model `product.attribute.value`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `default_extra_price` | double precision |  | Default extra price |
| `is_custom` | boolean |  | Can the customer type free text? |
| `html_color` | varchar |  | Color code |
| `attribute_id` | integer |  | Product attribute |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `attribute_id` | [`product_attribute`](#product_attribute) | Equals product_attribute.id |

## product_attribute_custom_value

Custom values typed by the customer on orders

> Odoo model `product.attribute.custom.value`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `custom_product_template_attribute_value_id` | integer |  | Attribute value |
| `custom_value` | varchar |  | Text typed by the customer |
| `sale_order_template_line_id` | integer |  | Quotation template line [`sale_management` module] |
| `uuid` | varchar |  | Unique identifier [`point_of_sale` module] |
| `pos_order_line_id` | integer |  | Point of sale order line [`point_of_sale` module] |
| `sale_order_line_id` | integer |  | Sales order line [`sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `custom_product_template_attribute_value_id` | [`product_template_attribute_value`](#product_template_attribute_value) | Equals product_template_attribute_value.id |
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | Equals sale_order_template_line.id |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | Equals pos_order_line.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |

## product_template_attribute_line

Attributes used on products

> Odoo model `product.template.attribute.line`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Product template |
| `value_count` | integer |  | Number of values |
| `attribute_id` | integer |  | Product attribute |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | Equals product_template.id |
| `attribute_id` | [`product_attribute`](#product_attribute) | Equals product_attribute.id |

## product_template_attribute_value

Attribute values used on products and their extra prices

> Odoo model `product.template.attribute.value`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Product template |
| `ptav_active` | boolean |  | Active? |
| `product_attribute_value_id` | integer |  | Attribute value |
| `attribute_line_id` | integer |  | Attribute line of the product |
| `price_extra` | double precision |  | Amount added to the sales price |
| `show_price_extra` | boolean |  | Show the extra price? |
| `attribute_id` | integer |  | Product attribute |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | Equals product_template.id |
| `product_attribute_value_id` | [`product_attribute_value`](#product_attribute_value) | Equals product_attribute_value.id |
| `attribute_line_id` | [`product_template_attribute_line`](#product_template_attribute_line) | Equals product_template_attribute_line.id |
| `attribute_id` | [`product_attribute`](#product_attribute) | Equals product_attribute.id |

## product_pricelist

Pricelists

> Odoo model `product.pricelist`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Promotion code [`website_sale` module] |
| `tax_display` | varchar |  | Display in the shop (tax_included: Tax included, tax_excluded: Tax excluded) [`website_sale` module] |
| `selectable` | boolean |  | Can the customer choose it? [`website_sale` module] |
| `currency_id` | integer |  | Currency |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## product_pricelist_item

Pricelist rules

> Odoo model `product.pricelist.item`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Product template |
| `product_id` | integer |  | Product variant |
| `applied_on` | varchar |  | Applies to (3_global: All products, 2_product_category: Category, 1_product: Product, 0_product_variant: Variant) |
| `base` | varchar |  | Based on (list_price: Sales price, standard_price: Cost, pricelist: Other pricelist) |
| `base_pricelist_id` | integer |  | Base pricelist |
| `compute_price` | varchar |  | Computation (discount: Discount, markup: Markup, fixed: Fixed price) |
| `fixed_price` | double precision |  | Fixed price |
| `price_discount` | numeric |  | Discount percentage |
| `price_round` | double precision |  | Rounding step |
| `price_surcharge` | double precision |  | Added amount |
| `price_min_margin` | double precision |  | Minimum margin amount |
| `price_max_margin` | double precision |  | Maximum margin amount |
| `min_quantity` | numeric |  | Minimum quantity |
| `date_start` | timestamp |  | Start of validity |
| `date_end` | timestamp |  | End of validity |
| `pricelist_id` | integer |  | Pricelist |
| `currency_id` | integer |  | Currency |
| `categ_id` | integer |  | Product category |
| `uom_id` | integer |  | Unit of measure |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | Equals product_template.id |
| `product_id` | [`product_product`](#product_product) | Equals product_product.id |
| `base_pricelist_id` | [`product_pricelist`](#product_pricelist) | Equals product_pricelist.id |
| `pricelist_id` | [`product_pricelist`](#product_pricelist) | Equals product_pricelist.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `categ_id` | [`product_category`](#product_category) | Equals product_category.id |
| `uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_supplierinfo

Vendor prices

> Odoo model `product.supplierinfo`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Product template |
| `product_id` | integer |  | Variant; empty means all variants |
| `partner_id` | integer |  | Vendor |
| `product_name` | varchar |  | Vendor's product name |
| `product_code` | varchar |  | Vendor's product code |
| `min_qty` | numeric |  | Minimum quantity |
| `price` | double precision |  | Unit price (vendor currency) |
| `delay` | integer |  | Lead time (days) |
| `date_start` | date |  | Start date of the price |
| `date_end` | date |  | End date of the price |
| `purchase_requisition_line_id` | integer |  | Source agreement line [`purchase_requisition` module] |
| `uom_id` | integer |  | Unit of measure |
| `currency_id` | integer |  | Currency |
| `discount` | numeric |  | Discount percentage |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | Equals product_template.id |
| `product_id` | [`product_product`](#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `purchase_requisition_line_id` | [`purchase_requisition_line`](07-satinalma.md#purchase_requisition_line) | Equals purchase_requisition_line.id |
| `uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_uom

Other units and barcodes of the product

> Odoo model `product.uom`, added by the `product` module.

> Replaced the `product_packaging` table in 19.0; packagings are now units of measure.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `barcode` | varchar |  | Barcode of this unit |
| `uom_id` | integer |  | Unit of measure |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](#product_product) | Equals product_product.id |
| `uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_combo

Combo choice groups

> Odoo model `product.combo`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `qty_max` | integer |  | Maximum choices [`point_of_sale` module] |
| `qty_free` | integer |  | Number of free choices [`point_of_sale` module] |
| `is_upsell` | boolean |  | Is it an upsell group? [`point_of_sale` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_combo_item

Products in a combo group

> Odoo model `product.combo.item`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `combo_id` | integer |  | Combo group |
| `extra_price` | double precision |  | Extra price |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](#product_product) | Equals product_product.id |
| `combo_id` | [`product_combo`](#product_combo) | Equals product_combo.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## product_document

Product documents

> Odoo model `product.document`, added by the `product` module.

> Odoo also shows `ir.attachment` fields on this model, but they are stored in `ir_attachment`, linked through `ir_attachment_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_attachment_id` | integer |  | File |
| `attached_on_sale` | varchar |  | Visibility in sales (hidden: Hidden, quotation: On quotations, sale_order: On order confirmation, shown_on_product_page: On the product page) [`sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## product_tag

Product tags

> Odoo model `product.tag`, added by the `product` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `visible_to_customers` | boolean |  | Visible to customers? |
| `pos_description` | jsonb |  | Description shown at the point of sale [translatable, `point_of_sale` module] |
| `sequence` | integer |  | Sequence |
| `color` | varchar |  | Number of the color used on screen |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## product_base_unit

Units used in unit price display

> Odoo model `product.base.unit`, added by the `product` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |

## product_value

Product cost changes

> Odoo model `product.value`, added by the `stock_account` module.

> New in 19.0. Holds new costs entered manually and corrections to move values.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Stock move whose value was corrected |
| `product_id` | integer |  | Product variant |
| `date` | timestamp |  | Effective time |
| `user_id` | integer |  | User (responsible) |
| `value` | numeric |  | New value |
| `old_cost` | double precision |  | Old unit cost |
| `new_cost` | double precision |  | New unit cost |
| `old_value` | numeric |  | Old stock value |
| `new_value` | numeric |  | New stock value |
| `lot_id` | integer |  | Lot or serial number |
| `quantity` | numeric |  | Quantity |
| `description` | varchar |  | Description |
| `account_move_id` | integer |  | Related accounting document |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `product_id` | [`product_product`](#product_product) | Equals product_product.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `lot_id` | [`stock_lot`](09-stok.md#stock_lot) | Equals stock_lot.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## uom_uom

Units of measure

> Odoo model `uom.uom`, added by the `uom` module.

> Unit categories were removed in 19.0. Units form a chain through `relative_uom_id`; `factor` is the equivalent in the root unit. Conversion: `quantity * a.factor / b.factor`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `relative_factor` | numeric |  | How many of the reference unit it contains (12 for a dozen) |
| `relative_uom_id` | integer |  | Reference unit |
| `factor` | numeric |  | Equivalent in the root unit |
| `unece_code` | varchar |  | Unit code used in electronic invoices [`account_edi_ubl_cii` module] |
| `package_type_id` | integer |  | Package type [`stock` module] |
| `is_pos_groupable` | boolean |  | Merge lines at the point of sale? [`point_of_sale` module] |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `relative_uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
| `package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | Equals stock_package_type.id |

## barcode_nomenclature

Barcode rule sets

> Odoo model `barcode.nomenclature`, added by the `barcodes` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `upc_ean_conv` | varchar |  | UPC/EAN conversion. Values: `none`, `ean2upc`, `upc2ean`, `always` |
| `is_gs1_nomenclature` | boolean |  | Are they GS1 rules? [`barcodes_gs1_nomenclature` module] |
| `gs1_separator_fnc1` | varchar |  | GS1 separator [`barcodes_gs1_nomenclature` module] |

## barcode_rule

Barcode rules

> Odoo model `barcode.rule`, added by the `barcodes` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `type` | varchar |  | What the barcode represents |
| `barcode_nomenclature_id` | integer |  | Rule set |
| `encoding` | varchar |  | Barcode type. Values: `any`, `ean13`, `ean8`, `upca`, `gs1-128` |
| `pattern` | varchar |  | Barcode pattern |
| `alias` | varchar |  | Replacement barcode |
| `gs1_content_type` | varchar |  | GS1 content type. Values: `date`, `measure`, `identifier`, `alpha` [`barcodes_gs1_nomenclature` module] |
| `associated_uom_id` | integer |  | Unit of measure [`barcodes_gs1_nomenclature` module] |
| `gs1_decimal_usage` | boolean |  | Does the number in the barcode have decimals? [`barcodes_gs1_nomenclature` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `barcode_nomenclature_id` | [`barcode_nomenclature`](#barcode_nomenclature) | Equals barcode_nomenclature.id |
| `associated_uom_id` | [`uom_uom`](#uom_uom) | Equals uom_uom.id |
