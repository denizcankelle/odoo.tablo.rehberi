# Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../odoo/tablolar.md)

The codes come from the Odoo 20.0 Community source code. Additional modules can add new codes; to see the ones in your own database, use [the query at the bottom](#finding-the-meaning-of-a-code-in-the-database).

## Where to start?

| What you are looking for | Table |
|---|---|
| Customer, vendor, contact | [`res_partner`](../modules/01-kisi-sirket-kullanici.md#res_partner) |
| Customer invoice, vendor bill, credit note, journal entry | [`account_move`](../modules/02-muhasebe.md#account_move), lines in [`account_move_line`](../modules/02-muhasebe.md#account_move_line) |
| Customer/vendor balance, open items, due dates | [`account_move_line`](../modules/02-muhasebe.md#account_move_line) |
| Which payment settled which invoice? | [`account_partial_reconcile`](../modules/02-muhasebe.md#account_partial_reconcile) |
| Payments made and received | [`account_payment`](../modules/02-muhasebe.md#account_payment) |
| Bank and cash transactions | [`account_bank_statement_line`](../modules/02-muhasebe.md#account_bank_statement_line) |
| Chart of accounts, journals | [`account_account`](../modules/02-muhasebe.md#account_account), [`account_journal`](../modules/02-muhasebe.md#account_journal) |
| Taxes | [`account_tax`](../modules/02-muhasebe.md#account_tax) |
| Quotations and sales orders | [`sale_order`](../modules/05-satis.md#sale_order), [`sale_order_line`](../modules/05-satis.md#sale_order_line) |
| Purchase orders | [`purchase_order`](../modules/07-satinalma.md#purchase_order), [`purchase_order_line`](../modules/07-satinalma.md#purchase_order_line) |
| Opportunities | [`crm_lead`](../modules/06-crm.md#crm_lead) |
| Product record | [`product_template`](../modules/08-urun.md#product_template), variant [`product_product`](../modules/08-urun.md#product_product) |
| Pricelists, vendor prices | [`product_pricelist_item`](../modules/08-urun.md#product_pricelist_item), [`product_supplierinfo`](../modules/08-urun.md#product_supplierinfo) |
| Stock on hand | [`stock_quant`](../modules/09-stok.md#stock_quant) |
| Stock moves, lot tracing | [`stock_move`](../modules/09-stok.md#stock_move), [`stock_move_line`](../modules/09-stok.md#stock_move_line) |
| Delivery note (transfer) | [`stock_picking`](../modules/09-stok.md#stock_picking) |
| Warehouses and locations | [`stock_warehouse`](../modules/09-stok.md#stock_warehouse), [`stock_location`](../modules/09-stok.md#stock_location) |
| Lot and serial numbers | [`stock_lot`](../modules/09-stok.md#stock_lot) |
| Bills of materials | [`mrp_bom`](../modules/10-uretim.md#mrp_bom), [`mrp_bom_line`](../modules/10-uretim.md#mrp_bom_line) |
| Manufacturing orders, work orders | [`mrp_production`](../modules/10-uretim.md#mrp_production), [`mrp_workorder`](../modules/10-uretim.md#mrp_workorder) |
| Point of sale orders | [`pos_order`](../modules/17-satis-noktasi.md#pos_order), [`pos_order_line`](../modules/17-satis-noktasi.md#pos_order_line), [`pos_payment`](../modules/17-satis-noktasi.md#pos_payment) |
| Employees | [`hr_employee`](../modules/14-calisan.md#hr_employee), [`hr_version`](../modules/14-calisan.md#hr_version) |
| Time off | [`hr_leave`](../modules/15-izin-yoklama.md#hr_leave), [`hr_leave_allocation`](../modules/15-izin-yoklama.md#hr_leave_allocation) |
| Attendance | [`hr_attendance`](../modules/15-izin-yoklama.md#hr_attendance) |
| Expenses | [`hr_expense`](../modules/14-calisan.md#hr_expense) |
| Projects, tasks, timesheets | [`project_project`](../modules/13-proje.md#project_project), [`project_task`](../modules/13-proje.md#project_task), [`account_analytic_line`](../modules/03-analitik.md#account_analytic_line) |
| Maintenance, repairs, vehicles | [`maintenance_request`](../modules/11-onarim-bakim.md#maintenance_request), [`repair_order`](../modules/11-onarim-bakim.md#repair_order), [`fleet_vehicle`](../modules/12-filo.md#fleet_vehicle) |
| Exchange rates | [`res_currency_rate`](../modules/01-kisi-sirket-kullanici.md#res_currency_rate) |
| File attachments | [`ir_attachment`](../modules/24-sistem.md#ir_attachment) |
| Who changed what? | [`mail_tracking_value`](../modules/21-mesajlasma.md#mail_tracking_value), [`mail_message`](../modules/21-mesajlasma.md#mail_message) |
| Users and access rights | [`res_users`](../modules/01-kisi-sirket-kullanici.md#res_users), [`res_groups`](../modules/01-kisi-sirket-kullanici.md#res_groups), [`res_groups_users_rel`](../modules/25-iliski-tablolari.md#res_groups_users_rel) |
| Company | [`res_company`](../modules/01-kisi-sirket-kullanici.md#res_company) |
| Mass email results | [`mailing_mailing`](../modules/23-anket-bulten.md#mailing_mailing), [`mailing_trace`](../modules/23-anket-bulten.md#mailing_trace) |
| Events and attendees | [`event_event`](../modules/22-etkinlik.md#event_event), [`event_registration`](../modules/22-etkinlik.md#event_registration), schedule [`event_track`](../modules/22-etkinlik.md#event_track) |
| Survey answers | [`survey_user_input`](../modules/23-anket-bulten.md#survey_user_input), [`survey_user_input_line`](../modules/23-anket-bulten.md#survey_user_input_line) |
| Courses and attendee progress | [`slide_channel`](../modules/28-e-ogrenme.md#slide_channel), [`slide_channel_partner`](../modules/28-e-ogrenme.md#slide_channel_partner), [`slide_slide_partner`](../modules/28-e-ogrenme.md#slide_slide_partner) |
| Live chat sessions | [`discuss_channel`](../modules/21-mesajlasma.md#discuss_channel), [`im_livechat_channel_member_history`](../modules/29-canli-destek.md#im_livechat_channel_member_history) |
| Blog and forum | [`blog_post`](../modules/27-blog-forum.md#blog_post), [`forum_post`](../modules/27-blog-forum.md#forum_post) |
| Website visits | [`website_visitor`](../modules/18-web-magaza.md#website_visitor), [`website_track`](../modules/18-web-magaza.md#website_track) |
| Lunch orders | [`lunch_order`](../modules/31-yemek.md#lunch_order), [`lunch_cashmove`](../modules/31-yemek.md#lunch_cashmove) |
| Withholding tax deducted in payments | [`account_payment_withholding_line`](../modules/02-muhasebe.md#account_payment_withholding_line) |

## Basic concepts

### Model name and table name

In Odoo, developers work with models rather than tables. The table name is the model name with dots replaced by underscores: the `sale.order` model is the `sale_order` table. Columns need no such rule; the column name is the same as the field name.

A few tables do not follow this rule:

| Model | Table |
|---|---|
| `ir.actions.act_window` | [`ir_act_window`](../modules/24-sistem.md#ir_act_window) |
| `ir.actions.server` | [`ir_act_server`](../modules/24-sistem.md#ir_act_server) |
| `ir.actions.report` | [`ir_act_report_xml`](../modules/24-sistem.md#ir_act_report_xml) |
| `ir.actions.actions` | [`ir_actions`](../modules/24-sistem.md#ir_actions) |

### Not every field is a column

Some of the fields you see on Odoo screens are not in the database:

- **Computed fields** are not in the table unless they are stored. Examples: the quantity on hand of a product (`qty_available`), the total receivable of a customer (`credit`).
- **One2many fields** are read from a column in the other table. The lines of an order (`order_line`) are found through `sale_order_line.order_id`.
- **Many2many fields** are in a separate relation table. The taxes of an invoice line (`tax_ids`) are in [`account_move_line_account_tax_rel`](../modules/25-iliski-tablolari.md#account_move_line_account_tax_rel).
- **File and image fields** are written to [`ir_attachment`](../modules/24-sistem.md#ir_attachment).
- Fields such as a user's name and email come from the linked record: `res_users.partner_id` → `res_partner`.

### Multiple companies

All companies are in the same database and the same tables; `company_id` separates the rows. Odoo filters them on screen, SQL does not. Master records can have an empty `company_id`, which means the record is shared by all companies. Branches are companies too; `res_company.parent_id` points to the parent company.

### Company-dependent fields

Fields such as the unit cost, a customer's receivable account or payment terms can have a different value in each company. Since 18.0 they are stored as `jsonb` in a single column; the key is the company number:

```sql
SELECT default_code, (standard_price ->> '1')::numeric AS unit_cost
FROM product_product;
```

If there is no key for the company, the default in [`ir_default`](../modules/24-sistem.md#ir_default) applies; if that is missing too, the field is empty. In 17.0 and earlier these values were in the `ir_property` table.

### Translatable fields

Translatable fields such as product or account names are `jsonb` columns as well (since 16.0). The key is the language code: `{"en_US": "Table", "tr_TR": "Masa"}`. `en_US` is always present; other translations may be missing. To read another language with English as the fallback:

```sql
SELECT COALESCE(name ->> 'tr_TR', name ->> 'en_US') AS product
FROM product_template;
```

On the module pages, the end of the description says `[translatable]` or `[per company]` for such fields.

### Archived records

Odoo usually does not delete records but sets `active = false`. Screens hide them, SQL does not. Write `WHERE active` for current lists of master records. Do not write it in reports on past documents, or old sales of an archived product will disappear.

### Times are in UTC

`timestamp` columns are in UTC and carry no time zone information. To get local time, convert twice (Turkish time in this example):

```sql
SELECT name, date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS order_time
FROM sale_order;
```

Columns of type `date` (such as the invoice date or due date) are local days and are not converted.

### Product template and variant

`product_template` is the product record: name, category, sales price, unit. `product_product` is the variant that is stocked and sold, such as red in size M. Even a product without variants has one `product_product` row. `product_id` on order, stock and invoice lines is always a `product_product.id` value, never the number of the template.

### Stock balance

Stock on hand is in [`stock_quant`](../modules/09-stok.md#stock_quant); the product record has no balance column. Add up only the locations with `usage = 'internal'`.

```sql
SELECT q.product_id, SUM(q.quantity) AS on_hand
FROM stock_quant q
JOIN stock_location k ON k.id = q.location_id
WHERE k.usage = 'internal'
GROUP BY q.product_id;
```

### Report models and views

Not every model behind Odoo's analysis screens is a table:

- The models `sale.report`, `purchase.report` and `account.invoice.report` have no counterpart in the database; Odoo builds the query each time they are opened. `SELECT * FROM sale_report` gives an error.
- `report_stock_quantity` (stock by day), `report_pos_order` (POS sales), `hr_employee_public` and `hr_leave_report_calendar` are PostgreSQL views. They can be read but hold no data of their own; they are not counted as tables in this guide.
- Wizard tables (such as `account_payment_register`) are temporary and their rows are deleted shortly; they are not included either.

### Community and Enterprise

This guide covers the open source Community edition. The source code of the Enterprise modules is not public, so their tables are not here. The main topics missing from the Community source:

- **Accounting:** financial report screens, budgets, fixed assets and depreciation, consolidation, automatic bank connections
- **Sales:** subscriptions, rental
- **Manufacturing and inventory:** quality control, product lifecycle management (PLM), master production schedule, barcode app
- **Human resources:** payroll, shift planning, appraisals, employee referrals
- **Services:** helpdesk, field service, appointments
- **Documents and communication:** document management, electronic signatures, approvals, knowledge base, WhatsApp, phone (VoIP)
- **Marketing:** marketing automation, social media management
- **Other:** Odoo Studio

If you see a table in your database that is not in this guide, it may come from Enterprise, an additional module or an Odoo add-on. To find out which module created it:

```sql
SELECT m.model, d.module
FROM ir_model m
JOIN ir_model_data d ON d.model = 'ir.model' AND d.res_id = m.id
WHERE m.model = 'sale.order'
ORDER BY d.id;
```

The module in the first row is usually the one that created the table; the following ones add fields to it.

## Code lists

### `account_move.move_type`: document type

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| `out_invoice` | Customer invoice | `in_invoice` | Vendor bill |
| `out_refund` | Customer credit note | `in_refund` | Vendor credit note |
| `out_receipt` | Sales receipt | `in_receipt` | Purchase receipt |
| `entry` | Journal entry | | |

### `account_move.state`: document status

| Code | Meaning |
|---|---|
| `draft` | Draft |
| `posted` | Posted (final) |
| `cancel` | Cancelled |

### `account_move.payment_state`: payment status

| Code | Meaning |
|---|---|
| `not_paid` | Not paid |
| `in_payment` | Payment entered, not yet matched with a bank transaction |
| `paid` | Paid |
| `partial` | Partially paid |
| `reversed` | Settled by a credit note or reversal |
| `blocked` | Payment blocked |
| `invoicing_legacy` | Record left from an old version |

### `account_account.account_type`: account type

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| `asset_receivable` | Receivable (customers) | `equity` | Equity |
| `asset_cash` | Bank and cash | `equity_unaffected` | Current year earnings |
| `asset_current` | Current assets | `equity_retained` | Retained earnings |
| `asset_non_current` | Non-current assets | `income` | Income |
| `asset_prepayments` | Prepayments | `income_other` | Other income |
| `asset_fixed` | Fixed assets | `expense` | Expenses |
| `liability_payable` | Payable (vendors) | `expense_other` | Other expenses |
| `liability_credit_card` | Credit card | `expense_depreciation` | Depreciation |
| `liability_current` | Current liabilities | `expense_direct_cost` | Cost of revenue |
| `liability_non_current` | Non-current liabilities | `off_balance` | Off-balance sheet |

`equity_retained` and `expense_other` did not exist in 18.0.

### `account_move_line.display_type`: line type

| Code | Meaning |
|---|---|
| `product` | Product or service line |
| `tax` | Tax line |
| `payment_term` | Receivable/payable line; one for each installment |
| `cogs` | Cost of goods sold |
| `rounding` | Rounding |
| `discount` | Discount recorded in a separate account |
| `epd` | Early payment discount |
| `line_section`, `line_subsection`, `line_note` | Section, subsection and note; they have no amount |

### `sale_order.state`: sales order status

| Code | Meaning |
|---|---|
| `draft` | Quotation |
| `sent` | Quotation sent to the customer |
| `sale` | Confirmed order |
| `cancel` | Cancelled |

### `purchase_order.state`: purchase order status

| Code | Meaning |
|---|---|
| `draft` | Request for quotation (RFQ) |
| `sent` | RFQ sent to the vendor |
| `to approve` | Waiting for approval (the code contains a space, not an underscore) |
| `purchase` | Confirmed order |
| `cancel` | Cancelled |

18.0 also had `done` (locked).

### `stock_move.state`: stock move status

| Code | Meaning |
|---|---|
| `draft` | New |
| `waiting` | Waiting for the previous move to finish |
| `confirmed` | Waiting for stock |
| `partially_available` | Partly reserved |
| `assigned` | Fully reserved, ready |
| `done` | Done |
| `cancel` | Cancelled |

`stock_picking.state` uses the same codes, except `partially_available`.

### `stock_location.usage`: location type

| Code | Meaning |
|---|---|
| `internal` | Inside the warehouse; stock on hand is here |
| `view` | Heading, holds no stock |
| `customer` | Customer |
| `supplier` | Vendor |
| `inventory` | Inventory adjustment and loss |
| `production` | Production |
| `transit` | In transit (between warehouses or companies) |

The locations at both ends give the meaning of a move:

| Source → destination | Meaning |
|---|---|
| `supplier` → `internal` | Receipt of purchased goods |
| `internal` → `customer` | Delivery to a customer |
| `customer` → `internal` | Return from a customer |
| `internal` → `supplier` | Return to a vendor |
| `internal` → `internal` | Internal transfer |
| `internal` → `production` | Consumption in production |
| `production` → `internal` | Receipt from production |
| `inventory` ↔ `internal` | Count surplus or shortage |

### `mrp_production.state`: manufacturing order status

| Code | Meaning |
|---|---|
| `draft` | Draft |
| `confirmed` | Confirmed, not started |
| `progress` | In progress |
| `to_close` | Production finished, order not closed |
| `done` | Done |
| `cancel` | Cancelled |

### `hr_leave.state`: time off status

| Code | Meaning |
|---|---|
| `confirm` | To approve |
| `validate1` | First approval given, waiting for the second |
| `validate` | Approved |
| `refuse` | Refused |
| `cancel` | Cancelled |

### `pos_order.state`: POS order status

| Code | Meaning |
|---|---|
| `draft` | New |
| `paid` | Paid, session open |
| `done` | Session closed, posted to accounting |
| `cancel` | Cancelled |

### `mailing_trace.trace_status`: mass mailing result

| Code | Meaning |
|---|---|
| `outgoing` | Outgoing |
| `process` | Processing |
| `pending` | Sent, waiting for delivery information |
| `sent` | Delivered |
| `open` | Opened |
| `reply` | Replied |
| `bounce` | Bounced |
| `error` | Error |
| `cancel` | Not sent (blacklisted, invalid or duplicate address) |

Each status replaces the previous one: an opened email has the status `open`, not `sent`. To count delivered emails, add up `sent`, `open` and `reply`.

### `slide_channel_partner.member_status`: course attendance

| Code | Meaning |
|---|---|
| `invited` | Invited, has not joined |
| `joined` | Joined, has not started |
| `ongoing` | Ongoing |
| `completed` | Completed |

### `event_registration.state`: event attendance

| Code | Meaning |
|---|---|
| `draft` | Not confirmed |
| `open` | Registered |
| `done` | Attended |
| `cancel` | Cancelled |

## Finding the meaning of a code in the database

The codes of selection fields are in [`ir_model_fields_selection`](../modules/24-sistem.md#ir_model_fields_selection). Codes added by the modules you installed also appear here:

```sql
SELECT s.value AS code, s.name ->> 'en_US' AS meaning
FROM ir_model_fields_selection s
JOIN ir_model_fields f ON f.id = s.field_id
WHERE f.model = 'account.move' AND f.name = 'payment_state'
ORDER BY s.sequence;
```

To list the fields of a model and their types:

```sql
SELECT name, ttype, relation, store, relation_table
FROM ir_model_fields
WHERE model = 'sale.order'
ORDER BY name;
```
