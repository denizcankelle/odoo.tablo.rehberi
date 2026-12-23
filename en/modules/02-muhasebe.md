# Accounting and Invoicing

[← Home](../README.md) · [Türkçe](../../moduller/02-muhasebe.md) · 36 tables

| Table | Description |
|---|---|
| [`account_move`](#account_move) | Accounting documents: journal entries, invoices, credit notes, receipts |
| [`account_move_line`](#account_move_line) | Journal items (lines of entries and invoices) |
| [`account_account`](#account_account) | Chart of accounts |
| [`account_account_tag`](#account_account_tag) | Account and tax tags |
| [`account_journal`](#account_journal) | Journals (sales, purchase, bank, cash) |
| [`account_journal_group`](#account_journal_group) | Journal groups |
| [`account_payment`](#account_payment) | Payments and collections |
| [`account_payment_method`](#account_payment_method) | Payment method types |
| [`account_payment_method_line`](#account_payment_method_line) | Payment methods defined on journals |
| [`account_payment_term`](#account_payment_term) | Payment terms |
| [`account_payment_term_line`](#account_payment_term_line) | Installments of the payment terms |
| [`account_partial_reconcile`](#account_partial_reconcile) | Reconciliations: matching of a debit item with a credit item |
| [`account_full_reconcile`](#account_full_reconcile) | Full reconciliation groups |
| [`account_bank_statement`](#account_bank_statement) | Bank and cash statements |
| [`account_bank_statement_line`](#account_bank_statement_line) | Bank and cash transactions |
| [`account_reconcile_model`](#account_reconcile_model) | Bank reconciliation rules |
| [`account_reconcile_model_line`](#account_reconcile_model_line) | Counterpart lines of the reconciliation rule |
| [`account_tax`](#account_tax) | Taxes |
| [`account_tax_group`](#account_tax_group) | Tax groups (total lines on documents) |
| [`account_tax_repartition_line`](#account_tax_repartition_line) | Tax distribution lines: which account the tax goes to and at what rate |
| [`account_fiscal_position`](#account_fiscal_position) | Fiscal positions: tax and account mapping rules |
| [`account_fiscal_position_account`](#account_fiscal_position_account) | Account mappings of the fiscal position |
| [`account_cash_rounding`](#account_cash_rounding) | Cash rounding methods |
| [`account_incoterms`](#account_incoterms) | Delivery terms (Incoterms) |
| [`account_lock_exception`](#account_lock_exception) | Lock date exceptions |
| [`account_report`](#account_report) | Financial report definitions |
| [`account_report_line`](#account_report_line) | Financial report lines |
| [`account_report_expression`](#account_report_expression) | Computation expressions of financial report lines |
| [`account_report_column`](#account_report_column) | Financial report columns |
| [`account_report_external_value`](#account_report_external_value) | Values entered manually or carried over in financial reports |
| [`account_edi_format`](#account_edi_format) | Electronic document formats |
| [`account_edi_document`](#account_edi_document) | Electronic sending records of documents |
| [`account_edi_proxy_client_user`](#account_edi_proxy_client_user) | Users of the electronic document proxy server |
| [`account_peppol_clarification`](#account_peppol_clarification) | Clarification codes used in Peppol responses |
| [`account_peppol_response`](#account_peppol_response) | Peppol document responses |
| [`account_payment_withholding_line`](#account_payment_withholding_line) | Withholding tax lines deducted in payments |

## account_move

Accounting documents: journal entries, invoices, credit notes, receipts

> Odoo model `account.move`, added by the `account` module.

> Customer invoices and vendor bills are not in separate tables; they are all here and told apart by `move_type`. Reports usually need the condition `state = 'posted'`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Document number; can be empty on drafts |
| `partner_id` | integer |  | Customer or vendor |
| `date` | date |  | Accounting date |
| `state` | varchar |  | Status (draft: Draft, posted: Posted, cancel: Cancelled) |
| `move_type` | varchar |  | Document type (entry: Journal entry, out_invoice: Customer invoice, out_refund: Customer credit note, in_invoice: Vendor bill, in_refund: Vendor credit note, out_receipt: Sales receipt, in_receipt: Purchase receipt) |
| `ref` | varchar |  | Reference; on vendor bills, the vendor's invoice number |
| `journal_id` | integer |  | Journal |
| `origin_payment_id` | integer |  | Payment that created this entry |
| `statement_line_id` | integer |  | Bank transaction that created this entry |
| `sequence_prefix` | varchar |  | Prefix of the number (e.g. INV/2026/) |
| `tax_cash_basis_rec_id` | integer |  | Reconciliation that triggered the cash basis tax entry |
| `tax_cash_basis_origin_move_id` | integer |  | Source document of the cash basis tax |
| `always_tax_exigible` | boolean |  | Is the tax due immediately? |
| `auto_post` | varchar |  | Automatic posting (no: No, at_date: At date, monthly: Monthly, quarterly: Quarterly, yearly: Yearly) |
| `auto_post_until` | date |  | Date the automatic recurrence ends |
| `auto_post_origin_id` | integer |  | First document of the recurrence |
| `review_state` | varchar |  | Review status |
| `posted_before` | boolean |  | Was it posted before? |
| `made_sequence_gap` | boolean |  | Did it leave a gap in the numbering? |
| `secure_sequence_number` | integer |  | Position in the inalterable record chain |
| `inalterable_hash` | varchar |  | Inalterability hash |
| `invoice_date` | date |  | Invoice date |
| `invoice_date_due` | date |  | Due date; for installments, the latest one |
| `delivery_date` | date |  | Delivery date |
| `invoice_payment_term_id` | integer |  | Payment terms |
| `commercial_partner_id` | integer |  | Parent company that owns the balance; use this in balance reports |
| `partner_shipping_id` | integer |  | Delivery address |
| `partner_bank_id` | integer |  | Bank account to be paid |
| `fiscal_position_id` | integer |  | Tax and account mapping rule (fiscal position) |
| `payment_reference` | varchar |  | Payment reference |
| `currency_id` | integer |  | Document currency |
| `invoice_currency_rate` | numeric |  | Document rate: value of 1 unit of the company currency in the foreign currency |
| `amount_untaxed` | numeric |  | Untaxed amount (document currency, unsigned) |
| `amount_tax` | numeric |  | Tax amount (document currency, unsigned) |
| `amount_total` | numeric |  | Total including tax (document currency, unsigned) |
| `amount_residual` | numeric |  | Amount due (document currency, unsigned) |
| `amount_untaxed_signed` | numeric |  | Untaxed amount (company currency, signed) |
| `amount_untaxed_in_currency_signed` | numeric |  | Untaxed amount (document currency, signed) |
| `amount_tax_signed` | numeric |  | Tax amount (company currency, signed) |
| `amount_total_signed` | numeric |  | Total including tax (company currency, signed); customer invoices positive, customer credit notes negative |
| `amount_total_in_currency_signed` | numeric |  | Total including tax (document currency, signed) |
| `amount_residual_signed` | numeric |  | Amount due (company currency, signed) |
| `payment_state` | varchar |  | Payment status (not_paid: Not paid, in_payment: In payment, paid: Paid, partial: Partially paid, reversed: Reversed, blocked: Blocked, invoicing_legacy: Record from an old version) |
| `reversed_entry_id` | integer |  | Document that it reverses; on a credit note, the original invoice |
| `invoice_source_email` | varchar |  | Email address the bill came from |
| `invoice_partner_display_name` | varchar |  | Contact name shown in the list |
| `is_manually_modified` | boolean |  | Was it changed manually? |
| `quick_edit_total_amount` | numeric |  | Total typed in quick encoding |
| `narration` | text |  | Terms and notes |
| `is_move_sent` | boolean |  | Was it sent to the customer? |
| `invoice_user_id` | integer |  | Salesperson |
| `invoice_origin` | varchar |  | Source document numbers (text) |
| `invoice_incoterm_id` | integer |  | Incoterm |
| `invoice_cash_rounding_id` | integer |  | Cash rounding method |
| `sending_data` | jsonb |  | Batch sending information |
| `debit_origin_id` | integer |  | Invoice that the debit note belongs to [`account_debit_note` module] |
| `edi_state` | varchar |  | Electronic document status (to_send: To send, sent: Sent, to_cancel: To cancel, cancelled: Cancelled) [`account_edi` module] |
| `inventory_closing` | boolean |  | Is it an inventory valuation closing entry? |
| `closing_datetime` | timestamp |  | Inventory closing time [`stock_account` module] |
| `reversed_pos_order_id` | integer |  | Reversed point of sale order [`point_of_sale` module] |
| `repair_order_id` | integer |  | Repair order [`repair` module] |
| `pos_session_sales_id` | integer |  | POS session whose sales are summed up in this document [`point_of_sale` module] |
| `pos_session_refunds_id` | integer |  | POS session whose refunds are summed up in this document [`point_of_sale` module] |
| `pos_session_correction_id` | integer |  | POS session whose correction is in this document [`point_of_sale` module] |
| `taxable_supply_date` | date |  | Date of the taxable event |
| `import_source_attachment_id` | integer |  | Imported source file |
| `document_tax_mode` | varchar |  | Line prices (tax_excluded: Tax excluded, tax_included: Tax included) |
| `has_grouped_lines` | boolean |  | Were lines grouped in the electronic invoice? [`account_edi_ubl_cii` module] |
| `withholding_total_amount_currency` | numeric |  | Computed withholding tax (document currency) [`l10n_account_withholding_tax` module] |
| `withholding_deducted_amount_currency` | numeric |  | Withholding tax deducted in payments (document currency) [`l10n_account_withholding_tax` module] |
| `sequence_number` | integer |  | Numeric part of the number |
| `qr_code_method` | varchar |  | QR code method |
| `preferred_payment_method_line_id` | integer |  | Preferred payment method |
| `incoterm_location` | varchar |  | Location stated in the incoterm |
| `team_id` | integer |  | Sales team [`sale` module] |
| `campaign_id` | integer |  | Marketing campaign (UTM) [`sale` module] |
| `source_id` | integer |  | Marketing source (UTM) [`sale` module] |
| `medium_id` | integer |  | Marketing medium (UTM) [`sale` module] |
| `utm_reference` | varchar |  | Record that is the marketing source (model,number) [`sale` module] |
| `message_main_attachment_id` | integer |  | Main attachment |
| `access_token` | varchar |  | Security token used for access through an external link |
| `company_id` | integer |  | Company |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |
| `origin_payment_id` | [`account_payment`](#account_payment) | Equals account_payment.id |
| `statement_line_id` | [`account_bank_statement_line`](#account_bank_statement_line) | Equals account_bank_statement_line.id |
| `tax_cash_basis_rec_id` | [`account_partial_reconcile`](#account_partial_reconcile) | Equals account_partial_reconcile.id |
| `tax_cash_basis_origin_move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `auto_post_origin_id` | [`account_move`](#account_move) | Equals account_move.id |
| `invoice_payment_term_id` | [`account_payment_term`](#account_payment_term) | Equals account_payment_term.id |
| `commercial_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `partner_shipping_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |
| `fiscal_position_id` | [`account_fiscal_position`](#account_fiscal_position) | Equals account_fiscal_position.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `reversed_entry_id` | [`account_move`](#account_move) | Equals account_move.id |
| `invoice_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `invoice_incoterm_id` | [`account_incoterms`](#account_incoterms) | Equals account_incoterms.id |
| `invoice_cash_rounding_id` | [`account_cash_rounding`](#account_cash_rounding) | Equals account_cash_rounding.id |
| `debit_origin_id` | [`account_move`](#account_move) | Equals account_move.id |
| `reversed_pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |
| `repair_order_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | Equals repair_order.id |
| `pos_session_sales_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `pos_session_refunds_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `pos_session_correction_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `import_source_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `preferred_payment_method_line_id` | [`account_payment_method_line`](#account_payment_method_line) | Equals account_payment_method_line.id |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## account_move_line

Journal items (lines of entries and invoices)

> Odoo model `account.move.line`, added by the `account` module.

> The product, tax and receivable/payable lines of an invoice are all here. Section and note lines have no account or amount. Use `display_type = 'product'` for invoice product lines and `parent_state = 'posted'` for balances and the trial balance.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | text |  | Line description |
| `move_id` | integer |  | Document it belongs to |
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Contact |
| `date` | date |  | Accounting date |
| `move_name` | varchar |  | Document number (copy) |
| `parent_state` | varchar |  | Document status (draft: Draft, posted: Posted, cancel: Cancelled) |
| `ref` | varchar |  | Document reference |
| `account_id` | integer |  | Account |
| `company_currency_id` | integer |  | Company currency; debit, credit and balance are in this currency |
| `currency_id` | integer |  | Currency of the line |
| `debit` | numeric |  | Debit (company currency) |
| `credit` | numeric |  | Credit (company currency) |
| `balance` | numeric |  | Debit minus credit (company currency) |
| `amount_currency` | numeric |  | Amount in the line's own currency; debit positive, credit negative |
| `is_storno` | boolean |  | Is it a reversal with a negative amount? |
| `reconcile_model_id` | integer |  | Reconciliation rule that created the line |
| `payment_id` | integer |  | Source payment |
| `statement_line_id` | integer |  | Source bank transaction |
| `statement_id` | integer |  | Bank statement |
| `group_tax_id` | integer |  | Group tax the tax belongs to |
| `tax_line_id` | integer |  | If this is a tax line, the tax |
| `tax_group_id` | integer |  | Tax group |
| `tax_base_amount` | numeric |  | Base amount of the tax line |
| `tax_repartition_line_id` | integer |  | Distribution rule that produced the tax line |
| `amount_residual` | numeric |  | Unreconciled amount (company currency) |
| `amount_residual_currency` | numeric |  | Unreconciled amount (line currency) |
| `reconciled` | boolean |  | Fully reconciled? |
| `full_reconcile_id` | integer |  | Full reconciliation record |
| `matching_number` | varchar |  | Matching number; if it starts with P, it is a partial reconciliation |
| `cogs_origin_id` | integer |  | Invoice line that the cost line belongs to |
| `date_maturity` | date |  | Due date |
| `discount_date` | date |  | Last day of the early payment discount |
| `discount_amount_currency` | numeric |  | Amount with early payment discount (line currency) |
| `discount_balance` | numeric |  | Amount with early payment discount (company currency) |
| `deductible_percentage` | double precision |  | Deductible percentage of the expense |
| `display_type` | varchar |  | Line type (product: Product, tax: Tax, payment_term: Receivable/payable (due date) line, cogs: Cost of goods sold, discount: Discount, rounding: Rounding, epd: Early payment discount, line_section: Section, line_subsection: Subsection, line_note: Note, non_deductible_product: Non-deductible expense, non_deductible_product_total: Non-deductible expense total, non_deductible_tax: Non-deductible tax) |
| `product_uom_id` | integer |  | Unit of measure of the line |
| `quantity` | numeric |  | Quantity; in the line's unit and unsigned |
| `no_followup` | boolean |  | Exclude from payment follow-ups? |
| `is_imported` | boolean |  | Does it come from an imported document? |
| `stock_move_id` | integer |  | Related stock move [`stock_account` module] |
| `is_landed_costs_line` | boolean |  | Is it a landed cost line? [`stock_landed_costs` module] |
| `expense_id` | integer |  | Expense record [`hr_expense` module] |
| `vehicle_id` | integer |  | Vehicle [`account_fleet` module] |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `journal_id` | integer |  | Journal |
| `invoice_date` | date |  | Invoice date |
| `extra_tax_data` | jsonb |  | Extra data used in the tax computation |
| `collapse_composition` | boolean |  | Hide the section's content on the document? |
| `collapse_prices` | boolean |  | Hide the section's prices on the document? |
| `price_unit` | double precision |  | Unit price |
| `price_subtotal` | numeric |  | Line amount excluding tax |
| `price_total` | numeric |  | Line amount including tax |
| `discount` | double precision |  | Discount percentage |
| `pos_order_line_id` | integer |  | Point of sale order line [`point_of_sale` module] |
| `is_downpayment` | boolean |  | Is it a down payment line? [`purchase` module] |
| `purchase_line_id` | integer |  | Purchase order line [`purchase` module] |
| `repair_service_line_id` | integer |  | Repair service line [`repair` module] |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `company_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `reconcile_model_id` | [`account_reconcile_model`](#account_reconcile_model) | Equals account_reconcile_model.id |
| `payment_id` | [`account_payment`](#account_payment) | Equals account_payment.id |
| `statement_line_id` | [`account_bank_statement_line`](#account_bank_statement_line) | Equals account_bank_statement_line.id |
| `statement_id` | [`account_bank_statement`](#account_bank_statement) | Equals account_bank_statement.id |
| `group_tax_id` | [`account_tax`](#account_tax) | Equals account_tax.id |
| `tax_line_id` | [`account_tax`](#account_tax) | Equals account_tax.id |
| `tax_group_id` | [`account_tax_group`](#account_tax_group) | Equals account_tax_group.id |
| `tax_repartition_line_id` | [`account_tax_repartition_line`](#account_tax_repartition_line) | Equals account_tax_repartition_line.id |
| `full_reconcile_id` | [`account_full_reconcile`](#account_full_reconcile) | Equals account_full_reconcile.id |
| `cogs_origin_id` | [`account_move_line`](#account_move_line) | Equals account_move_line.id |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | Equals hr_expense.id |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | Equals fleet_vehicle.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | Equals pos_order_line.id |
| `purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |
| `repair_service_line_id` | [`repair_service_line`](11-onarim-bakim.md#repair_service_line) | Equals repair_service_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_account

Chart of accounts

> Odoo model `account.account`, added by the `account` module.

> The account code is not in a plain `code` column; it is stored in `code_store` by company number: `code_store->>'1'`. An account can be used in several companies (`account_account_res_company_rel`).

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Account name [translatable] |
| `code_store` | jsonb |  | Account code; the key is the root company's number, the value is the code [per company] |
| `parent_id` | integer |  | Parent account |
| `account_type` | varchar |  | Account type (asset_receivable: Receivable, asset_cash: Bank and cash, asset_current: Current assets, asset_non_current: Non-current assets, asset_prepayments: Prepayments, asset_fixed: Fixed assets, liability_payable: Payable, liability_credit_card: Credit card, liability_current: Current liabilities, liability_non_current: Non-current liabilities, equity: Equity, equity_unaffected: Current year earnings, equity_retained: Retained earnings, income: Income, income_other: Other income, expense: Expenses, expense_other: Other expenses, expense_depreciation: Depreciation, expense_direct_cost: Cost of revenue, off_balance: Off-balance sheet) |
| `currency_id` | integer |  | Currency tied to the account; empty means all |
| `reconcile` | boolean |  | Allow reconciliation? |
| `non_trade` | boolean |  | Is it a non-trade receivable or payable? |
| `account_stock_variation_id` | integer |  | Stock variation account |
| `account_stock_expense_id` | integer |  | Stock expense account |
| `is_vehicle_account` | boolean |  | Is choosing a vehicle mandatory? [`account_fleet` module] |
| `description` | jsonb |  | Description [translatable] |
| `note` | text |  | Note |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`account_account`](#account_account) | Equals account_account.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `account_stock_variation_id` | [`account_account`](#account_account) | Equals account_account.id |
| `account_stock_expense_id` | [`account_account`](#account_account) | Equals account_account.id |

## account_account_tag

Account and tax tags

> Odoo model `account.account.tag`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `applicability` | varchar |  | What does it apply to? (accounts: Accounts, taxes: Taxes, products: Products) |
| `country_id` | integer |  | Country |
| `color` | integer |  | Number of the color used on screen |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## account_journal

Journals (sales, purchase, bank, cash)

> Odoo model `account.journal`, added by the `account` module.

> Each bank account and cash register is a separate journal.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Short code |
| `type` | varchar |  | Type (sale: Sales, purchase: Purchase, cash: Cash, bank: Bank, credit: Credit card, general: Miscellaneous) |
| `default_account_id` | integer |  | Default account; for bank and cash, the account that holds the balance |
| `suspense_account_id` | integer |  | Suspense account for unmatched bank transactions |
| `non_deductible_account_id` | integer |  | Account for non-deductible expenses |
| `restrict_mode_hash_table` | boolean |  | Make posted documents unchangeable? |
| `invoice_reference_type` | varchar |  | Type of payment reference (partner: Based on customer, invoice: Based on invoice) |
| `invoice_reference_model` | varchar |  | Format of the payment reference. Values: `odoo`, `euro`, `number` |
| `currency_id` | integer |  | Journal currency; the company's if empty |
| `refund_sequence` | boolean |  | Use a separate sequence for credit notes? |
| `payment_sequence` | boolean |  | Use a separate sequence for payments? |
| `debit_sequence` | boolean |  | Use a separate sequence for debit notes? [`account_debit_note` module] |
| `sequence_override_regex` | text |  | Regular expression that overrides the number pattern |
| `bank_account_id` | integer |  | Bank account of the journal |
| `bank_statements_source` | varchar |  | Source of the bank transactions |
| `journal_group_id` | integer |  | Journal group |
| `is_self_billing` | boolean |  | For self-billed invoices issued by the buyer? |
| `show_on_dashboard` | boolean |  | Show on the accounting dashboard? |
| `incoming_einvoice_notification_email` | varchar |  | Address for incoming e-invoice notifications |
| `check_sequence_id` | integer |  | Check number sequence [`account_check_printing` module] |
| `check_manual_sequencing` | boolean |  | Are check numbers entered manually? [`account_check_printing` module] |
| `disable_dashboard_graph` | boolean |  | Is the dashboard graph turned off? |
| `bank_check_printing_layout` | varchar |  | Check layout [`account_check_printing` module] |
| `alias_id` | integer |  | Linked email alias |
| `invoice_template_pdf_report_id` | integer |  | Invoice report to use |
| `profit_account_id` | integer |  | Profit account |
| `loss_account_id` | integer |  | Loss account |
| `l10n_tr_default_sales_return_account_id` | integer |  | Sales return account for Turkey [`l10n_tr` module] |
| `access_token` | varchar |  | Security token used for access through an external link |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `default_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `suspense_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `non_deductible_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `bank_account_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |
| `journal_group_id` | [`account_journal_group`](#account_journal_group) | Equals account_journal_group.id |
| `check_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `invoice_template_pdf_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `profit_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `loss_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `l10n_tr_default_sales_return_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_journal_group

Journal groups

> Odoo model `account.journal.group`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## account_payment

Payments and collections

> Odoo model `account.payment`, added by the `account` module.

> The journal entry is linked through `move_id`; depending on the account settings there may be no entry. `account_partial_reconcile` shows which invoice it settled.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Payment number |
| `move_id` | integer |  | Journal entry |
| `partner_id` | integer |  | Contact or company |
| `date` | date |  | Date |
| `state` | varchar |  | Status (draft: Draft, paid: Paid, reconciled: Matched with bank, canceled: Cancelled, rejected: Rejected) |
| `is_matched` | boolean |  | Matched with a bank transaction? |
| `is_reconciled` | boolean |  | Reconciled with an invoice? |
| `is_sent` | boolean |  | Was it sent? |
| `partner_type` | varchar |  | Partner type (customer: Customer, supplier: Vendor) |
| `memo` | varchar |  | Description |
| `destination_account_id` | integer |  | Counterpart account (receivable or payable) |
| `outstanding_account_id` | integer |  | Outstanding account used until the bank confirms |
| `paired_internal_transfer_payment_id` | integer |  | Paired payment in an internal transfer |
| `transaction_uuid` | varchar |  | Transaction identifier |
| `amount_company_currency_signed` | numeric |  | Signed amount in the company currency; money received is positive |
| `check_number` | varchar |  | Check number [`account_check_printing` module] |
| `check_amount_in_words` | varchar |  | Amount in words [`account_check_printing` module] |
| `payment_transaction_id` | integer |  | Online payment transaction [`account_payment` module] |
| `payment_token_id` | integer |  | Saved card [`account_payment` module] |
| `source_payment_id` | integer |  | Refunded payment [`account_payment` module] |
| `pos_payment_method_id` | integer |  | Point of sale payment method [`point_of_sale` module] |
| `return_partner_bank_id` | integer |  | Bank account that receives the refund |
| `withhold` | varchar |  | Withholding operation (withhold_pay: Withhold and pay, withhold: Withhold only, payment: Pay only) [`l10n_account_withholding_tax` module] |
| `force_outstanding_account_id` | integer |  | Outstanding account used instead of the method's account [`point_of_sale` module] |
| `journal_id` | integer |  | Journal |
| `partner_bank_id` | integer |  | Bank account |
| `payment_method_line_id` | integer |  | Payment method on the journal |
| `payment_method_id` | integer |  | Payment method |
| `amount` | numeric |  | Amount |
| `payment_type` | varchar |  | Payment direction (inbound: Receive, outbound: Send) |
| `payment_reference` | varchar |  | Payment reference |
| `currency_id` | integer |  | Currency |
| `commercial_partner_id` | integer |  | Commercial entity; for sub-addresses, the company they belong to |
| `pos_session_id` | integer |  | POS session [`point_of_sale` module] |
| `pos_order_id` | integer |  | Point of sale order [`pos_online_payment` module] |
| `message_main_attachment_id` | integer |  | Main attachment |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `destination_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `outstanding_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `paired_internal_transfer_payment_id` | [`account_payment`](#account_payment) | Equals account_payment.id |
| `payment_transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | Equals payment_transaction.id |
| `payment_token_id` | [`payment_token`](04-cevrimici-odeme.md#payment_token) | Equals payment_token.id |
| `source_payment_id` | [`account_payment`](#account_payment) | Equals account_payment.id |
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | Equals pos_payment_method.id |
| `return_partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |
| `force_outstanding_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |
| `payment_method_line_id` | [`account_payment_method_line`](#account_payment_method_line) | Equals account_payment_method_line.id |
| `payment_method_id` | [`account_payment_method`](#account_payment_method) | Equals account_payment_method.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `commercial_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_payment_method

Payment method types

> Odoo model `account.payment.method`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Technical code (e.g. manual) |
| `payment_type` | varchar |  | Payment direction (inbound: Receive, outbound: Send) |

## account_payment_method_line

Payment methods defined on journals

> Odoo model `account.payment.method.line`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `payment_account_id` | integer |  | Outstanding account of the method |
| `payment_provider_id` | integer |  | Online payment provider [`account_payment` module] |
| `payment_method_id` | integer |  | Payment method |
| `journal_id` | integer |  | Journal |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | Equals payment_provider.id |
| `payment_method_id` | [`account_payment_method`](#account_payment_method) | Equals account_payment_method.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |

## account_payment_term

Payment terms

> Odoo model `account.payment.term`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `display_on_invoice` | boolean |  | Show installments on the invoice? |
| `early_discount` | boolean |  | Is there an early payment discount? |
| `discount_percentage` | double precision |  | Early payment discount percentage |
| `discount_days` | integer |  | Number of days the discount is available |
| `early_pay_discount_computation` | varchar |  | Effect of the discount on tax (included: On early payment, excluded: Never, mixed: Always) |
| `note` | jsonb |  | Note [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_payment_term_line

Installments of the payment terms

> Odoo model `account.payment.term.line`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `value` | varchar |  | Installment type (percent: Percent, fixed: Fixed amount) |
| `value_amount` | numeric |  | Percentage or amount |
| `delay_type` | varchar |  | How the due date is computed (days_after: After the invoice date, days_after_end_of_month: After the end of the month, days_after_end_of_next_month: After the end of the next month, days_end_of_month_on_the: End of month on a given day) |
| `nb_days` | integer |  | Number of days |
| `days_next_month` | varchar | 2 | Day of the next month |
| `payment_id` | integer |  | Payment terms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_id` | [`account_payment_term`](#account_payment_term) | Equals account_payment_term.id |

## account_partial_reconcile

Reconciliations: matching of a debit item with a credit item

> Odoo model `account.partial.reconcile`, added by the `account` module.

> Used to find which payments settled an invoice.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `debit_move_id` | integer |  | Debit item |
| `credit_move_id` | integer |  | Credit item |
| `amount` | numeric |  | Reconciled amount (company currency) |
| `exchange_move_id` | integer |  | Exchange difference entry |
| `debit_currency_id` | integer |  | Currency of the debit item |
| `credit_currency_id` | integer |  | Currency of the credit item |
| `debit_amount_currency` | numeric |  | Reconciled amount (currency of the debit item) |
| `credit_amount_currency` | numeric |  | Reconciled amount (currency of the credit item) |
| `max_date` | date |  | Later date of the two items; used for balances as of a past date |
| `draft_caba_move_vals` | jsonb |  | Draft values of the cash basis tax entry |
| `full_reconcile_id` | integer |  | Full reconciliation record |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `debit_move_id` | [`account_move_line`](#account_move_line) | Equals account_move_line.id |
| `credit_move_id` | [`account_move_line`](#account_move_line) | Equals account_move_line.id |
| `exchange_move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `debit_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `credit_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `full_reconcile_id` | [`account_full_reconcile`](#account_full_reconcile) | Equals account_full_reconcile.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_full_reconcile

Full reconciliation groups

> Odoo model `account.full.reconcile`, added by the `account` module.

> It has no columns other than the system fields; items are linked through `account_move_line.full_reconcile_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | integer |  | Record number |

## account_bank_statement

Bank and cash statements

> Odoo model `account.bank.statement`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Statement name |
| `reference` | varchar |  | External reference |
| `date` | date |  | Date of the last transaction |
| `first_line_index` | varchar |  | Sort key of the first transaction |
| `balance_start` | numeric |  | Opening balance |
| `balance_end` | numeric |  | Closing balance computed from the transactions |
| `balance_end_real` | numeric |  | Closing balance written on the statement |
| `is_complete` | boolean |  | Does the computed balance match the statement? |
| `is_statement_posted` | boolean |  | Are all its transactions posted? |
| `currency_id` | integer |  | Currency |
| `journal_id` | integer |  | Journal |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_bank_statement_line

Bank and cash transactions

> Odoo model `account.bank.statement.line`, added by the `account` module.

> The date, status and number are on the entry linked through `move_id`.

> Odoo also shows `account.move` fields on this model, but they are stored in `account_move`, linked through `move_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Journal entry |
| `partner_id` | integer |  | Contact or company |
| `employee_id` | integer |  | Employee [`pos_hr` module] |
| `payment_ref` | varchar |  | Description received from the bank |
| `partner_name` | varchar |  | Counterparty name (text) |
| `account_number` | varchar |  | Counterparty account number |
| `transaction_type` | varchar |  | Transaction type |
| `transaction_details` | jsonb |  | Details received from the bank |
| `amount` | numeric |  | Amount (journal currency); incoming positive, outgoing negative |
| `amount_currency` | numeric |  | Amount in the transaction's own currency |
| `amount_residual` | double precision |  | Unmatched amount |
| `internal_index` | varchar |  | Sort key |
| `is_reconciled` | boolean |  | Is it reconciled? |
| `journal_id` | integer |  | Journal |
| `statement_id` | integer |  | Bank statement |
| `currency_id` | integer |  | Currency |
| `foreign_currency_id` | integer |  | Transaction's own currency |
| `pos_session_id` | integer |  | POS session [`point_of_sale` module] |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `journal_id` | [`account_journal`](#account_journal) | Equals account_journal.id |
| `statement_id` | [`account_bank_statement`](#account_bank_statement) | Equals account_bank_statement.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `foreign_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_reconcile_model

Bank reconciliation rules

> Odoo model `account.reconcile.model`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `trigger` | varchar |  | How it runs (manual: Manual, auto_reconcile: Automatic) |
| `next_activity_type_id` | integer |  | Activity to schedule when matched |
| `can_be_proposed` | boolean |  | Can it be shown as a suggestion? |
| `mapped_partner_id` | integer |  | Contact to assign |
| `match_amount` | varchar |  | Amount condition (lower: At most, greater: At least, between: Between) |
| `match_amount_min` | double precision |  | Minimum amount |
| `match_amount_max` | double precision |  | Maximum amount |
| `match_label` | varchar |  | Label condition (contains: Contains, not_contains: Does not contain, match_regex: Regular expression) |
| `match_label_param` | varchar |  | Text to search for |
| `payment_tolerance` | double precision |  | Accepted payment difference |
| `payment_tolerance_type` | varchar |  | Type of the difference (amount: Amount, percentage: Percentage) |
| `matching_order` | varchar |  | Matching order (new_first: Newest first, old_first: Oldest first) |
| `rule_type` | varchar |  | Rule type (matching_rule: Matching, reco_model: Predefined counterpart entry) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `next_activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | Equals mail_activity_type.id |
| `mapped_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_reconcile_model_line

Counterpart lines of the reconciliation rule

> Odoo model `account.reconcile.model.line`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `model_id` | integer |  | Reconciliation rule |
| `amount_type` | varchar |  | How the amount is computed (fixed: Fixed, percentage: Percentage of the balance, percentage_st_line: Percentage of the transaction, regex: From the label) |
| `amount_string` | varchar |  | Amount or pattern (text) |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `account_id` | integer |  | Account |
| `label` | jsonb |  | Label [translatable] |
| `amount` | double precision |  | Amount |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `model_id` | [`account_reconcile_model`](#account_reconcile_model) | Equals account_reconcile_model.id |
| `account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_tax

Taxes

> Odoo model `account.tax`, added by the `account` module.

> Taxes such as VAT with withholding are usually a group of several taxes (`amount_type = 'group'`).

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Tax name [translatable] |
| `type_tax_use` | varchar |  | Used for (sale: Sales, purchase: Purchases, none: Only inside a group) |
| `tax_scope` | varchar |  | Scope (service: Services, consu: Goods) |
| `amount_type` | varchar |  | Computation method (percent: Percentage, fixed: Fixed amount, group: Group of taxes, division: Percentage included in price, code: Formula) |
| `amount` | numeric |  | Rate or amount (20 for 20 percent) |
| `invoice_label` | jsonb |  | Name printed on the invoice [translatable] |
| `price_include_override` | varchar |  | Price (tax_included: Tax included, tax_excluded: Tax excluded) |
| `include_base_amount` | boolean |  | Add to the base of subsequent taxes? |
| `is_base_affected` | boolean |  | Do previous taxes affect its base? |
| `analytic` | boolean |  | Include in the analytic cost? |
| `cash_basis_transition_account_id` | integer |  | Transition account for cash basis tax |
| `invoice_legal_notes` | jsonb |  | Legal note printed on the invoice [translatable] |
| `ubl_cii_tax_category_code` | varchar |  | Tax category code in the electronic invoice. Values: `AE`, `E`, `S`, `Z`, `G`, `O`, `K`, `L`, `M`, `B` [`account_edi_ubl_cii` module] |
| `ubl_cii_tax_exemption_reason` | varchar |  | Exemption reason [`account_edi_ubl_cii` module] |
| `ubl_cii_tax_exemption_reason_code` | varchar |  | Exemption code [`account_edi_ubl_cii` module] |
| `is_withholding_tax` | boolean |  | Is it withholding tax? Deducted at the time of payment [`l10n_account_withholding_tax` module] |
| `withholding_sequence_id` | integer |  | Withholding document sequence [`l10n_account_withholding_tax` module] |
| `is_domestic` | boolean |  | Is it domestic? |
| `description` | jsonb |  | Description [translatable] |
| `tax_group_id` | integer |  | Tax group |
| `tax_exigibility` | varchar |  | When the tax becomes due (on_invoice: On invoice, on_payment: On payment) |
| `country_id` | integer |  | Country |
| `formula` | text |  | Computation formula [`account_tax_python` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cash_basis_transition_account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `withholding_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `tax_group_id` | [`account_tax_group`](#account_tax_group) | Equals account_tax_group.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_tax_group

Tax groups (total lines on documents)

> Odoo model `account.tax.group`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `preceding_subtotal` | jsonb |  | Name of the subtotal shown before this group [translatable] |
| `pos_receipt_label` | varchar |  | Short name on the POS receipt |
| `country_id` | integer |  | Country |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_tax_repartition_line

Tax distribution lines: which account the tax goes to and at what rate

> Odoo model `account.tax.repartition.line`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `factor_percent` | numeric |  | Percentage of the tax assigned to this line |
| `repartition_type` | varchar |  | Based on (base: Base amount, tax: Tax) |
| `document_type` | varchar |  | Document (invoice: Invoice, refund: Credit note) |
| `tax_id` | integer |  | Tax |
| `use_in_tax_closing` | boolean |  | Include in the VAT closing entry? |
| `account_id` | integer |  | Account |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tax_id` | [`account_tax`](#account_tax) | Equals account_tax.id |
| `account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_fiscal_position

Fiscal positions: tax and account mapping rules

> Odoo model `account.fiscal.position`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `auto_apply` | boolean |  | Apply automatically? |
| `vat_required` | boolean |  | Is a tax ID required? |
| `country_group_id` | integer |  | Country group |
| `zip_from` | varchar |  | Start of the ZIP code range |
| `zip_to` | varchar |  | End of the ZIP code range |
| `foreign_vat` | varchar |  | Tax ID in the foreign country |
| `note` | jsonb |  | Note [translatable] |
| `country_id` | integer |  | Country |
| `is_domestic` | boolean |  | Is it domestic? |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | Equals res_country_group.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_fiscal_position_account

Account mappings of the fiscal position

> Odoo model `account.fiscal.position.account`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `position_id` | integer |  | Fiscal position |
| `account_src_id` | integer |  | Account on the product |
| `account_dest_id` | integer |  | Account to use instead |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `position_id` | [`account_fiscal_position`](#account_fiscal_position) | Equals account_fiscal_position.id |
| `account_src_id` | [`account_account`](#account_account) | Equals account_account.id |
| `account_dest_id` | [`account_account`](#account_account) | Equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_cash_rounding

Cash rounding methods

> Odoo model `account.cash.rounding`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `strategy` | varchar |  | How it is applied (biggest_tax: On the largest tax, add_invoice_line: On a separate line) |
| `rounding` | double precision |  | Rounding precision (e.g. 0.01) |
| `rounding_method` | varchar |  | Rounding direction (UP: Up, DOWN: Down, HALF-UP: Nearest) |
| `profit_account_id` | jsonb |  | Profit account [per company] |
| `loss_account_id` | jsonb |  | Loss account [per company] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `profit_account_id` | [`account_account`](#account_account) | The per-company value inside the jsonb equals account_account.id |
| `loss_account_id` | [`account_account`](#account_account) | The per-company value inside the jsonb equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_incoterms

Delivery terms (Incoterms)

> Odoo model `account.incoterms`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar | 3 | Three-letter code (e.g. FOB) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## account_lock_exception

Lock date exceptions

> Odoo model `account.lock_exception`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `reason` | varchar |  | Reason |
| `lock_date_field` | varchar |  | Which lock date. Values: `fiscalyear_lock_date`, `tax_lock_date`, `sale_lock_date`, `purchase_lock_date` |
| `lock_date` | date |  | Date that applies under the exception |
| `company_lock_date` | date |  | Company's lock date at that time |
| `end_datetime` | timestamp |  | End time |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_report

Financial report definitions

> Odoo model `account.report`, added by the `account` module.

> The definitions are included in the Community edition. The report engine that displays them is in Enterprise.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Report name [translatable] |
| `root_report_id` | integer |  | Root report it is derived from |
| `use_sections` | boolean |  | Is it made up of several reports? |
| `only_tax_exigible` | boolean |  | Only taxes that are due? |
| `availability_condition` | varchar |  | Availability condition (country: Country, coa: Chart of accounts, always: Always, consolidation: Consolidation) |
| `load_more_limit` | integer |  | Number of lines loaded at a time |
| `integer_rounding` | varchar |  | Rounding to whole numbers. Values: `HALF-UP`, `UP`, `DOWN` |
| `default_opening_date_filter` | varchar |  | Default date range on opening. Values: `this_year`, `this_quarter`, `this_month`, `today`, `previous_month`, `previous_quarter`, `previous_year`, `this_return_period`, `previous_return_period` |
| `filter_date_range` | boolean |  | Can a date range be chosen? |
| `filter_show_draft` | boolean |  | Can drafts be included? |
| `filter_journals` | boolean |  | Can journals be chosen? |
| `filter_partner` | boolean |  | Can contacts be chosen? |
| `active_fallback` | boolean |  | Value used when the active selection is empty |
| `active_selection` | jsonb |  | Is it active, by company?. Values: `False`, `True` [per company] |
| `search_bar` | boolean |  | Show a search box? |
| `allow_foreign_vat` | boolean |  | Can it be used for a foreign tax ID? |
| `use_fiscal_periods` | boolean |  | Use fiscal periods? |
| `currency_translation` | varchar |  | Currency translation (current: Current rate, cta: With a translation difference account) |
| `enable_snapshots` | boolean |  | Can a snapshot of the report be kept? |
| `filter_multi_company` | varchar |  | Multi-company selection (selector: Company selector, tax_units: Tax units) |
| `filter_unreconciled` | boolean |  | Can only open items be chosen? |
| `filter_unfold_all` | boolean |  | Can all lines be unfolded? |
| `filter_hide_0_lines` | varchar |  | Hiding zero lines (by_default: On by default, optional: Optional, never: Never) |
| `filter_period_comparison` | boolean |  | Offer period comparison? |
| `filter_growth_comparison` | boolean |  | Show the growth rate? |
| `filter_line_comparison` | boolean |  | Can lines be compared? |
| `filter_hierarchy` | varchar |  | Account hierarchy (by_default: On by default, optional: Optional, never: Never) |
| `filter_account_type` | varchar |  | Account type selection (both: Receivable and payable, payable: Payable, receivable: Receivable, disabled: Disabled) |
| `filter_aml_ir_filters` | boolean |  | Can saved searches be used? |
| `filter_budgets` | boolean |  | Can a budget be chosen? |
| `groupby` | varchar |  | Grouping field |
| `user_groupby` | varchar |  | Grouping chosen by the user |
| `chart_template` | varchar |  | Chart of accounts template in use |
| `country_id` | integer |  | Country |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `root_report_id` | [`account_report`](#account_report) | Equals account_report.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## account_report_line

Financial report lines

> Odoo model `account.report.line`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Line code used in formulas |
| `hierarchy_level` | integer |  | Level |
| `foldability` | varchar |  | Folding behavior. Values: `always_unfolded`, `never_unfolded`, `foldable` |
| `print_on_new_page` | boolean |  | Start on a new page? |
| `hide_if_zero` | boolean |  | Hide if zero? |
| `horizontal_split_side` | varchar |  | Position in side-by-side display (left: Left, right: Right) |
| `action_id` | integer |  | Action opened by clicking the line |
| `report_id` | integer |  | Report |
| `parent_id` | integer |  | Parent record |
| `groupby` | varchar |  | Grouping field |
| `user_groupby` | varchar |  | Grouping chosen by the user |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `action_id` | [`ir_actions`](24-sistem.md#ir_actions) | Equals ir_actions.id |
| `report_id` | [`account_report`](#account_report) | Equals account_report.id |
| `parent_id` | [`account_report_line`](#account_report_line) | Equals account_report_line.id |

## account_report_expression

Computation expressions of financial report lines

> Odoo model `account.report.expression`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `report_line_id` | integer |  | Report line |
| `engine` | varchar |  | Computation method (domain: Odoo filter, tax_tags: Tax tags, aggregation: Other formulas, account_codes: Account code prefix, external: External value, custom: Custom function, text: Text, reference: Record) |
| `subformula` | text |  | Subformula |
| `date_scope` | varchar |  | Date scope. Values: `from_beginning`, `from_fiscalyear`, `to_beginning_of_fiscalyear`, `to_beginning_of_period`, `strict_range`, `previous_return_period` |
| `green_on_positive` | boolean |  | Is an increase favorable? |
| `auditable` | boolean |  | Can its details be opened? |
| `carryover_target` | varchar |  | Carryover target in the next period |
| `label` | varchar |  | Label |
| `formula` | text |  | Computation formula |
| `figure_type` | varchar |  | Display format of the value. Values: `monetary`, `percentage`, `integer`, `float`, `date`, `datetime`, `boolean`, `string`, `many2one` |
| `blank_if_zero` | boolean |  | Show blank if zero? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `report_line_id` | [`account_report_line`](#account_report_line) | Equals account_report_line.id |

## account_report_column

Financial report columns

> Odoo model `account.report.column`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Column heading [translatable] |
| `expression_label` | varchar |  | Label of the displayed expression |
| `sortable` | boolean |  | Sortable? |
| `custom_audit_action_id` | integer |  | Special screen opened by clicking the cell |
| `report_id` | integer |  | Report |
| `figure_type` | varchar |  | Display format of the value. Values: `monetary`, `percentage`, `integer`, `float`, `date`, `datetime`, `boolean`, `string`, `many2one` |
| `blank_if_zero` | boolean |  | Show blank if zero? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `custom_audit_action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | Equals ir_act_window.id |
| `report_id` | [`account_report`](#account_report) | Equals account_report.id |

## account_report_external_value

Values entered manually or carried over in financial reports

> Odoo model `account.report.external.value`, added by the `account` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `date` | date |  | Date |
| `text_value` | varchar |  | Text value |
| `target_report_expression_id` | integer |  | Target expression |
| `carryover_origin_expression_label` | varchar |  | Expression the carried-over value comes from |
| `carryover_origin_report_line_id` | integer |  | Line the carried-over value comes from |
| `value` | double precision |  | Value |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `target_report_expression_id` | [`account_report_expression`](#account_report_expression) | Equals account_report_expression.id |
| `carryover_origin_report_line_id` | [`account_report_line`](#account_report_line) | Equals account_report_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_edi_format

Electronic document formats

> Odoo model `account.edi.format`, added by the `account_edi` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Format code |

## account_edi_document

Electronic sending records of documents

> Odoo model `account.edi.document`, added by the `account_edi` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Accounting document |
| `state` | varchar |  | Status (to_send: To send, sent: Sent, to_cancel: To cancel, cancelled: Cancelled) |
| `edi_format_id` | integer |  | Format |
| `attachment_id` | integer |  | Generated file |
| `error` | text |  | Last error |
| `blocking_level` | varchar |  | Error level (info: Info, warning: Warning, error: Error) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | Equals account_move.id |
| `edi_format_id` | [`account_edi_format`](#account_edi_format) | Equals account_edi_format.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## account_edi_proxy_client_user

Users of the electronic document proxy server

> Odoo model `account_edi_proxy_client.user`, added by the `account_edi_proxy_client` module.

> Contains connection keys; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edi_identification` | varchar |  | Company's electronic document identifier |
| `edi_mode` | varchar |  | Environment (prod: Production, test: Test, demo: Demo) |
| `is_token_out_of_sync` | boolean |  | Is the connection token out of sync? |
| `id_client` | varchar |  | User identifier on the proxy server |
| `refresh_token` | varchar |  | Refresh token (secret) |
| `token_sync_version` | integer |  | Token sync version |
| `private_key_id` | integer |  | Private key |
| `proxy_type` | varchar |  | Identifier type |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `private_key_id` | [`certificate_key`](24-sistem.md#certificate_key) | Equals certificate_key.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_peppol_clarification

Clarification codes used in Peppol responses

> Odoo model `account.peppol.clarification`, added by the `account_peppol` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Code |
| `list_identifier` | varchar |  | Code list. Values: `OPStatusReason`, `OPStatusAction` |
| `description` | varchar |  | Description |

## account_peppol_response

Peppol document responses

> Odoo model `account.peppol.response`, added by the `account_peppol` module.

> Not related to e-Fatura, the e-invoice system used in Turkey.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Accounting document |
| `response_code` | varchar |  | Response (AB: Acknowledged, IP: In process, UQ: Under query, CA: Conditionally accepted, RE: Rejected, AP: Accepted, PD: Paid) |
| `peppol_message_uuid` | varchar |  | Peppol message identifier |
| `peppol_state` | varchar |  | Sending status. Values: `processing`, `done`, `error`, `not_serviced` |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | Equals account_move.id |

## account_payment_withholding_line

Withholding tax lines deducted in payments

> Odoo model `account.payment.withholding.line`, added by the `l10n_account_withholding_tax` module.

> In Community, withholding tax is deducted at payment by the `l10n_account_withholding_tax` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Withholding document number |
| `payment_id` | integer |  | Payment |
| `tax_id` | integer |  | Withholding tax |
| `base_amount` | numeric |  | Withholding tax base |
| `amount` | numeric |  | Withheld tax |
| `account_id` | integer |  | Account |
| `source_base_amount_currency` | numeric |  | Base amount from the document (document currency) |
| `source_base_amount` | numeric |  | Base amount from the document (company currency) |
| `source_tax_amount_currency` | numeric |  | Withholding tax from the document (document currency) |
| `source_tax_amount` | numeric |  | Withholding tax from the document (company currency) |
| `source_currency_id` | integer |  | Document currency |
| `source_tax_id` | integer |  | Withholding tax on the document |
| `placeholder_type` | varchar |  | Source of the number (given_by_sequence: Sequence, given_by_name: Typed name, not_defined: Not defined) |
| `previous_placeholder_type` | varchar |  | Previous source of the number (given_by_sequence: Sequence, given_by_name: Typed name, not_defined: Not defined) |
| `placeholder_value` | varchar |  | Preview of the number to be assigned |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_id` | [`account_payment`](#account_payment) | Equals account_payment.id |
| `tax_id` | [`account_tax`](#account_tax) | Equals account_tax.id |
| `account_id` | [`account_account`](#account_account) | Equals account_account.id |
| `source_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `source_tax_id` | [`account_tax`](#account_tax) | Equals account_tax.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
