# Point of Sale (POS)

[← Home](../README.md) · [Türkçe](../../moduller/17-satis-noktasi.md) · 20 tables

| Table | Description |
|---|---|
| [`pos_order`](#pos_order) | Point of sale orders (receipts) |
| [`pos_order_line`](#pos_order_line) | Point of sale order lines |
| [`pos_payment`](#pos_payment) | Point of sale payments |
| [`pos_payment_method`](#pos_payment_method) | Point of sale payment methods |
| [`pos_session`](#pos_session) | POS sessions (opening and closing) |
| [`pos_config`](#pos_config) | Points of sale (register definitions) |
| [`pos_category`](#pos_category) | POS product categories |
| [`pos_bill`](#pos_bill) | List of bills and coins |
| [`pos_printer`](#pos_printer) | Kitchen and receipt printers |
| [`pos_note`](#pos_note) | Predefined POS notes |
| [`pos_preset`](#pos_preset) | Preset order types (dine-in, takeout, delivery) |
| [`pos_prep_order`](#pos_prep_order) | Orders sent to the kitchen |
| [`pos_prep_line`](#pos_prep_line) | Order lines sent to the kitchen |
| [`pos_snooze`](#pos_snooze) | Products temporarily unavailable at the POS |
| [`pos_pack_operation_lot`](#pos_pack_operation_lot) | Lot and serial numbers of POS lines |
| [`pos_course`](#pos_course) | Courses (such as soup or main course) |
| [`restaurant_floor`](#restaurant_floor) | Restaurant floors |
| [`restaurant_table`](#restaurant_table) | Restaurant tables |
| [`restaurant_order_course`](#restaurant_order_course) | Courses in an order |
| [`pos_self_order_custom_link`](#pos_self_order_custom_link) | Custom links on the self-ordering screen |

## pos_order

Point of sale orders (receipts)

> Odoo model `pos.order`, added by the `point_of_sale` module.

> Refunds are separate orders with negative amounts. They are kept apart from sales orders (`sale_order`). In 20.0, POS sales are written to `account_move` as customer invoices when the session is closed; do not add the POS total to the invoiced revenue again.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Order name |
| `partner_id` | integer |  | Customer |
| `employee_id` | integer |  | Employee who made the sale [`pos_hr` module] |
| `date_order` | timestamp |  | Order time (UTC) |
| `state` | varchar |  | Status (draft: New, cancel: Cancelled, paid: Paid, done: Posted) |
| `user_id` | integer |  | User who made the sale |
| `amount_total` | numeric |  | Amount including tax |
| `amount_tax` | numeric |  | Tax amount |
| `amount_paid` | numeric |  | Amount paid |
| `amount_return` | numeric |  | Change given |
| `amount_difference` | numeric |  | Difference |
| `is_refund` | boolean |  | Is it a refund? |
| `account_move` | integer |  | Issued invoice |
| `pos_reference` | varchar |  | Receipt number |
| `tracking_number` | varchar |  | Short order number |
| `session_id` | integer |  | POS session |
| `config_id` | integer |  | Point of sale |
| `sale_journal` | integer |  | Sales journal |
| `to_invoice` | boolean |  | Was an invoice requested? |
| `general_customer_note` | text |  | Customer note |
| `internal_note` | text |  | Internal note |
| `nb_print` | integer |  | Number of prints |
| `is_tipped` | boolean |  | Is there a tip? |
| `tip_amount` | numeric |  | Tip amount |
| `preset_id` | integer |  | Order type (such as takeout or dine-in) |
| `preset_time` | timestamp |  | Pickup or delivery time |
| `floating_order_name` | varchar |  | Name given to the order |
| `table_id` | integer |  | Table [`pos_restaurant` module] |
| `customer_count` | integer |  | Number of people [`pos_restaurant` module] |
| `cashier` | varchar |  | Cashier's name [`pos_hr` module] |
| `shipping_date` | date |  | Shipping date [`pos_stock` module] |
| `source` | varchar |  | Where the order came from (pos: Register, mobile: Customer's phone, kiosk: Kiosk) |
| `currency_rate` | numeric |  | Exchange rate |
| `ticket_code` | varchar |  | Code for requesting an invoice from the receipt |
| `crm_team_id` | integer |  | Sales team [`pos_sale` module] |
| `print_history` | jsonb |  | History of what was printed to the kitchen |
| `has_deleted_line` | boolean |  | Does it have deleted lines? |
| `defer_invoice_pdf` | boolean |  | Generate the invoice PDF later? |
| `applied_codes` | jsonb |  | Applied discount codes [`pos_loyalty` module] |
| `active_rewards` | jsonb |  | Applied rewards [`pos_loyalty` module] |
| `active_payment_programs` | jsonb |  | Gift card or eWallet programs used for payment [`pos_loyalty` module] |
| `disabled_program_ids` | jsonb |  | Programs turned off by the cashier [`pos_loyalty` module] |
| `next_online_payment_amount` | numeric |  | Next amount to be paid online [`pos_online_payment` module] |
| `table_stand_number` | varchar |  | Table stand number given to the customer [`pos_self_order` module] |
| `self_ordering_table_id` | integer |  | Table where the self-order was placed [`pos_self_order` module] |
| `use_self_order_online_payment` | boolean |  | Will the self-order be paid online? [`pos_online_payment_self_order` module] |
| `pricelist_id` | integer |  | Pricelist |
| `sequence_number` | integer |  | Numeric part of the number |
| `fiscal_position_id` | integer |  | Tax and account mapping rule (fiscal position) |
| `uuid` | varchar |  | Unique identifier |
| `email` | varchar |  | Email address |
| `mobile` | varchar |  | Mobile number |
| `access_token` | varchar |  | Security token used for access through an external link |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `account_move` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `session_id` | [`pos_session`](#pos_session) | Equals pos_session.id |
| `config_id` | [`pos_config`](#pos_config) | Equals pos_config.id |
| `sale_journal` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `preset_id` | [`pos_preset`](#pos_preset) | Equals pos_preset.id |
| `table_id` | [`restaurant_table`](#restaurant_table) | Equals restaurant_table.id |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `self_ordering_table_id` | [`restaurant_table`](#restaurant_table) | Equals restaurant_table.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## pos_order_line

Point of sale order lines

> Odoo model `pos.order.line`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Line number |
| `order_id` | integer |  | POS order |
| `product_id` | integer |  | Product |
| `qty` | numeric |  | Quantity; negative on refunds |
| `price_unit` | numeric |  | Unit price |
| `price_subtotal` | numeric |  | Amount excluding tax (after discount) |
| `price_subtotal_incl` | numeric |  | Amount including tax (after discount) |
| `price_type` | varchar |  | Source of the price (original: Pricelist, manual: Manual, automatic: Automatic) |
| `discount` | numeric |  | Discount percentage |
| `total_cost` | double precision |  | Total cost |
| `is_total_cost_computed` | boolean |  | Was the cost computed? |
| `full_product_name` | varchar |  | Product name printed on the receipt |
| `customer_note` | varchar |  | Customer note |
| `note` | varchar |  | Internal note |
| `notice` | varchar |  | Discount description |
| `refunded_orderline_id` | integer |  | Refunded line |
| `is_edited` | boolean |  | Was it edited? |
| `is_reward_line` | boolean |  | Is it a reward line? [`pos_loyalty` module] |
| `sale_order_origin_id` | integer |  | Linked sales order [`pos_sale` module] |
| `sale_order_line_id` | integer |  | Linked sales order line [`pos_sale` module] |
| `gift_card_vals` | jsonb |  | Details of the gift card sold [`pos_loyalty` module] |
| `combo_id` | integer |  | Combo group [`pos_self_order` module] |
| `down_payment_details` | text |  | Down payment details [`pos_sale` module] |
| `price_extra` | double precision |  | Extra price |
| `uuid` | varchar |  | Unique identifier |
| `combo_parent_id` | integer |  | Parent combo line |
| `combo_item_id` | integer |  | Selected combo item |
| `extra_tax_data` | jsonb |  | Extra data used in the tax computation |
| `event_ticket_id` | integer |  | Event ticket [`pos_event` module] |
| `reward_id` | integer |  | Applied reward [`pos_loyalty` module] |
| `card_id` | integer |  | Loyalty card or coupon [`pos_loyalty` module] |
| `points_cost` | double precision |  | Points spent [`pos_loyalty` module] |
| `course_id` | integer |  | Course [`pos_restaurant` module] |
| `qty_delivered` | double precision |  | Delivered quantity [`pos_sale` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`pos_order`](#pos_order) | Equals pos_order.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `refunded_orderline_id` | [`pos_order_line`](#pos_order_line) | Equals pos_order_line.id |
| `sale_order_origin_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `combo_id` | [`product_combo`](08-urun.md#product_combo) | Equals product_combo.id |
| `combo_parent_id` | [`pos_order_line`](#pos_order_line) | Equals pos_order_line.id |
| `combo_item_id` | [`product_combo_item`](08-urun.md#product_combo_item) | Equals product_combo_item.id |
| `event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | Equals event_event_ticket.id |
| `reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | Equals loyalty_reward.id |
| `card_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | Equals loyalty_card.id |
| `course_id` | [`restaurant_order_course`](#restaurant_order_course) | Equals restaurant_order_course.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## pos_payment

Point of sale payments

> Odoo model `pos.payment`, added by the `point_of_sale` module.

> Change is a separate line with a negative amount, marked with `is_change`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Label |
| `employee_id` | integer |  | Employee [`pos_hr` module] |
| `pos_order_id` | integer |  | POS order |
| `amount` | numeric |  | Amount |
| `payment_method_id` | integer |  | Payment method |
| `payment_date` | timestamp |  | Payment time |
| `is_change` | boolean |  | Is it change? |
| `card_type` | varchar |  | Card type |
| `card_brand` | varchar |  | Card brand |
| `card_no` | varchar |  | Last four digits of the card |
| `cardholder_name` | varchar |  | Cardholder |
| `payment_ref_no` | varchar |  | Payment reference number |
| `payment_method_authcode` | varchar |  | Authorization code |
| `payment_method_issuer_bank` | varchar |  | Card issuer bank |
| `payment_status` | varchar |  | Status received from the payment terminal |
| `ticket` | varchar |  | Payment terminal receipt |
| `transaction_id` | varchar |  | Payment terminal transaction number |
| `account_move_id` | integer |  | Journal entry |
| `session_id` | integer |  | POS session |
| `payment_method_payment_mode` | varchar |  | Method on the payment terminal |
| `online_account_payment_id` | integer |  | Accounting record of the online payment [`pos_online_payment` module] |
| `amount_currency` | numeric |  | Amount in the transaction currency |
| `foreign_currency_id` | integer |  | Transaction's own currency |
| `currency_rate` | double precision |  | Exchange rate on the document date |
| `uuid` | varchar |  | Unique identifier |
| `qr_code` | varchar |  | QR code |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `pos_order_id` | [`pos_order`](#pos_order) | Equals pos_order.id |
| `payment_method_id` | [`pos_payment_method`](#pos_payment_method) | Equals pos_payment_method.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `session_id` | [`pos_session`](#pos_session) | Equals pos_session.id |
| `online_account_payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | Equals account_payment.id |
| `foreign_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## pos_payment_method

Point of sale payment methods

> Odoo model `pos.payment.method`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `type` | varchar |  | Type (cash: Cash, bank: Bank, pay_later: Customer account, online: Online) |
| `journal_id` | integer |  | Journal |
| `receivable_account_id` | integer |  | Intermediary account |
| `outstanding_account_id` | integer |  | Outstanding account used until the bank confirms |
| `account_bank_statement_id` | integer |  | Cash statement |
| `payment_method_type` | varchar |  | Integration (none: None, terminal: Payment terminal, external_qr: Instant QR, cash_machine: Cash machine, bank_qr_code: Bank QR code) |
| `payment_provider` | varchar |  | Payment terminal provider |
| `qr_code_method` | varchar |  | QR code method |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `receivable_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `outstanding_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | Equals account_bank_statement.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## pos_session

POS sessions (opening and closing)

> Odoo model `pos.session`, added by the `point_of_sale` module.

> The accounting entries of the session are in `account_move`, linked through `pos_session_sales_id`, `pos_session_refunds_id` and `pos_session_correction_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Session number |
| `employee_id` | integer |  | Employee [`pos_hr` module] |
| `state` | varchar |  | Status (opening_control: Opening control, opened: In progress, closing_control: Closing control, closed: Closed) |
| `user_id` | integer |  | Opened by |
| `config_id` | integer |  | Point of sale |
| `start_at` | timestamp |  | Opening time |
| `stop_at` | timestamp |  | Closing time |
| `opening_notes` | text |  | Opening note |
| `closing_notes` | text |  | Closing note |
| `bank_statement_id` | integer |  | Cash statement |
| `update_stock_at_closing` | boolean |  | Deduct stock at closing? [`pos_stock` module] |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `config_id` | [`pos_config`](#pos_config) | Equals pos_config.id |
| `bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | Equals account_bank_statement.id |

## pos_config

Points of sale (register definitions)

> Odoo model `pos.config`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Register name [translatable] |
| `picking_type_id` | integer |  | Stock operation type [`pos_stock` module] |
| `journal_id` | integer |  | Sales journal |
| `closing_journal_id` | integer |  | Journal of the closing entry |
| `currency_id` | integer |  | Currency |
| `default_partner_id` | integer |  | Default customer |
| `session_closing_mode` | varchar |  | Session closing (daily: Daily, closing: When closed) |
| `iface_print_auto` | boolean |  | Print receipts automatically? |
| `iface_tax_included` | varchar |  | Price display (subtotal: Tax excluded, total: Tax included) |
| `iface_tipproduct` | boolean |  | Accept tips? |
| `tip_product_id` | integer |  | Tip product |
| `restrict_price_control` | boolean |  | Can only managers change prices? |
| `manual_discount` | boolean |  | Allow line discounts? |
| `receipt_header` | text |  | Text at the top of the receipt |
| `receipt_footer` | text |  | Text at the bottom of the receipt |
| `cash_rounding` | boolean |  | Round amounts? |
| `rounding_method` | integer |  | Rounding method record |
| `only_round_cash_method` | boolean |  | Round only cash payments? |
| `default_fiscal_position_id` | integer |  | Default fiscal position |
| `use_pricelist` | boolean |  | Use pricelists? |
| `use_presets` | boolean |  | Use preset order types? |
| `default_preset_id` | integer |  | Default order type |
| `limit_categories` | boolean |  | Restrict the product categories? |
| `module_pos_restaurant` | boolean |  | Is it a restaurant? |
| `module_pos_discount` | boolean |  | Use global discounts? |
| `module_pos_hr` | boolean |  | Use employee login? |
| `set_maximum_difference` | boolean |  | Set a limit on the cash difference? |
| `amount_authorized_diff` | double precision |  | Allowed cash difference |
| `ship_later` | boolean |  | Allow shipping later? [`pos_stock` module] |
| `warehouse_id` | integer |  | Warehouse [`pos_stock` module] |
| `use_course_allocation` | boolean |  | Use courses? [`pos_restaurant` module] |
| `default_screen` | varchar |  | Start screen (tables: Tables, register: Register) [`pos_restaurant` module] |
| `down_payment_product_id` | integer |  | Down payment product [`pos_sale` module] |
| `last_data_change` | timestamp |  | Last time the settings changed |
| `use_order_printer` | boolean |  | Use an order printer? |
| `session_closing_daily_hour` | double precision |  | Daily closing hour |
| `order_seq_id` | integer |  | Order number sequence |
| `order_backend_seq_id` | integer |  | Back-office order number sequence |
| `order_line_seq_id` | integer |  | Order line number sequence |
| `device_seq_id` | integer |  | Device number sequence |
| `iface_big_scrollbars` | boolean |  | Use large scrollbars? |
| `iface_group_by_categ` | boolean |  | Group products by category? |
| `customer_display_bg_img_name` | varchar |  | Background file of the customer display |
| `is_margins_costs_accessible_to_every_user` | boolean |  | Can everyone see margins and costs? |
| `basic_receipt` | boolean |  | Allow printing a gift receipt without prices? |
| `group_pos_manager_id` | integer |  | POS manager group |
| `group_pos_user_id` | integer |  | POS user group |
| `set_tip_after_payment` | boolean |  | Can the tip be entered after payment? |
| `tip_percentage_1` | integer |  | First suggested tip percentage |
| `tip_percentage_2` | integer |  | Second suggested tip percentage |
| `tip_percentage_3` | integer |  | Third suggested tip percentage |
| `tax_regime_selection` | boolean |  | Can the fiscal position be chosen during the sale? |
| `module_pos_avatax` | boolean |  | Use AvaTax? |
| `module_pos_appointment` | boolean |  | Use online booking? |
| `module_pos_sms` | boolean |  | Use SMS? |
| `use_header_or_footer` | boolean |  | Add a custom header and footer to the receipt? |
| `other_devices` | boolean |  | Are other devices connected? |
| `preparation_devices` | boolean |  | Is there a preparation printer or display? |
| `auto_validate_electronic_payment` | boolean |  | Close the order automatically once the card payment is approved? |
| `show_product_images` | boolean |  | Show product images? |
| `show_category_images` | boolean |  | Show category images? |
| `use_closing_entry_by_product` | boolean |  | Itemize the closing entry by product? |
| `fallback_nomenclature_id` | integer |  | Fallback barcode rules |
| `use_custom_receipt_info` | boolean |  | Print details other than the company's on the receipt? |
| `custom_email` | varchar |  | Email printed on the receipt |
| `custom_website` | varchar |  | Website printed on the receipt |
| `custom_receipt_address` | varchar |  | Custom address printed on the receipt |
| `receipt_address` | varchar |  | Address printed on the receipt |
| `custom_logo_name` | varchar |  | File name of the receipt logo |
| `custom_phone` | varchar |  | Phone printed on the receipt |
| `use_fast_payment` | boolean |  | Use one-tap payment? |
| `iface_printbill` | boolean |  | Can the bill be printed before payment? |
| `use_download_invoice` | boolean |  | Download the invoice at the register? |
| `iface_discount` | boolean |  | Can discounts be given on orders? [`pos_discount` module] |
| `discount_pc` | double precision |  | Default discount percentage [`pos_discount` module] |
| `discount_product_id` | integer |  | Discount product [`pos_discount` module] |
| `use_show_items_on_course_ticket` | boolean |  | Print the items on the course ticket? [`pos_restaurant` module] |
| `floor_plan_settings` | jsonb |  | Floor plan settings [`pos_restaurant` module] |
| `sms_receipt_template_id` | integer |  | Receipt SMS template [`pos_sms` module] |
| `self_ordering_mode` | varchar |  | Self-ordering (nothing: Disabled, consultation: QR menu, mobile: QR menu and ordering, kiosk: Kiosk) [`pos_self_order` module] |
| `self_ordering_service_mode` | varchar |  | Service in self-ordering (counter: Pickup counter, table: At the table, dynamic_qr: Separate QR for each customer) [`pos_self_order` module] |
| `self_ordering_default_language_id` | integer |  | Default language in self-ordering [`pos_self_order` module] |
| `self_ordering_default_user_id` | integer |  | User that self-orders are recorded under [`pos_self_order` module] |
| `self_ordering_pay_after` | varchar |  | When to pay in self-ordering (e.g. meal: after the meal) [`pos_self_order` module] |
| `self_ordering_image_brand_name` | varchar |  | File name of the kiosk logo [`pos_self_order` module] |
| `has_paper` | boolean |  | Is there paper in the kiosk printer? [`pos_self_order` module] |
| `self_ordering_primary_color` | varchar |  | Main color of the kiosk [`pos_self_order` module] |
| `self_order_online_payment_method_id` | integer |  | Online payment method in self-ordering [`pos_online_payment_self_order` module] |
| `default_product_id` | integer |  | Fallback product used when importing sales orders [`pos_sale` module] |
| `uuid` | varchar |  | Unique identifier |
| `pricelist_id` | integer |  | Pricelist |
| `email` | varchar |  | Email address |
| `website` | varchar |  | Website address |
| `phone` | varchar |  | Phone |
| `route_id` | integer |  | Stock route [`pos_stock` module] |
| `picking_policy` | varchar |  | Shipping policy (direct: As soon as possible, one: All at once) [`pos_stock` module] |
| `crm_team_id` | integer |  | Sales team [`pos_sale` module] |
| `access_token` | varchar |  | Security token used for access through an external link |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `closing_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `default_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `tip_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `rounding_method` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | Equals account_cash_rounding.id |
| `default_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `default_preset_id` | [`pos_preset`](#pos_preset) | Equals pos_preset.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `down_payment_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `order_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `order_backend_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `order_line_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `device_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `group_pos_manager_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `group_pos_user_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `fallback_nomenclature_id` | [`barcode_nomenclature`](08-urun.md#barcode_nomenclature) | Equals barcode_nomenclature.id |
| `discount_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `sms_receipt_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `self_ordering_default_language_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `self_ordering_default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `self_order_online_payment_method_id` | [`pos_payment_method`](#pos_payment_method) | Equals pos_payment_method.id |
| `default_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## pos_category

POS product categories

> Odoo model `pos.category`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `hour_after` | double precision |  | Hour when sales start |
| `hour_until` | double precision |  | Hour when sales end |
| `complete_name` | varchar |  | Full name including parent records |
| `display_name` | varchar |  | Display name |
| `parent_id` | integer |  | Parent record |
| `course_id` | integer |  | Course [`pos_restaurant` module] |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`pos_category`](#pos_category) | Equals pos_category.id |
| `course_id` | [`pos_course`](#pos_course) | Equals pos_course.id |

## pos_bill

List of bills and coins

> Odoo model `pos.bill`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `value` | numeric |  | Value |

## pos_printer

Kitchen and receipt printers

> Odoo model `pos.printer`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `printer_type` | varchar |  | Printer type. Values: `epson_epos`, `imin` |
| `use_type` | varchar |  | Usage (preparation: Preparation, receipt: Receipt) |
| `printer_ip` | varchar |  | IP address |
| `paper_size` | varchar |  | Paper width |
| `is_split_per_product` | boolean |  | Print each product separately? |
| `use_lna` | boolean |  | Connect to the printer with the browser's local network permission? |
| `use_cashdrawer` | boolean |  | Is a cash drawer connected? |
| `timeout` | integer |  | Connection timeout (milliseconds) |

## pos_note

Predefined POS notes

> Odoo model `pos.note`, added by the `point_of_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

## pos_preset

Preset order types (dine-in, takeout, delivery)

> Odoo model `pos.preset`, added by the `point_of_sale` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `identification` | varchar |  | Customer details (none: Not required, address: Address, name: Name) |
| `is_return` | boolean |  | Is it a return type? |
| `service_fee` | boolean |  | Charge a service fee? |
| `service_fee_product_id` | integer |  | Service fee product |
| `service_fee_type` | varchar |  | Service fee (fixed: Fixed, percent: Percentage) |
| `service_fee_amount` | double precision |  | Service fee value |
| `use_timing` | boolean |  | Choose a time? |
| `slots_per_interval` | integer |  | Number of orders per interval |
| `interval_time` | integer |  | Interval (minutes) |
| `service_fee_based_on` | varchar |  | Basis of the service fee (pre_discount: Total before discount, post_discount: Total after discount) |
| `use_guest` | boolean |  | Ask for the number of guests? [`pos_restaurant` module] |
| `available_in_self` | boolean |  | Show it in self-ordering? [`pos_self_order` module] |
| `service_at` | varchar |  | Service location (counter: Pickup counter, table: Table, delivery: To the address) [`pos_self_order` module] |
| `delivery_from_address` | varchar |  | Departure address [`pos_self_order` module] |
| `delivery_from_street` | varchar |  | Departure street [`pos_self_order` module] |
| `delivery_from_city` | varchar |  | Departure city [`pos_self_order` module] |
| `delivery_from_zip` | varchar |  | Departure ZIP code [`pos_self_order` module] |
| `delivery_from_country_id` | integer |  | Departure country [`pos_self_order` module] |
| `delivery_from_state_id` | integer |  | Departure state [`pos_self_order` module] |
| `delivery_from_latitude` | numeric |  | Latitude of the departure point [`pos_self_order` module] |
| `delivery_from_longitude` | numeric |  | Longitude of the departure point [`pos_self_order` module] |
| `delivery_max_distance_km` | double precision |  | Maximum delivery distance [`pos_self_order` module] |
| `delivery_distance_unit` | varchar |  | Unit used to display the distance (km: Kilometers, mi: Miles) [`pos_self_order` module] |
| `delivery_product_id` | integer |  | Delivery fee product [`pos_self_order` module] |
| `delivery_product_price` | double precision |  | Delivery fee [`pos_self_order` module] |
| `free_delivery_min_amount` | double precision |  | Free delivery threshold [`pos_self_order` module] |
| `sms_receipt_template_id` | integer |  | Order SMS template [`pos_self_order_sms` module] |
| `pricelist_id` | integer |  | Pricelist |
| `fiscal_position_id` | integer |  | Tax and account mapping rule (fiscal position) |
| `resource_calendar_id` | integer |  | Working schedule |
| `mail_template_id` | integer |  | Email template [`pos_self_order` module] |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `service_fee_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `delivery_from_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `delivery_from_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
| `delivery_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `sms_receipt_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |

## pos_prep_order

Orders sent to the kitchen

> Odoo model `pos.prep.order`, added by the `point_of_sale` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_order_id` | integer |  | Point of sale order |
| `uuid` | varchar |  | Unique identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_order_id` | [`pos_order`](#pos_order) | Equals pos_order.id |

## pos_prep_line

Order lines sent to the kitchen

> Odoo model `pos.prep.line`, added by the `point_of_sale` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `prep_order_id` | integer |  | Preparation order |
| `quantity` | double precision |  | Quantity |
| `cancelled` | double precision |  | Cancelled quantity |
| `pos_order_line_id` | integer |  | Point of sale order line |
| `uuid` | varchar |  | Unique identifier |
| `combo_parent_id` | integer |  | Parent combo line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `prep_order_id` | [`pos_prep_order`](#pos_prep_order) | Equals pos_prep_order.id |
| `pos_order_line_id` | [`pos_order_line`](#pos_order_line) | Equals pos_order_line.id |
| `combo_parent_id` | [`pos_prep_line`](#pos_prep_line) | Equals pos_prep_line.id |

## pos_snooze

Products temporarily unavailable at the POS

> Odoo model `pos.snooze`, added by the `point_of_sale` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `type` | varchar |  | What is it for? (product: Product, self-ordering: Self-ordering) |
| `product_template_id` | integer |  | Product |
| `pos_config_id` | integer |  | Point of sale |
| `start_time` | timestamp |  | Start time |
| `end_time` | timestamp |  | End time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `pos_config_id` | [`pos_config`](#pos_config) | Equals pos_config.id |

## pos_pack_operation_lot

Lot and serial numbers of POS lines

> Odoo model `pos.pack.operation.lot`, added by the `pos_stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_order_line_id` | integer |  | Point of sale order line |
| `lot_name` | varchar |  | Lot or serial number (text) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_order_line_id` | [`pos_order_line`](#pos_order_line) | Equals pos_order_line.id |

## pos_course

Courses (such as soup or main course)

> Odoo model `pos.course`, added by the `pos_restaurant` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `sequence` | integer |  | Sequence |

## restaurant_floor

Restaurant floors

> Odoo model `restaurant.floor`, added by the `pos_restaurant` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `floor_plan_layout` | jsonb |  | Layout of the floor plan |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## restaurant_table

Restaurant tables

> Odoo model `restaurant.table`, added by the `pos_restaurant` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `floor_id` | integer |  | Room or floor |
| `table_number` | integer |  | Table number |
| `parent_id` | integer |  | Table it is merged with |
| `parent_side` | varchar |  | Side where it is merged (left: Left, right: Right, top: Top, bottom: Bottom) |
| `seats` | integer |  | Number of people |
| `identifier` | varchar |  | Security token in the table's QR code [`pos_self_order` module] |
| `floor_plan_layout` | jsonb |  | Layout of the floor plan |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `floor_id` | [`restaurant_floor`](#restaurant_floor) | Equals restaurant_floor.id |
| `parent_id` | [`restaurant_table`](#restaurant_table) | Equals restaurant_table.id |

## restaurant_order_course

Courses in an order

> Odoo model `restaurant.order.course`, added by the `pos_restaurant` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `order_id` | integer |  | POS order |
| `index` | integer |  | Sequence |
| `fired` | boolean |  | Was it sent to the kitchen? |
| `fired_date` | timestamp |  | Time it was sent to the kitchen |
| `course_id` | integer |  | Course |
| `uuid` | varchar |  | Unique identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`pos_order`](#pos_order) | Equals pos_order.id |
| `course_id` | [`pos_course`](#pos_course) | Equals pos_course.id |

## pos_self_order_custom_link

Custom links on the self-ordering screen

> Odoo model `pos_self_order.custom_link`, added by the `pos_self_order` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Button text [translatable] |
| `url` | varchar |  | Address |
| `style` | varchar |  | Button style. Values: `primary`, `secondary`, `success`, `warning`, `danger`, `info`, `light`, `dark` |
| `link_html` | text |  | Preview |
| `sequence` | integer |  | Sequence |
