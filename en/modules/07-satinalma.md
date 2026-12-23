# Purchasing

[← Home](../README.md) · [Türkçe](../../moduller/07-satinalma.md) · 5 tables

| Table | Description |
|---|---|
| [`purchase_order`](#purchase_order) | Requests for quotation and purchase orders |
| [`purchase_order_line`](#purchase_order_line) | Purchase order lines |
| [`purchase_order_group`](#purchase_order_group) | Group that links alternative purchase quotations |
| [`purchase_requisition`](#purchase_requisition) | Purchase agreements and blanket orders |
| [`purchase_requisition_line`](#purchase_requisition_line) | Purchase agreement lines |

## purchase_order

Requests for quotation and purchase orders

> Odoo model `purchase.order`, added by the `purchase` module.

> `draft` and `sent` are RFQs, `purchase` is a confirmed order. The `done` status has not existed since 19.0; check `locked` for locked orders.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Order number |
| `partner_id` | integer |  | Vendor |
| `date_order` | timestamp |  | Order deadline of the RFQ; the order should be placed by this date |
| `state` | varchar |  | Status (draft: RFQ, sent: Sent, to approve: To approve, purchase: Purchase order, cancel: Cancelled) |
| `user_id` | integer |  | Buyer |
| `partner_ref` | varchar |  | Vendor's order or quotation number |
| `origin` | varchar |  | Source document |
| `date_approve` | timestamp |  | Time the order was confirmed |
| `date_calendar_start` | timestamp |  | Time shown in the calendar |
| `dest_address_id` | integer |  | Dropship address |
| `invoice_count` | integer |  | Number of vendor bills |
| `invoice_status` | varchar |  | Billing status (no: Nothing to bill, to invoice: Waiting for bills, invoiced: Fully billed) |
| `amount_total_cc` | numeric |  | Total amount (company currency) |
| `currency_rate` | numeric |  | Order rate: value of 1 unit of the company currency in the foreign currency |
| `receipt_status` | varchar |  | Receipt status (pending: Not received, partial: Partially received, full: Fully received) |
| `effective_date` | timestamp |  | Time of the first receipt [`purchase_stock` module] |
| `acknowledged` | boolean |  | Did the vendor acknowledge it? |
| `purchase_group_id` | integer |  | Group of alternative orders [`purchase_alternative` module] |
| `picking_type_id` | integer |  | Receipt operation type (which warehouse) [`purchase_stock` module] |
| `priority` | varchar |  | Priority (0: Normal, 1: Urgent) |
| `document_tax_mode` | varchar |  | Line prices (tax_excluded: Tax excluded, tax_included: Tax included) |
| `currency_id` | integer |  | Currency |
| `locked` | boolean |  | Is it locked? A locked document cannot be changed |
| `note` | text |  | Note |
| `date_planned` | timestamp |  | Expected arrival time |
| `amount_untaxed` | numeric |  | Total excluding tax |
| `amount_tax` | numeric |  | Total tax |
| `amount_total` | numeric |  | Total including tax |
| `fiscal_position_id` | integer |  | Tax and account mapping rule (fiscal position) |
| `payment_term_id` | integer |  | Payment terms |
| `incoterm_id` | integer |  | Incoterm |
| `incoterm_location` | varchar |  | Location stated in the incoterm |
| `receipt_reminder_email` | boolean |  | Send a reminder email before the receipt? |
| `reminder_date_before_receipt` | integer |  | Number of days before the receipt to send the reminder |
| `project_id` | integer |  | Project [`project_purchase` module] |
| `requisition_id` | integer |  | Purchase agreement [`purchase_requisition` module] |
| `date_promised` | timestamp |  | Promised delivery time [`purchase_stock` module] |
| `access_token` | varchar |  | Security token used for access through an external link |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `dest_address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `purchase_group_id` | [`purchase_order_group`](#purchase_order_group) | Equals purchase_order_group.id |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | Equals account_payment_term.id |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | Equals account_incoterms.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `requisition_id` | [`purchase_requisition`](#purchase_requisition) | Equals purchase_requisition.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## purchase_order_line

Purchase order lines

> Odoo model `purchase.order.line`, added by the `purchase` module.

> Section and note lines have `display_type` set and a quantity of 0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | text |  | Line description |
| `order_id` | integer |  | Order |
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Vendor |
| `display_type` | varchar |  | Empty on product lines (line_section: Section, line_subsection: Subsection, line_note: Note) |
| `product_qty` | numeric |  | Ordered quantity; in the line's unit of measure |
| `product_uom_qty` | double precision |  | Ordered quantity; in the product's base unit |
| `qty_received` | numeric |  | Received quantity; in the line's unit of measure |
| `qty_received_manual` | numeric |  | Received quantity entered manually |
| `qty_received_method` | varchar |  | Source of the received quantity (manual: Manual, stock_moves: Stock move) |
| `qty_to_invoice_raw` | numeric |  | Unbilled quantity (raw) |
| `price_unit` | double precision |  | Unit price (order currency) |
| `price_unit_product_uom` | double precision |  | Unit price in the product's base unit |
| `price_total_cc` | numeric |  | Line amount (company currency) [`purchase_alternative` module] |
| `non_deductible_tax` | double precision |  | Non-deductible tax |
| `propagate_cancel` | boolean |  | Propagate cancellation to the related stock move? [`purchase_stock` module] |
| `sale_line_id` | integer |  | Source sales order line [`sale_purchase` module] |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `date_planned` | timestamp |  | Expected arrival time |
| `discount` | double precision |  | Discount percentage |
| `uom_id` | integer |  | Unit of measure |
| `price_subtotal` | numeric |  | Line amount excluding tax |
| `price_total` | numeric |  | Line amount including tax |
| `price_tax` | double precision |  | Tax amount of the line |
| `qty_invoiced` | numeric |  | Invoiced quantity |
| `qty_to_invoice` | numeric |  | Quantity to invoice |
| `is_downpayment` | boolean |  | Is it a down payment line? |
| `technical_price_unit` | double precision |  | Last price computed by the system; used to detect manual changes |
| `orderpoint_id` | integer |  | Reordering rule [`purchase_stock` module] |
| `product_description_variants` | varchar |  | Text of the custom product values chosen by the customer [`purchase_stock` module] |
| `forecasted_location_id` | integer |  | Final location the need was computed for [`purchase_stock` module] |
| `date_promised` | timestamp |  | Promised delivery time [`purchase_stock` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`purchase_order`](#purchase_order) | Equals purchase_order.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](09-stok.md#stock_warehouse_orderpoint) | Equals stock_warehouse_orderpoint.id |
| `forecasted_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## purchase_order_group

Group that links alternative purchase quotations

> Odoo model `purchase.order.group`, added by the `purchase_alternative` module.

> It has no columns other than the system fields; orders are linked through `purchase_order.purchase_group_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number |

## purchase_requisition

Purchase agreements and blanket orders

> Odoo model `purchase.requisition`, added by the `purchase_requisition` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Agreement number |
| `reference` | varchar |  | Reference |
| `state` | varchar |  | Status (draft: Draft, confirmed: Confirmed, done: Closed, cancel: Cancelled) |
| `user_id` | integer |  | Buyer |
| `requisition_type` | varchar |  | Type (blanket_order: Blanket order, purchase_template: Purchase template) |
| `vendor_id` | integer |  | Vendor |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `description` | text |  | Description |
| `currency_id` | integer |  | Currency |
| `warehouse_id` | integer |  | Warehouse [`purchase_requisition_stock` module] |
| `picking_type_id` | integer |  | Stock operation type [`purchase_requisition_stock` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## purchase_requisition_line

Purchase agreement lines

> Odoo model `purchase.requisition.line`, added by the `purchase_requisition` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | text |  | Name |
| `product_id` | integer |  | Product variant |
| `display_type` | varchar |  | Empty on product lines. Values: `line_section`, `line_subsection`, `line_note` |
| `product_qty` | numeric |  | Agreed quantity |
| `move_dest_id` | integer |  | Stock move that created the need [`purchase_requisition_stock` module] |
| `requisition_id` | integer |  | Agreement |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `uom_id` | integer |  | Unit of measure |
| `product_description_variants` | varchar |  | Text of the custom product values chosen by the customer |
| `price_unit` | double precision |  | Unit price |
| `price_subtotal` | numeric |  | Line amount excluding tax |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `move_dest_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `requisition_id` | [`purchase_requisition`](#purchase_requisition) | Equals purchase_requisition.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
