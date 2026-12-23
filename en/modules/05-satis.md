# Sales

[← Home](../README.md) · [Türkçe](../../moduller/05-satis.md) · 12 tables

| Table | Description |
|---|---|
| [`sale_order`](#sale_order) | Quotations and sales orders |
| [`sale_order_line`](#sale_order_line) | Sales order lines |
| [`sale_order_template`](#sale_order_template) | Quotation templates |
| [`sale_order_template_line`](#sale_order_template_line) | Quotation template lines |
| [`sale_order_coupon_points`](#sale_order_coupon_points) | Points an order earns on loyalty cards |
| [`customer_product_reference`](#customer_product_reference) | Customers' own product codes |
| [`return_reason`](#return_reason) | Return reasons |
| [`crm_team`](#crm_team) | Sales teams |
| [`crm_team_member`](#crm_team_member) | Sales team members |
| [`crm_tag`](#crm_tag) | Tags of opportunities and orders |
| [`quotation_document`](#quotation_document) | Header and footer pages added to the quotation PDF |
| [`sale_pdf_form_field`](#sale_pdf_form_field) | Fillable fields in quotation PDFs |

## sale_order

Quotations and sales orders

> Odoo model `sale.order`, added by the `sale` module.

> Quotations and orders share this table and are told apart by `state`: `draft` and `sent` are quotations, `sale` is a confirmed order. The `done` status has not existed since 17.0; check `locked` for locked orders.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Order number |
| `reference` | varchar |  | Online payment reference |
| `partner_id` | integer |  | Customer |
| `date_order` | timestamp |  | Time of the quotation or order; becomes the confirmation time on confirmation |
| `state` | varchar |  | Status (draft: Quotation, sent: Quotation sent, sale: Sales order, cancel: Cancelled) |
| `user_id` | integer |  | Salesperson |
| `locked` | boolean |  | Is it locked? A locked order cannot be changed |
| `invoicing_closed` | boolean |  | Was invoicing closed manually? |
| `client_order_ref` | varchar |  | Customer's order number |
| `commitment_date` | timestamp |  | Delivery time promised to the customer |
| `origin` | varchar |  | Source document |
| `signed_by` | varchar |  | Signed by |
| `signed_on` | timestamp |  | Signed on |
| `validity_date` | date |  | Expiration date of the quotation |
| `currency_rate` | numeric |  | Order rate: value of 1 unit of the company currency in the foreign currency |
| `partner_invoice_id` | integer |  | Invoice address |
| `partner_shipping_id` | integer |  | Delivery address |
| `pricelist_id` | integer |  | Pricelist |
| `amount_untaxed` | numeric |  | Total excluding tax (order currency) |
| `amount_total` | numeric |  | Total including tax (order currency) |
| `amount_unpaid` | numeric |  | Unpaid amount |
| `invoice_status` | varchar |  | Invoice status (to invoice: To invoice, invoiced: Fully invoiced, upselling: Upselling opportunity, no: Nothing to invoice) |
| `delivery_status` | varchar |  | Delivery status (pending: Not delivered, started: Started, partial: Partially delivered, full: Fully delivered, cancel: Cancelled) |
| `effective_date` | timestamp |  | Time of the first delivery [`sale_stock` module] |
| `incoterm` | integer |  | Incoterm |
| `analytic_account_id` | integer |  | Analytic account |
| `document_tax_mode` | varchar |  | Line prices (tax_excluded: Tax excluded, tax_included: Tax included) |
| `delivery_message` | varchar |  | Shipping cost message [`delivery` module] |
| `recompute_delivery_price` | boolean |  | Does the shipping cost need to be recomputed? [`delivery` module] |
| `website_id` | integer |  | Website the order came from; if set, it is an eCommerce order [`website_sale` module] |
| `assigned_website_id` | integer |  | Assigned website [`website_sale` module] |
| `cart_recovery_email_sent` | boolean |  | Was the abandoned cart email sent? [`website_sale` module] |
| `pending_email_template_id` | integer |  | Email template waiting to be sent |
| `margin` | numeric |  | Margin (order currency) [`sale_margin` module] |
| `invoice_overages` | boolean |  | Invoice over-deliveries too? |
| `report_grids` | boolean |  | Print the variant grid? [`sale_product_matrix` module] |
| `customizable_pdf_form_fields` | jsonb |  | Fields filled in on the quotation PDF [`sale_pdf_quote_builder` module] |
| `is_rating_email_sent` | boolean |  | Was the rating request email sent? [`website_sale` module] |
| `alerts` | jsonb |  | Alerts on the document [`website_sale` module] |
| `require_signature` | boolean |  | Require the customer's signature? |
| `prepayment_percent` | double precision |  | Prepayment rate (0.5 = 50 percent) |
| `journal_id` | integer |  | Journal |
| `note` | text |  | Note |
| `fiscal_position_id` | integer |  | Tax and account mapping rule (fiscal position) |
| `payment_term_id` | integer |  | Payment terms |
| `preferred_payment_method_line_id` | integer |  | Preferred payment method |
| `currency_id` | integer |  | Currency |
| `team_id` | integer |  | Sales team |
| `incoterm_location` | varchar |  | Location stated in the incoterm |
| `amount_tax` | numeric |  | Total tax |
| `carrier_id` | integer |  | Delivery method [`delivery` module] |
| `shipping_weight` | double precision |  | Shipping weight [`delivery` module] |
| `opportunity_id` | integer |  | Opportunity [`sale_crm` module] |
| `sale_order_template_id` | integer |  | Quotation template [`sale_management` module] |
| `picking_policy` | varchar |  | Shipping policy (direct: As soon as possible, one: All at once) [`sale_stock` module] |
| `warehouse_id` | integer |  | Warehouse [`sale_stock` module] |
| `margin_percent` | double precision |  | Margin rate (0.25 = 25 percent) [`sale_margin` module] |
| `project_id` | integer |  | Project [`sale_project` module] |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `utm_reference` | varchar |  | Record that is the marketing source (model,number) |
| `access_token` | varchar |  | Security token used for access through an external link |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `partner_invoice_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `partner_shipping_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `incoterm` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | Equals account_incoterms.id |
| `analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | Equals account_analytic_account.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `assigned_website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `pending_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | Equals account_payment_term.id |
| `preferred_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Equals account_payment_method_line.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `team_id` | [`crm_team`](#crm_team) | Equals crm_team.id |
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `opportunity_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `sale_order_template_id` | [`sale_order_template`](#sale_order_template) | Equals sale_order_template.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## sale_order_line

Sales order lines

> Odoo model `sale.order.line`, added by the `sale` module.

> Section and note lines have `display_type` set and no product; use the condition `display_type IS NULL` in amount reports.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | text |  | Line description |
| `order_id` | integer |  | Order |
| `product_id` | integer |  | Product variant |
| `state` | varchar |  | Order status (draft: Quotation, sent: Quotation sent, sale: Sales order, cancel: Cancelled) |
| `order_partner_id` | integer |  | Customer |
| `salesman_id` | integer |  | Salesperson |
| `display_type` | varchar |  | Empty on product lines (line_section: Section, line_subsection: Subsection, line_note: Note) |
| `product_uom_qty` | numeric |  | Ordered quantity; in the line's unit of measure |
| `price_unit` | double precision |  | Unit price (order currency) |
| `is_expense` | boolean |  | Is it a reinvoiced expense line? |
| `linked_line_id` | integer |  | Line it is linked to |
| `price_reduce_taxexcl` | numeric |  | Unit price after discount (tax excluded) |
| `price_reduce_taxinc` | numeric |  | Unit price after discount (tax included) |
| `customer_lead` | integer |  | Lead time (days) |
| `qty_delivered_method` | varchar |  | Source of the delivered quantity (manual: Manual, stock_move: Stock move, timesheet: Timesheet, milestones: Project milestone, analytic: Expense) |
| `qty_delivered` | numeric |  | Delivered quantity; in the line's unit of measure |
| `invoice_status` | varchar |  | Invoice status (to invoice: To invoice, invoiced: Fully invoiced, upselling: Upselling opportunity, no: Nothing to invoice) |
| `untaxed_amount_invoiced` | numeric |  | Invoiced amount (tax excluded) |
| `untaxed_amount_to_invoice` | numeric |  | Amount to invoice (tax excluded) |
| `is_delivery` | boolean |  | Is it a shipping cost line? [`delivery` module] |
| `is_service` | boolean |  | Is it a service line? [`sale_service` module] |
| `purchase_price` | double precision |  | Unit cost (order currency) [`sale_margin` module] |
| `reward_identifier_code` | varchar |  | Code that links lines coming from the same reward [`sale_loyalty` module] |
| `event_booth_category_id` | integer |  | Booth category [`event_booth_sale` module] |
| `warehouse_id` | integer |  | Source warehouse [`sale_stock` module] |
| `project_id` | integer |  | Project created from the line [`sale_project` module] |
| `task_id` | integer |  | Task created from the line [`sale_project` module] |
| `edi_customer_product_ref` | varchar |  | Customer's product code [`sale_edi_ubl` module] |
| `virtual_id` | varchar |  | Temporary identifier of an unsaved line |
| `linked_virtual_id` | varchar |  | Temporary identifier of the linked line |
| `has_displayed_warning_upsell` | boolean |  | Was the upsell warning shown? [`sale_timesheet` module] |
| `alerts` | jsonb |  | Alerts on the document [`website_sale` module] |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `currency_id` | integer |  | Currency |
| `is_downpayment` | boolean |  | Is it a down payment line? |
| `product_uom_id` | integer |  | Unit of measure |
| `combo_item_id` | integer |  | Selected combo item |
| `technical_price_unit` | double precision |  | Last price computed by the system; used to detect manual changes |
| `discount` | double precision |  | Discount percentage |
| `price_subtotal` | numeric |  | Line amount excluding tax |
| `price_tax` | double precision |  | Tax amount of the line |
| `price_total` | numeric |  | Line amount including tax |
| `qty_invoiced` | numeric |  | Invoiced quantity |
| `qty_to_invoice` | numeric |  | Quantity to invoice |
| `extra_tax_data` | jsonb |  | Extra data used in the tax computation |
| `collapse_prices` | boolean |  | Hide the section's prices on the document? |
| `collapse_composition` | boolean |  | Hide the section's content on the document? |
| `section_qty` | numeric |  | Section quantity |
| `section_uom_id` | integer |  | Unit of measure of the section |
| `reward_id` | integer |  | Applied reward [`sale_loyalty` module] |
| `coupon_id` | integer |  | Coupon or loyalty card [`sale_loyalty` module] |
| `points_cost` | double precision |  | Points spent [`sale_loyalty` module] |
| `is_optional` | boolean |  | Is it an optional line? [`sale_management` module] |
| `event_id` | integer |  | Event [`event_sale` module] |
| `event_slot_id` | integer |  | Time zone or time slot of the event [`event_sale` module] |
| `event_ticket_id` | integer |  | Event ticket [`event_sale` module] |
| `repair_service_line_id` | integer |  | Repair service line [`repair` module] |
| `margin` | double precision |  | Margin [`sale_margin` module] |
| `margin_percent` | double precision |  | Margin rate (0.25 = 25 percent) [`sale_margin` module] |
| `expense_id` | integer |  | Expense record [`sale_expense_margin` module] |
| `remaining_hours` | double precision |  | Remaining time (hours) [`sale_timesheet` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](#sale_order) | Equals sale_order.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `order_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `salesman_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `linked_line_id` | [`sale_order_line`](#sale_order_line) | Equals sale_order_line.id |
| `event_booth_category_id` | [`event_booth_category`](22-etkinlik.md#event_booth_category) | Equals event_booth_category.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `combo_item_id` | [`product_combo_item`](08-urun.md#product_combo_item) | Equals product_combo_item.id |
| `section_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | Equals loyalty_reward.id |
| `coupon_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | Equals loyalty_card.id |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `event_slot_id` | [`event_slot`](22-etkinlik.md#event_slot) | Equals event_slot.id |
| `event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | Equals event_event_ticket.id |
| `repair_service_line_id` | [`repair_service_line`](11-onarim-bakim.md#repair_service_line) | Equals repair_service_line.id |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | Equals hr_expense.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## sale_order_template

Quotation templates

> Odoo model `sale.order.template`, added by the `sale_management` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `template_type` | varchar |  | Type (quotation: Quotation, section: Section) |
| `number_of_days` | integer |  | Quotation validity (days) |
| `share_template` | boolean |  | Is the template shared? |
| `currency_id` | integer |  | Currency |
| `note` | jsonb |  | Note [translatable] |
| `mail_template_id` | integer |  | Email template |
| `require_signature` | boolean |  | Require the customer's signature? |
| `prepayment_percent` | double precision |  | Prepayment rate (0.5 = 50 percent) |
| `journal_id` | jsonb |  | Journal [per company] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | The per-company value inside the jsonb equals account_journal.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## sale_order_template_line

Quotation template lines

> Odoo model `sale.order.template.line`, added by the `sale_management` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Line description [translatable] |
| `product_id` | integer |  | Product variant |
| `display_type` | varchar |  | Empty on product lines (line_section: Section, line_subsection: Subsection, line_note: Note) |
| `product_uom_qty` | numeric |  | Quantity |
| `sale_order_template_id` | integer |  | Quotation template |
| `product_uom_id` | integer |  | Unit of measure |
| `is_optional` | boolean |  | Is it an optional line? |
| `collapse_composition` | boolean |  | Hide the section's content on the document? |
| `collapse_prices` | boolean |  | Hide the section's prices on the document? |
| `section_qty` | numeric |  | Section quantity |
| `section_uom_id` | integer |  | Unit of measure of the section |
| `discount` | numeric |  | Discount percentage |
| `price_unit` | numeric |  | Unit price |
| `purchase_price` | double precision |  | Unit cost [`sale_margin` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `sale_order_template_id` | [`sale_order_template`](#sale_order_template) | Equals sale_order_template.id |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `section_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## sale_order_coupon_points

Points an order earns on loyalty cards

> Odoo model `sale.order.coupon.points`, added by the `sale_loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_id` | integer |  | Order |
| `coupon_id` | integer |  | Coupon or loyalty card |
| `points` | double precision |  | Points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](#sale_order) | Equals sale_order.id |
| `coupon_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | Equals loyalty_card.id |

## customer_product_reference

Customers' own product codes

> Odoo model `customer.product.reference`, added by the `sale_edi_ubl` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Customer |
| `customer_product_reference` | varchar |  | Customer's product code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## return_reason

Return reasons

> Odoo model `return.reason`, added by the `sale_stock` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## crm_team

Sales teams

> Odoo model `crm.team`, added by the `sales_team` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `user_id` | integer |  | Team leader |
| `use_leads` | boolean |  | Use leads? [`crm` module] |
| `use_opportunities` | boolean |  | Use opportunities? [`crm` module] |
| `assignment_optout` | boolean |  | Stop automatic assignment? [`crm` module] |
| `lead_properties_definition` | jsonb |  | Definition of the properties on opportunities [`crm` module] |
| `alias_id` | integer |  | Linked email alias [`crm` module] |
| `assignment_domain` | varchar |  | Record filter used in automatic assignment [`crm` module] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## crm_team_member

Sales team members

> Odoo model `crm.team.member`, added by the `sales_team` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Member user |
| `assignment_domain_preferred` | varchar |  | Preferred assignment filter [`crm` module] |
| `assignment_max` | integer |  | Lead capacity over 30 days [`crm` module] |
| `crm_team_id` | integer |  | Sales team |
| `assignment_domain` | varchar |  | Record filter used in automatic assignment [`crm` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `crm_team_id` | [`crm_team`](#crm_team) | Equals crm_team.id |

## crm_tag

Tags of opportunities and orders

> Odoo model `crm.tag`, added by the `sales_team` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `color` | integer |  | Number of the color used on screen |

## quotation_document

Header and footer pages added to the quotation PDF

> Odoo model `quotation.document`, added by the `sale_pdf_quote_builder` module.

> Odoo also shows `ir.attachment` fields on this model, but they are stored in `ir_attachment`, linked through `ir_attachment_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_attachment_id` | integer |  | File |
| `document_type` | varchar |  | Position (header: Header, footer: Footer) |
| `add_by_default` | boolean |  | Add by default? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## sale_pdf_form_field

Fillable fields in quotation PDFs

> Odoo model `sale.pdf.form.field`, added by the `sale_pdf_quote_builder` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Field name in the PDF |
| `document_type` | varchar |  | Document type (quotation_document: Header or footer, product_document: Product document) |
| `path` | varchar |  | Odoo field the value is taken from |
