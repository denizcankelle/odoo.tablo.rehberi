# Contacts, Companies and Users

[← Home](../README.md) · [Türkçe](../../moduller/01-kisi-sirket-kullanici.md) · 26 tables

| Table | Description |
|---|---|
| [`res_partner`](#res_partner) | Contact and company records: customers and vendors |
| [`res_partner_bank`](#res_partner_bank) | Bank accounts |
| [`res_partner_category`](#res_partner_category) | Contact tags |
| [`res_partner_industry`](#res_partner_industry) | Industries |
| [`res_company`](#res_company) | Companies and company settings |
| [`res_users`](#res_users) | Users |
| [`res_groups`](#res_groups) | Access groups |
| [`res_groups_privilege`](#res_groups_privilege) | Privilege headings of access groups |
| [`res_users_settings`](#res_users_settings) | User interface preferences |
| [`res_users_log`](#res_users_log) | User logins |
| [`res_users_deletion`](#res_users_deletion) | Account deletion requests |
| [`res_device_log`](#res_device_log) | Devices used to log in |
| [`res_role`](#res_role) | Roles used in messaging |
| [`res_country`](#res_country) | Countries |
| [`res_country_state`](#res_country_state) | States and provinces |
| [`res_country_group`](#res_country_group) | Country groups |
| [`res_city`](#res_city) | List of cities and districts |
| [`res_currency`](#res_currency) | Currencies |
| [`res_currency_rate`](#res_currency_rate) | Daily exchange rate records |
| [`res_lang`](#res_lang) | Languages and number/date formats |
| [`decimal_precision`](#decimal_precision) | Decimal precision settings |
| [`res_partner_grade`](#res_partner_grade) | Partner and membership levels |
| [`res_partner_activation`](#res_partner_activation) | Partner activation statuses |
| [`res_partner_tag`](#res_partner_tag) | Reference tags on the website |
| [`clearing_label`](#clearing_label) | Name of the bank clearing number by country |
| [`l10n_tr_tax_office`](#l10n_tr_tax_office) | Turkish tax offices |

## res_partner

Contact and company records: customers and vendors

> Odoo model `res.partner`, added by the `base` module.

> Customers, vendors, employees' contact records and your own company are all in this table. No single field says whether a record is a customer or a vendor; if `customer_rank` or `supplier_rank` is greater than zero, a document has been issued in that direction.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `type` | varchar |  | Address type (contact: Contact, invoice: Invoice address, delivery: Delivery address, other: Other) |
| `user_id` | integer |  | Salesperson |
| `parent_id` | integer |  | Parent company or contact |
| `vat` | varchar |  | Tax ID or Turkish national ID number |
| `additional_identifiers` | jsonb |  | Other official identifiers |
| `employee` | boolean |  | Is an employee? |
| `partner_latitude` | numeric |  | Latitude |
| `partner_longitude` | numeric |  | Longitude |
| `is_company` | boolean |  | Is a company? false means an individual |
| `partner_share` | boolean |  | Is an external contact? true for contacts without an internal user |
| `commercial_company_name` | varchar |  | Company name of the commercial entity |
| `website` | varchar |  | Website address |
| `ref` | varchar |  | Reference (free-text customer/vendor code) |
| `lang` | varchar |  | Contact's language (e.g. tr_TR) |
| `tz` | varchar |  | Time zone (e.g. Europe/Istanbul) |
| `street_name` | varchar |  | Street name [`base_address_extended` module] |
| `street_number` | varchar |  | House number [`base_address_extended` module] |
| `street_number2` | varchar |  | Door number [`base_address_extended` module] |
| `city_id` | integer |  | City record [`base_address_extended` module] |
| `date_localization` | date |  | Date the geolocation was updated [`base_geolocalize` module] |
| `specific_property_product_pricelist` | jsonb |  | Contact-specific pricelist [per company, `product` module] |
| `credit_limit` | jsonb |  | Credit limit [per company, `account` module] |
| `property_account_payable_id` | jsonb |  | Account payable [per company, `account` module] |
| `property_account_receivable_id` | jsonb |  | Account receivable [per company, `account` module] |
| `property_account_position_id` | jsonb |  | Tax and account mapping rule (fiscal position) [per company, `account` module] |
| `property_payment_term_id` | jsonb |  | Customer payment terms [per company, `account` module] |
| `property_supplier_payment_term_id` | jsonb |  | Vendor payment terms [per company, `account` module] |
| `trust` | jsonb |  | Degree of trust in payments (good: Good, normal: Normal, bad: Bad) [per company, `account` module] |
| `ignore_abnormal_invoice_date` | jsonb |  | Ignore the abnormal invoice date warning? [per company, `account` module] |
| `ignore_abnormal_invoice_amount` | jsonb |  | Ignore the abnormal invoice amount warning? [per company, `account` module] |
| `invoice_sending_method` | jsonb |  | Invoice sending method (manual: Manual, email: Email, snailmail: Post, peppol: Peppol) [per company, `account` module] |
| `invoice_edi_format_store` | jsonb |  | Electronic invoice format [per company, `account` module] |
| `supplier_rank` | integer |  | Number of times used as a vendor; zero means not a vendor [`account` module] |
| `customer_rank` | integer |  | Number of times used as a customer; zero means not a customer [`account` module] |
| `autopost_bills` | varchar |  | Post incoming bills automatically? (always: Always, ask: Ask, never: Never) [`account` module] |
| `property_outbound_payment_method_line_id` | jsonb |  | Payment method used when paying this contact [per company, `account` module] |
| `property_inbound_payment_method_line_id` | jsonb |  | Payment method used when collecting from this contact [per company, `account` module] |
| `property_stock_customer` | jsonb |  | Customer stock location [per company, `stock` module] |
| `property_stock_supplier` | jsonb |  | Vendor stock location [per company, `stock` module] |
| `picking_warn_msg` | text |  | Warning shown on transfers [`stock` module] |
| `routing_scheme` | varchar |  | Scheme of the electronic document address [`account_edi_ubl_cii` module] |
| `routing_endpoint` | varchar |  | Electronic document address [`account_edi_ubl_cii` module] |
| `l10n_tr_tax_office_id` | integer |  | Tax office [`l10n_tr` module] |
| `property_purchase_currency_id` | jsonb |  | Vendor's currency [per company, `purchase` module] |
| `purchase_warn_msg` | text |  | Warning shown on purchase orders [`purchase` module] |
| `buyer_id` | integer |  | Buyer [`purchase` module] |
| `purchase_incoterm_location` | varchar |  | Vendor's incoterm location [`purchase` module] |
| `purchase_incoterm_id` | integer |  | Vendor's incoterm [`purchase` module] |
| `website_short_description` | jsonb |  | Short description on the website [translatable, `website_partner` module] |
| `property_stock_subcontractor` | jsonb |  | Subcontractor's stock location [per company, `mrp_subcontracting` module] |
| `sale_warn_msg` | text |  | Warning shown on sales orders [`sale` module] |
| `property_delivery_carrier_id` | jsonb |  | Default delivery method [per company, `delivery` module] |
| `calendar_last_notif_ack` | timestamp |  | Last time calendar notifications were seen [`calendar` module] |
| `signup_type` | varchar |  | Type of the signup link [`auth_signup` module] |
| `suggest_days` | integer |  | Number of days used for the purchase suggestion [`purchase_stock` module] |
| `group_rfq` | varchar |  | Interval for grouping RFQs (default: By order, day: Daily, week: Weekly, all: Always) [`purchase_stock` module] |
| `should_be_geolocalized` | boolean |  | Does the map location need to be found again? [`base_geolocalize` module] |
| `suggest_based_on` | varchar |  | Sales period the purchase suggestion is based on (e.g. 30_days) [`purchase_stock` module] |
| `suggest_percent` | integer |  | Percentage applied to the purchase suggestion [`purchase_stock` module] |
| `group_on` | varchar |  | Weekday on which the RFQ is sent (default: Expected date, 1: Monday, 2: Tuesday, 3: Wednesday, 4: Thursday, 5: Friday, 6: Saturday, 7: Sunday) [`purchase_stock` module] |
| `grade_id` | integer |  | Partner level [`partnership` module] |
| `grade_sequence` | integer |  | Order of the partner level [`website_crm_partner_assign` module] |
| `partner_weight` | integer |  | Weight in lead assignment; zero means no leads are assigned [`website_crm_partner_assign` module] |
| `activation` | integer |  | Partner's activation status [`website_crm_partner_assign` module] |
| `date_partnership` | date |  | Partnership start date [`website_crm_partner_assign` module] |
| `date_review` | date |  | Date of the latest review [`website_crm_partner_assign` module] |
| `date_review_next` | date |  | Date of the next review [`website_crm_partner_assign` module] |
| `assigned_partner_id` | integer |  | Partner that did the implementation for the customer [`website_crm_partner_assign` module] |
| `implemented_partner_count` | integer |  | Number of published references of the partner [`website_crm_partner_assign` module] |
| `pickup_location_data` | jsonb |  | Details of the selected pickup point [`stock_delivery` module] |
| `pickup_delivery_method_id` | integer |  | Delivery method the pickup point belongs to [`website_sale_stock` module] |
| `complete_name` | varchar |  | Full name including parent records |
| `comment` | text |  | Note |
| `function` | varchar |  | Job position |
| `street` | varchar |  | Address |
| `street2` | varchar |  | Address 2 |
| `zip` | varchar |  | ZIP code |
| `city` | varchar |  | City or district |
| `state_id` | integer |  | State / province |
| `country_id` | integer |  | Country |
| `email` | varchar |  | Email address |
| `phone` | varchar |  | Phone |
| `industry_id` | integer |  | Industry |
| `commercial_partner_id` | integer |  | Commercial entity; for sub-addresses, the company they belong to |
| `barcode` | jsonb |  | Barcode [per company] |
| `email_normalized` | varchar |  | Email address normalized for comparison [`mail` module] |
| `phone_sanitized` | varchar |  | Phone converted to international format [`phone_validation` module] |
| `qr_code_method` | jsonb |  | QR code method [per company, `account` module] |
| `invoice_template_pdf_report_id` | integer |  | Invoice report to use [`account` module] |
| `receipt_reminder_email` | jsonb |  | Send a reminder email before the receipt? [per company, `purchase` module] |
| `reminder_date_before_receipt` | jsonb |  | Number of days before the receipt to send the reminder [per company, `purchase` module] |
| `incoterm_id` | integer |  | Incoterm [`sale` module] |
| `incoterm_location` | varchar |  | Location stated in the incoterm [`sale` module] |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? [`website_partner` module] |
| `website_meta_title` | jsonb |  | Search engine title [translatable, `website_partner` module] |
| `website_meta_description` | jsonb |  | Search engine description [translatable, `website_partner` module] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable, `website_partner` module] |
| `website_meta_og_img` | varchar |  | Image for social media sharing [`website_partner` module] |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable, `website_partner` module] |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |
| `is_published` | boolean |  | Published on the website? [`website` module] |
| `publish_on` | timestamp |  | Planned publication time [`website` module] |
| `published_date` | timestamp |  | Time of publication [`website` module] |
| `properties` | jsonb |  | Values of user-defined properties |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |
| `message_bounce` | integer |  | Number of bounced emails [`mail` module] |
| `website_description` | jsonb |  | Description shown on the website [translatable, `website_partner` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | Equals res_users.id |
| `parent_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `city_id` | [`res_city`](#res_city) | Equals res_city.id |
| `specific_property_product_pricelist` | [`product_pricelist`](08-urun.md#product_pricelist) | The per-company value inside the jsonb equals product_pricelist.id |
| `property_account_payable_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_receivable_id` | [`account_account`](02-muhasebe.md#account_account) | The per-company value inside the jsonb equals account_account.id |
| `property_account_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | The per-company value inside the jsonb equals account_fiscal_position.id |
| `property_payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | The per-company value inside the jsonb equals account_payment_term.id |
| `property_supplier_payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | The per-company value inside the jsonb equals account_payment_term.id |
| `property_outbound_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | The per-company value inside the jsonb equals account_payment_method_line.id |
| `property_inbound_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | The per-company value inside the jsonb equals account_payment_method_line.id |
| `property_stock_customer` | [`stock_location`](09-stok.md#stock_location) | The per-company value inside the jsonb equals stock_location.id |
| `property_stock_supplier` | [`stock_location`](09-stok.md#stock_location) | The per-company value inside the jsonb equals stock_location.id |
| `l10n_tr_tax_office_id` | [`l10n_tr_tax_office`](#l10n_tr_tax_office) | Equals l10n_tr_tax_office.id |
| `property_purchase_currency_id` | [`res_currency`](#res_currency) | The per-company value inside the jsonb equals res_currency.id |
| `buyer_id` | [`res_users`](#res_users) | Equals res_users.id |
| `purchase_incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | Equals account_incoterms.id |
| `property_stock_subcontractor` | [`stock_location`](09-stok.md#stock_location) | The per-company value inside the jsonb equals stock_location.id |
| `property_delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | The per-company value inside the jsonb equals delivery_carrier.id |
| `grade_id` | [`res_partner_grade`](#res_partner_grade) | Equals res_partner_grade.id |
| `activation` | [`res_partner_activation`](#res_partner_activation) | Equals res_partner_activation.id |
| `assigned_partner_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `pickup_delivery_method_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `state_id` | [`res_country_state`](#res_country_state) | Equals res_country_state.id |
| `country_id` | [`res_country`](#res_country) | Equals res_country.id |
| `industry_id` | [`res_partner_industry`](#res_partner_industry) | Equals res_partner_industry.id |
| `commercial_partner_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `invoice_template_pdf_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | Equals account_incoterms.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `company_id` | [`res_company`](#res_company) | Equals res_company.id |

## res_partner_bank

Bank accounts

> Odoo model `res.partner.bank`, added by the `base` module.

> Holds the accounts of both business contacts and your own company. Your own accounts are linked to a journal through `account_journal.bank_account_id`. There is no separate bank table; the bank name and SWIFT code are in this table (19.0 had `res_bank`).

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `account_number` | varchar |  | Account number or IBAN |
| `sanitized_account_number` | varchar |  | Account number without spaces and symbols; use this one for searching |
| `holder_name` | varchar |  | Name of the account holder |
| `allow_out_payment` | boolean |  | Is sending payments to this account allowed? |
| `bank_name` | varchar |  | Bank name |
| `bank_bic` | varchar |  | SWIFT/BIC code |
| `clearing_number` | varchar |  | Clearing number |
| `has_phishing_warnings` | boolean |  | Is there a suspicion of fraud? [`account` module] |
| `include_reference` | boolean |  | Include the payment reference in the QR code? [`account_qr_code_emv` module] |
| `proxy_type` | varchar |  | Type of the identifier used instead of the account number [`account_qr_code_emv` module] |
| `proxy_value` | varchar |  | Identifier used instead of the account number [`account_qr_code_emv` module] |
| `clearing_label_id` | integer |  | Country-specific name of the clearing number |
| `street` | varchar |  | Address |
| `street2` | varchar |  | Address 2 |
| `zip` | varchar |  | ZIP code |
| `city` | varchar |  | City or district |
| `state_id` | integer |  | State / province |
| `country_id` | integer |  | Country |
| `note` | text |  | Note |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `clearing_label_id` | [`clearing_label`](#clearing_label) | Equals clearing_label.id |
| `state_id` | [`res_country_state`](#res_country_state) | Equals res_country_state.id |
| `country_id` | [`res_country`](#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](#res_company) | Equals res_company.id |

## res_partner_category

Contact tags

> Odoo model `res.partner.category`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `color` | integer |  | Number of the color used on screen |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`res_partner_category`](#res_partner_category) | Equals res_partner_category.id |

## res_partner_industry

Industries

> Odoo model `res.partner.industry`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `full_name` | jsonb |  | Full name [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## res_company

Companies and company settings

> Odoo model `res.company`, added by the `base` module.

> The company's name, address and tax ID are on the contact linked through `partner_id`. Branches are companies with `parent_id` set.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Company name |
| `partner_id` | integer |  | Company's own contact record (address, tax ID) |
| `parent_id` | integer |  | Parent company; if set, this record is a branch |
| `report_header` | jsonb |  | Tagline at the top of documents [translatable] |
| `report_footer` | jsonb |  | Text at the bottom of documents [translatable] |
| `company_details` | jsonb |  | Company details printed on documents [translatable] |
| `uses_default_logo` | boolean |  | Is the default logo used? |
| `external_report_layout_id` | integer |  | Document layout |
| `report_tables_id` | varchar |  | Table style on documents |
| `font` | varchar |  | Document font |
| `primary_color` | varchar |  | Primary color on documents |
| `secondary_color` | varchar |  | Secondary color on documents |
| `paperformat_id` | integer |  | Paper format |
| `nomenclature_id` | integer |  | Barcode rules [`barcodes` module] |
| `fiscalyear_last_day` | integer |  | Last day of the fiscal year [`account` module] |
| `fiscalyear_last_month` | varchar |  | Last month of the fiscal year (1: January, 12: December) [`account` module] |
| `fiscalyear_lock_date` | date |  | Global lock date; entries up to this date cannot be changed [`account` module] |
| `tax_lock_date` | date |  | Tax return lock date [`account` module] |
| `sale_lock_date` | date |  | Lock date of the sales journals [`account` module] |
| `purchase_lock_date` | date |  | Lock date of the purchase journals [`account` module] |
| `hard_lock_date` | date |  | Lock date that cannot be undone [`account` module] |
| `transfer_account_id` | integer |  | Inter-bank transfer account [`account` module] |
| `expects_chart_of_accounts` | boolean |  | Will a chart of accounts be installed? [`account` module] |
| `bank_account_code_prefix` | varchar |  | Code prefix of the bank accounts [`account` module] |
| `cash_account_code_prefix` | varchar |  | Code prefix of the cash accounts [`account` module] |
| `transfer_account_code_prefix` | varchar |  | Code prefix of the transfer accounts [`account` module] |
| `default_cash_difference_income_account_id` | integer |  | Cash surplus account [`account` module] |
| `default_cash_difference_expense_account_id` | integer |  | Cash shortage account [`account` module] |
| `account_journal_suspense_account_id` | integer |  | Suspense account for bank transactions [`account` module] |
| `account_journal_early_pay_discount_gain_account_id` | integer |  | Early payment discount gain account [`account` module] |
| `account_journal_early_pay_discount_loss_account_id` | integer |  | Early payment discount loss account [`account` module] |
| `account_sale_tax_id` | integer |  | Default sales tax [`account` module] |
| `account_purchase_tax_id` | integer |  | Default purchase tax [`account` module] |
| `tax_calculation_rounding_method` | varchar |  | Tax rounding (round_globally: On the tax total, round_per_line: Per line) [`account` module] |
| `tax_exigibility` | boolean |  | Is cash basis tax used? [`account` module] |
| `currency_exchange_journal_id` | integer |  | Exchange difference journal [`account` module] |
| `income_currency_exchange_account_id` | integer |  | Exchange gain account [`account` module] |
| `expense_currency_exchange_account_id` | integer |  | Exchange loss account [`account` module] |
| `anglo_saxon_accounting` | boolean |  | Record the cost of goods sold with the invoice? [`account` module] |
| `qr_code` | boolean |  | Show a QR code on documents? [`account` module] |
| `link_qr_code` | boolean |  | Show a QR code of the payment link? [`account` module] |
| `display_invoice_amount_total_words` | boolean |  | Show the amount in words on invoices? [`account` module] |
| `display_invoice_tax_company_currency` | boolean |  | Show taxes in the company currency? [`account` module] |
| `account_use_credit_limit` | boolean |  | Check the credit limit? [`account` module] |
| `batch_payment_sequence_id` | integer |  | Batch payment sequence [`account` module] |
| `vat_check_vies` | boolean |  | Check the tax ID in the EU VIES system? [`account` module] |
| `account_opening_move_id` | integer |  | Opening entry [`account` module] |
| `account_opening_date` | date |  | Opening date [`account` module] |
| `invoice_terms` | jsonb |  | Default terms on invoices [translatable, `account` module] |
| `terms_type` | varchar |  | Format of the terms (plain: Text, html: Web page) [`account` module] |
| `invoice_terms_html` | jsonb |  | Web page content of the terms [translatable, `account` module] |
| `account_default_pos_receivable_account_id` | integer |  | Point of sale receivable account [`account` module] |
| `expense_accrual_account_id` | integer |  | Accrued expense account [`account` module] |
| `revenue_accrual_account_id` | integer |  | Accrued revenue account [`account` module] |
| `automatic_entry_default_journal_id` | integer |  | Journal of automatic entries [`account` module] |
| `domestic_fiscal_position_id` | integer |  | Domestic fiscal position [`account` module] |
| `account_fiscal_country_id` | integer |  | Country where the company is liable for tax [`account` module] |
| `vat_disabled` | boolean |  | Not subject to VAT? [`account` module] |
| `tax_cash_basis_journal_id` | integer |  | Cash basis tax journal [`account` module] |
| `account_cash_basis_base_account_id` | integer |  | Base amount account for cash basis tax [`account` module] |
| `account_storno` | boolean |  | Post reversals with negative amounts (storno)? [`account` module] |
| `quick_edit_mode_enabled` | boolean |  | Is quick invoice encoding on? [`account` module] |
| `quick_edit_mode` | varchar |  | Documents that quick encoding applies to. Values: `out_invoices`, `in_invoices`, `out_and_in_invoices` [`account` module] |
| `document_sequence_editable` | boolean |  | Can the document number be changed? [`account` module] |
| `set_to_review_documents` | boolean |  | Send new documents to review? [`account` module] |
| `account_discount_income_allocation_id` | integer |  | Account where sales discounts are recorded separately [`account` module] |
| `account_discount_expense_allocation_id` | integer |  | Account where purchase discounts are recorded separately [`account` module] |
| `restrictive_audit_trail` | boolean |  | Prevent deletion of posted entries? [`account` module] |
| `account_price_include` | varchar |  | Default for sales prices (tax_included: Tax included, tax_excluded: Tax excluded) [`account` module] |
| `price_difference_account_id` | integer |  | Price difference account [`account` module] |
| `inventory_period` | varchar |  | Frequency of the inventory valuation entry (manual: Manual, daily: Daily, monthly: Monthly) [`account` module] |
| `employee_properties_definition` | jsonb |  | Definition of the properties on employee records [`hr` module] |
| `contract_expiration_notice_period` | integer |  | How many days before the contract end should a reminder be sent? [`hr` module] |
| `work_permit_expiration_notice_period` | integer |  | How many days before the work permit end should a reminder be sent? [`hr` module] |
| `internal_transit_location_id` | integer |  | Location of goods in transit between companies and warehouses [`stock` module] |
| `stock_move_email_validation` | boolean |  | Send an email when a delivery is validated? [`stock` module] |
| `stock_mail_confirmation_template_id` | integer |  | Email template for the delivery confirmation [`stock` module] |
| `annual_inventory_month` | varchar |  | Month of the annual inventory count. Values: `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `10`, `11`, `12` [`stock` module] |
| `annual_inventory_day` | integer |  | Day of the annual inventory count [`stock` module] |
| `horizon_days` | integer |  | Number of days considered in replenishment [`stock` module] |
| `account_check_printing_layout` | varchar |  | Check layout [`account_check_printing` module] |
| `expense_journal_id` | integer |  | Expense journal [`hr_expense` module] |
| `project_time_mode_id` | integer |  | Unit of measure for project time [`hr_timesheet` module] |
| `timesheet_encode_uom_id` | integer |  | Unit used to enter timesheets [`hr_timesheet` module] |
| `internal_project_id` | integer |  | Internal project [`hr_timesheet` module] |
| `po_lock` | varchar |  | Confirmed purchase order (edit: Can be edited, lock: Locked) [`purchase` module] |
| `po_double_validation` | varchar |  | Purchase approval (one_step: One step, two_step: Two steps) [`purchase` module] |
| `po_double_validation_amount` | numeric |  | Amount above which a second approval is needed [`purchase` module] |
| `account_production_wip_account_id` | integer |  | Work in progress (WIP) account [`stock_account` module] |
| `account_production_wip_overhead_account_id` | integer |  | WIP overhead account [`stock_account` module] |
| `account_interco_clearing_journal_id` | integer |  | Inter-company clearing journal [`account_payment_interco` module] |
| `account_interco_payable_id` | integer |  | Inter-company payable account [`account_payment_interco` module] |
| `account_interco_receivable_id` | integer |  | Inter-company receivable account [`account_payment_interco` module] |
| `attendance_kiosk_mode` | varchar |  | How the attendance kiosk works. Values: `barcode`, `barcode_manual`, `manual` [`hr_attendance` module] |
| `attendance_kiosk_use_pin` | boolean |  | Ask for a PIN at the attendance kiosk? [`hr_attendance` module] |
| `auto_check_out` | boolean |  | Check out automatically? [`hr_attendance` module] |
| `auto_check_out_mode` | varchar |  | Automatic check-out method (tolerance: With tolerance, specific_time: At a set time) [`hr_attendance` module] |
| `absence_management` | boolean |  | Track absences? [`hr_attendance` module] |
| `attendance_validation` | varchar |  | Attendance approval. Values: `no_validation`, `manual_validation`, `tolerance_validation` [`hr_attendance` module] |
| `attendance_validation_tolerance` | double precision |  | Difference accepted without approval (hours) [`hr_attendance` module] |
| `subcontracting_location_id` | integer |  | Subcontracting stock location [`mrp_subcontracting` module] |
| `days_to_purchase` | integer |  | How many days in advance purchases are confirmed [`purchase_stock` module] |
| `portal_confirmation_sign` | boolean |  | Confirm quotations with an online signature? [`sale` module] |
| `portal_confirmation_pay` | boolean |  | Confirm quotations with an online payment? [`sale` module] |
| `quotation_validity_days` | integer |  | Quotation validity (days) [`sale` module] |
| `sale_discount_product_id` | integer |  | Product used for discounts [`sale` module] |
| `downpayment_account_id` | integer |  | Down payment account [`sale` module] |
| `sale_invoice_policy` | varchar |  | Default invoicing policy (order: Ordered quantity, delivery: Delivered quantity) [`sale` module] |
| `sale_automatic_invoice` | boolean |  | Create invoices automatically? [`sale` module] |
| `leave_timesheet_task_id` | integer |  | Task where time off is recorded [`project_timesheet_holidays` module] |
| `return_validity_days` | integer |  | Return period (days) [`sale_stock` module] |
| `security_lead` | integer |  | Sales safety lead time (days) [`sale_stock` module] |
| `lc_journal_id` | integer |  | Landed cost journal [`stock_landed_costs` module] |
| `alias_domain_id` | integer |  | Company's email domain [`mail` module] |
| `external_code` | varchar |  | External system code for payroll [`hr_work_entry` module] |
| `social_facebook` | varchar |  | Facebook address [`social_media` module] |
| `social_instagram` | varchar |  | Instagram address [`social_media` module] |
| `social_linkedin` | varchar |  | LinkedIn address [`social_media` module] |
| `social_youtube` | varchar |  | YouTube address [`social_media` module] |
| `social_twitter` | varchar |  | X address [`social_media` module] |
| `social_github` | varchar |  | GitHub address [`social_media` module] |
| `social_tiktok` | varchar |  | TikTok address [`social_media` module] |
| `social_discord` | varchar |  | Discord address [`social_media` module] |
| `email_primary_color` | varchar |  | Button text color in emails [`mail` module] |
| `email_secondary_color` | varchar |  | Button color in emails [`mail` module] |
| `lunch_minimum_threshold` | double precision |  | Overdraft allowed for lunch orders [`lunch` module] |
| `lunch_notify_message` | jsonb |  | Message sent when lunch arrives [translatable, `lunch` module] |
| `iap_enrich_auto_done` | boolean |  | Was the company information completed automatically? [`partner_autocomplete` module] |
| `snailmail_color` | boolean |  | Print posted letters in color? [`snailmail` module] |
| `snailmail_cover` | boolean |  | Add a cover page to posted letters? [`snailmail` module] |
| `snailmail_duplex` | boolean |  | Print posted letters on both sides? [`snailmail` module] |
| `pay_now_label` | jsonb |  | Text of the pay now button [translatable, `payment` module] |
| `pay_later_label` | jsonb |  | Text of the pay later button [translatable, `payment` module] |
| `sms_provider` | varchar |  | SMS provider (iap: Odoo, twilio: Twilio) [`sms_twilio` module] |
| `sms_twilio_account_sid` | varchar |  | Twilio account SID [`sms_twilio` module] |
| `sms_twilio_auth_token` | varchar |  | Twilio token (secret) [`sms_twilio` module] |
| `account_purchase_receipt_fiscal_position_id` | integer |  | Fiscal position used on purchase receipts [`account` module] |
| `autopost_bills` | boolean |  | Post recurring vendor bills automatically? [`account` module] |
| `hr_presence_control_login` | boolean |  | Detect employee presence from the Odoo session? [`hr` module] |
| `hr_presence_control_email` | boolean |  | Detect employee presence from sent emails? [`hr` module] |
| `hr_presence_control_email_amount` | integer |  | Number of emails needed to count an employee as present [`hr` module] |
| `hr_presence_control_ip` | boolean |  | Detect employee presence from the IP address? [`hr` module] |
| `hr_presence_control_ip_list` | varchar |  | IP addresses of the workplace [`hr` module] |
| `hr_presence_control_attendance` | boolean |  | Detect employee presence from attendance? [`hr` module] |
| `hr_presence_last_compute_date` | timestamp |  | Last time the presence status was computed [`hr_presence` module] |
| `stock_text_confirmation` | boolean |  | Send a text message on delivery? [`stock` module] |
| `stock_confirmation_type` | varchar |  | Type of the delivery message (sms: SMS) [`stock` module] |
| `stock_sms_confirmation_template_id` | integer |  | Delivery SMS template [`stock_sms` module] |
| `has_received_warning_stock_sms` | boolean |  | Was the SMS cost warning shown? [`stock_sms` module] |
| `account_check_printing_date_label` | boolean |  | Print the date label on checks? [`account_check_printing` module] |
| `account_check_printing_multi_stub` | boolean |  | Can the check stub span several pages? [`account_check_printing` module] |
| `account_check_printing_margin_top` | double precision |  | Top margin of the check [`account_check_printing` module] |
| `account_check_printing_margin_left` | double precision |  | Left margin of the check [`account_check_printing` module] |
| `account_check_printing_margin_right` | double precision |  | Right margin of the check [`account_check_printing` module] |
| `job_properties_definition` | jsonb |  | Definition of the properties on job positions [`hr_recruitment` module] |
| `applicant_properties_definition` | jsonb |  | Definition of the properties on applications [`hr_recruitment` module] |
| `withholding_tax_base_account_id` | integer |  | Account that tracks the withholding tax base [`l10n_account_withholding_tax` module] |
| `point_of_sale_use_ticket_qr_code` | boolean |  | Print a QR code for requesting an invoice on the receipt? [`point_of_sale` module] |
| `point_of_sale_ticket_unique_code` | boolean |  | Print a single-use code on the receipt? [`point_of_sale` module] |
| `point_of_sale_ticket_portal_url_display_mode` | varchar |  | Display on the receipt (qr_code: QR code, url: Address, qr_code_and_url: QR code and address) [`point_of_sale` module] |
| `point_of_sale_update_stock_quantities` | varchar |  | When is stock deducted for POS sales? (closing: When the session is closed, real: Immediately) [`pos_stock` module] |
| `attendance_barcode_source` | varchar |  | Badge reader (scanner: Scanner, front: Front camera, back: Back camera) [`hr_attendance` module] |
| `attendance_kiosk_delay` | integer |  | How long the message stays on the attendance kiosk (seconds) [`hr_attendance` module] |
| `attendance_kiosk_key` | varchar |  | Secret address key of the attendance kiosk [`hr_attendance` module] |
| `attendance_from_systray` | boolean |  | Allow checking in and out from the Odoo menu? [`hr_attendance` module] |
| `single_check_in` | boolean |  | Is only one check-in recorded per day? [`hr_attendance` module] |
| `auto_check_out_tolerance` | double precision |  | Waiting time before automatic check-out (hours) [`hr_attendance` module] |
| `auto_check_out_specific_time` | double precision |  | Automatic check-out time [`hr_attendance` module] |
| `attendance_work_entry_type_id` | integer |  | Work entry type where attendance time is recorded [`hr_attendance` module] |
| `attendance_device_tracking` | boolean |  | Record the device and location? [`hr_attendance` module] |
| `attendance_capture_check_in` | boolean |  | Take a photo at check-in? [`hr_attendance` module] |
| `attendance_break_management` | boolean |  | Ask for the break duration at check-out? [`hr_attendance` module] |
| `display_product_images_on_so` | boolean |  | Show product images on orders? [`sale` module] |
| `sale_onboarding_payment_method` | varchar |  | Payment method chosen during setup (digital_signature: Online signature, paypal: PayPal, stripe: Stripe, other: Other provider, manual: Manual) [`sale` module] |
| `show_sol_numbers` | boolean |  | Show numbers on order lines? [`sale` module] |
| `partnership_label` | jsonb |  | Name given to partners (such as member or reseller) [translatable, `partnership` module] |
| `allow_spontaneous_returns` | boolean |  | Can customers open a return from the portal? [`sale_stock` module] |
| `free_order_label` | jsonb |  | Button text on free orders [translatable, `website_sale` module] |
| `dropship_subcontractor_pick_type_id` | integer |  | Operation type for dropshipping to a subcontractor [`mrp_subcontracting_dropshipping` module] |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `currency_id` | integer |  | Currency |
| `email` | varchar |  | Email address |
| `phone` | varchar |  | Phone |
| `resource_calendar_id` | integer |  | Working schedule [`resource` module] |
| `tz` | varchar |  | Time zone [`resource` module] |
| `chart_template` | varchar |  | Chart of accounts template in use [`account` module] |
| `incoterm_id` | integer |  | Incoterm [`account` module] |
| `picking_policy` | varchar |  | Shipping policy (direct: As soon as possible, one: All at once) [`stock` module] |
| `attendance_based` | boolean |  | Computed from attendance? [`hr_attendance` module] |
| `prepayment_percent` | double precision |  | Prepayment rate (0.5 = 50 percent) [`sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `parent_id` | [`res_company`](#res_company) | Equals res_company.id |
| `external_report_layout_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `paperformat_id` | [`report_paperformat`](24-sistem.md#report_paperformat) | Equals report_paperformat.id |
| `nomenclature_id` | [`barcode_nomenclature`](08-urun.md#barcode_nomenclature) | Equals barcode_nomenclature.id |
| `transfer_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `default_cash_difference_income_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `default_cash_difference_expense_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_journal_suspense_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_journal_early_pay_discount_gain_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_journal_early_pay_discount_loss_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_sale_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `account_purchase_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `currency_exchange_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `income_currency_exchange_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `expense_currency_exchange_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `batch_payment_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `account_opening_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `account_default_pos_receivable_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `expense_accrual_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `revenue_accrual_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `automatic_entry_default_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `domestic_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `account_fiscal_country_id` | [`res_country`](#res_country) | Equals res_country.id |
| `tax_cash_basis_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `account_cash_basis_base_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_discount_income_allocation_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_discount_expense_allocation_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `price_difference_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `internal_transit_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `stock_mail_confirmation_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `expense_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `project_time_mode_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `timesheet_encode_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `internal_project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `account_production_wip_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_production_wip_overhead_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_interco_clearing_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `account_interco_payable_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_interco_receivable_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `subcontracting_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `sale_discount_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `downpayment_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `leave_timesheet_task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `lc_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `alias_domain_id` | [`mail_alias_domain`](21-mesajlasma.md#mail_alias_domain) | Equals mail_alias_domain.id |
| `account_purchase_receipt_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `stock_sms_confirmation_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `withholding_tax_base_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `attendance_work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `dropship_subcontractor_pick_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `currency_id` | [`res_currency`](#res_currency) | Equals res_currency.id |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | Equals account_incoterms.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## res_users

Users

> Odoo model `res.users`, added by the `base` module.

> The user's name and email are on the contact linked through `partner_id`. The table also holds the password hash (`password`) and the two-factor authentication key; do not query or export them.

> Odoo also shows `res.partner` fields on this model, but they are stored in `res_partner`, linked through `partner_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | User's contact record (name, email) |
| `login` | varchar |  | Login |
| `company_id` | integer |  | Default company |
| `signature` | text |  | Email signature |
| `action_id` | integer |  | Screen opened after login |
| `share` | boolean |  | Is a portal or external user? false means an internal user |
| `out_of_office_from` | timestamp |  | Start of the out-of-office period [`mail` module] |
| `out_of_office_to` | timestamp |  | End of the out-of-office period [`mail` module] |
| `out_of_office_message` | text |  | Out-of-office message [`mail` module] |
| `manual_im_status` | varchar |  | Manually chosen online status (away: Away, busy: Busy, offline: Offline) [`mail` module] |
| `primary_calendar_id` | integer |  | Primary calendar [`calendar` module] |
| `odoobot_state` | varchar |  | Step of the OdooBot introduction. Values: `not_initialized`, `onboarding_emoji`, `onboarding_attachement`, `onboarding_command`, `onboarding_ping`, `onboarding_canned`, `idle`, `disabled` [`mail_bot` module] |
| `sale_team_id` | integer |  | Sales team the user is a member of [`sales_team` module] |
| `oauth_provider_id` | integer |  | External identity provider (OAuth) [`auth_oauth` module] |
| `oauth_uid` | varchar |  | User identifier at the external identity provider [`auth_oauth` module] |
| `property_warehouse_id` | jsonb |  | Default warehouse [per company, `sale_stock` module] |
| `totp_last_counter` | integer |  | Counter of the last code used in two-factor authentication [`auth_totp` module] |
| `tour_enabled` | boolean |  | Show the guided tours? [`web_tour` module] |
| `microsoft_calendar_rtoken` | varchar |  | Microsoft refresh token (secret) [`microsoft_account` module] |
| `microsoft_calendar_token` | varchar |  | Microsoft access token (secret) [`microsoft_account` module] |
| `microsoft_calendar_token_validity` | timestamp |  | Expiry time of the Microsoft token [`microsoft_account` module] |
| `karma` | integer |  | Points the user has collected (gamification) [`gamification` module] |
| `rank_id` | integer |  | Rank based on points [`gamification` module] |
| `next_rank_id` | integer |  | Next rank [`gamification` module] |
| `last_lunch_location_id` | integer |  | Delivery place of the last lunch order [`lunch` module] |
| `odoobot_failed` | boolean |  | Did the user give a wrong answer in the OdooBot introduction? [`mail_bot` module] |
| `oauth_access_token` | varchar |  | External identity provider token (secret) [`auth_oauth` module] |
| `notification_type` | varchar |  | Notification method (email: Email, inbox: Odoo inbox) [`mail` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | Equals res_partner.id |
| `company_id` | [`res_company`](#res_company) | Equals res_company.id |
| `action_id` | [`ir_actions`](24-sistem.md#ir_actions) | Equals ir_actions.id |
| `primary_calendar_id` | [`calendar_calendar`](20-takvim.md#calendar_calendar) | Equals calendar_calendar.id |
| `sale_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `oauth_provider_id` | [`auth_oauth_provider`](24-sistem.md#auth_oauth_provider) | Equals auth_oauth_provider.id |
| `property_warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | The per-company value inside the jsonb equals stock_warehouse.id |
| `rank_id` | [`gamification_karma_rank`](30-oyunlastirma.md#gamification_karma_rank) | Equals gamification_karma_rank.id |
| `next_rank_id` | [`gamification_karma_rank`](30-oyunlastirma.md#gamification_karma_rank) | Equals gamification_karma_rank.id |
| `last_lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | Equals lunch_location.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## res_groups

Access groups

> Odoo model `res.groups`, added by the `base` module.

> The users' groups are in `res_groups_users_rel`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `comment` | jsonb |  | Description [translatable] |
| `api_key_duration` | double precision |  | Maximum duration of an API key (days) |
| `privilege_id` | integer |  | Privilege heading the group belongs to |
| `share` | boolean |  | For external users? |
| `lock_timeout` | integer |  | Session timeout [`auth_timeout` module] |
| `lock_timeout_inactivity` | integer |  | Inactivity timeout [`auth_timeout` module] |
| `lock_timeout_mfa` | boolean |  | Ask for two-factor authentication when the session expires? [`auth_timeout` module] |
| `lock_timeout_inactivity_mfa` | boolean |  | Ask for two-factor authentication after inactivity? [`auth_timeout` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `privilege_id` | [`res_groups_privilege`](#res_groups_privilege) | Equals res_groups_privilege.id |

## res_groups_privilege

Privilege headings of access groups

> Odoo model `res.groups.privilege`, added by the `base` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `placeholder` | jsonb |  | Text shown when no group is selected [translatable] |
| `description` | jsonb |  | Description [translatable] |
| `category_id` | integer |  | Category |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`ir_module_category`](24-sistem.md#ir_module_category) | Equals ir_module_category.id |

## res_users_settings

User interface preferences

> Odoo model `res.users.settings`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `channel_notifications` | varchar |  | Channel notifications. Values: `all`, `no_notif` [`mail` module] |
| `calendar_show_activities` | boolean |  | Show activities in the calendar? [`calendar` module] |
| `google_account_email` | varchar |  | Google account [`google_calendar` module] |
| `google_calendar_rtoken` | varchar |  | Google refresh token (secret) [`google_calendar` module] |
| `google_calendar_token` | varchar |  | Google access token (secret) [`google_calendar` module] |
| `google_calendar_token_validity` | timestamp |  | Expiry time of the Google token [`google_calendar` module] |
| `google_calendar_sync_token` | varchar |  | Point where the Google sync left off [`google_calendar` module] |
| `google_synchronization_stopped` | boolean |  | Was the Google sync stopped? [`google_calendar` module] |
| `microsoft_account_email` | varchar |  | Microsoft account [`microsoft_calendar` module] |
| `microsoft_calendar_sync_token` | varchar |  | Point where the Microsoft sync left off [`microsoft_calendar` module] |
| `microsoft_synchronization_stopped` | boolean |  | Was the Outlook sync stopped? [`microsoft_calendar` module] |
| `microsoft_last_sync_date` | timestamp |  | Last Outlook sync [`microsoft_calendar` module] |
| `livechat_username` | varchar |  | Name shown in live chat [`im_livechat` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | Equals res_users.id |

## res_users_log

User logins

> Odoo model `res.users.log`, added by the `base` module.

> The login time is in `create_date`, the user in `create_uid`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ip` | varchar |  | IP address [`hr_presence` module] |

## res_users_deletion

Account deletion requests

> Odoo model `res.users.deletion`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `state` | varchar |  | Status (todo: Pending, done: Deleted, fail: Could not be deleted) |
| `user_id` | integer |  | User (responsible) |
| `user_id_int` | integer |  | User's number; kept even if the user is deleted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | Equals res_users.id |

## res_device_log

Devices used to log in

> Odoo model `res.device.log`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User's number |
| `session_identifier` | varchar |  | Session identifier |
| `user_agent` | varchar |  | Browser information |
| `country` | varchar |  | Country |
| `first_activity` | timestamp |  | Time of the first activity |
| `last_activity` | timestamp |  | Time of the last activity |
| `revoked` | boolean |  | Was the session closed? |
| `ip_address` | varchar |  | IP address |
| `city` | varchar |  | City or district |

## res_role

Roles used in messaging

> Odoo model `res.role`, added by the `mail` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## res_country

Countries

> Odoo model `res.country`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar | 2 | Two-letter country code (Turkey: TR) |
| `address_format` | text |  | Address layout |
| `phone_code` | integer |  | Country calling code (Turkey: 90) |
| `name_position` | varchar |  | Position of the name in the address (before: Before the address, after: After) |
| `vat_label` | jsonb |  | Name of the tax ID in that country [translatable] |
| `state_required` | boolean |  | Is the state required? |
| `zip_applicability` | varchar |  | Is the ZIP code needed? (required: Required, optional: Optional, not_applicable: Not used) |
| `enforce_cities` | boolean |  | Must the city be picked from the list? [`base_address_extended` module] |
| `address_view_id` | integer |  | View used to enter addresses |
| `currency_id` | integer |  | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `address_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `currency_id` | [`res_currency`](#res_currency) | Equals res_currency.id |

## res_country_state

States and provinces

> Odoo model `res.country.state`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | State or province code |
| `country_id` | integer |  | Country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | Equals res_country.id |

## res_country_group

Country groups

> Odoo model `res.country.group`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Code |

## res_city

List of cities and districts

> Odoo model `res.city`, added by the `base_address_extended` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `zipcode` | varchar |  | ZIP code |
| `country_id` | integer |  | Country |
| `state_id` | integer |  | State / province |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | Equals res_country.id |
| `state_id` | [`res_country_state`](#res_country_state) | Equals res_country_state.id |

## res_currency

Currencies

> Odoo model `res.currency`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar | 3 | ISO code (e.g. TRY) |
| `iso_numeric` | integer |  | Numeric ISO code (TRY: 949) |
| `symbol` | varchar |  | Symbol |
| `decimal_places` | integer |  | Number of decimal places |
| `currency_unit_label` | jsonb |  | Name of the main unit [translatable] |
| `currency_subunit_label` | jsonb |  | Name of the subunit [translatable] |
| `full_name` | varchar |  | Full name |
| `rounding` | numeric |  | Rounding precision (e.g. 0.01) |
| `position` | varchar |  | Position (before: Before, after: After) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## res_currency_rate

Daily exchange rate records

> Odoo model `res.currency.rate`, added by the `base` module.

> `rate` is the equivalent of 1 unit of the company currency. If the company currency is TRY and 1 USD = 40 TL, `rate` is 0.025; use `1 / rate` for the TL value. There may not be a row for every day: the latest row before the requested date applies.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | date |  | Date from which the rate is valid |
| `rate` | numeric |  | Technical rate: value of 1 unit of the main currency in this currency |
| `company_id` | integer |  | Company; empty means all companies |
| `currency_id` | integer |  | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](#res_company) | Equals res_company.id |
| `currency_id` | [`res_currency`](#res_currency) | Equals res_currency.id |

## res_lang

Languages and number/date formats

> Odoo model `res.lang`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Language code (Turkish: tr_TR). Used as the key in translatable fields |
| `week_start` | varchar |  | First day of the week (1: Monday, 7: Sunday) |
| `iso_code` | varchar |  | Language code used in translation files |
| `url_code` | varchar |  | Language code used in web addresses |
| `direction` | varchar |  | Text direction (ltr: Left to right, rtl: Right to left) |
| `date_format` | varchar |  | Date format |
| `time_format` | varchar |  | Time format. Values: `%H:%M:%S`, `%I:%M:%S %p` |
| `grouping` | varchar |  | Digit grouping. Values: `[3,0]`, `[3,2,0]` |
| `decimal_point` | varchar |  | Decimal separator |
| `thousands_sep` | varchar |  | Thousands separator |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## decimal_precision

Decimal precision settings

> Odoo model `decimal.precision`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Usage (e.g. Product Price) |
| `digits` | integer |  | Number of decimal places |

## res_partner_grade

Partner and membership levels

> Odoo model `res.partner.grade`, added by the `partnership` module.

> In 19.0 the `partnership` module replaced the `membership` module of 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Level name [translatable] |
| `default_pricelist_id` | integer |  | Pricelist of the level |
| `partner_weight` | integer |  | Weight in lead assignment [`website_crm_partner_assign` module] |
| `is_published` | boolean |  | Published on the website? [`website_partnership` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_partnership` module] |
| `published_date` | timestamp |  | Time of publication [`website_partnership` module] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `default_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `company_id` | [`res_company`](#res_company) | Equals res_company.id |

## res_partner_activation

Partner activation statuses

> Odoo model `res.partner.activation`, added by the `website_crm_partner_assign` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## res_partner_tag

Reference tags on the website

> Odoo model `res.partner.tag`, added by the `website_customer` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `classname` | varchar |  | Color class of the tag |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## clearing_label

Name of the bank clearing number by country

> Odoo model `clearing.label`, added by the `base` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the number |
| `country_id` | integer |  | Country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | Equals res_country.id |

## l10n_tr_tax_office

Turkish tax offices

> Odoo model `l10n_tr.tax.office`, added by the `l10n_tr` module.

> Exists only if the `l10n_tr` module is installed.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Tax office name [translatable] |
| `code` | integer |  | Tax office code |
| `state_id` | integer |  | State / province |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `state_id` | [`res_country_state`](#res_country_state) | Equals res_country_state.id |
