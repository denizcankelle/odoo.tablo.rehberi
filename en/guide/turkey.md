# Turkey-Specific Information

[← Home](../README.md) · [Türkçe](../../odoo/turkiye.md)

In Turkey, invoices and delivery notes are exchanged electronically through the Turkish Revenue Administration: e-Fatura (e-invoice, between registered companies), e-Arşiv (e-archive invoice, for everyone else) and e-İrsaliye (e-delivery note). VAT is called KDV, and VAT withholding (tevkifat) means that the buyer pays part of the VAT directly to the tax office.

## What is in which version?

| Module | 18.0 | 19.0 | 20.0 |
|---|---|---|---|
| `l10n_tr`: chart of accounts, VAT and VAT withholding definitions | Yes | Yes | Yes |
| `l10n_tr_nilvera`: connection to Nilvera, an e-invoice service provider | Yes | Yes | No |
| `l10n_tr_nilvera_einvoice`: e-invoice and e-archive invoice | Yes | Yes | No |
| `l10n_tr_nilvera_einvoice_extended`: VAT withholding, exemption, export | Yes | Yes | No |
| `l10n_tr_nilvera_edispatch`: e-delivery note | Yes | Yes | No |
| `l10n_tr_gib_invoice_scenarios`: commercial invoices and returns | No | Yes | No |

The table reflects the branches of the Community source repository as of 23 December 2026. The Nilvera modules are not in the 20.0 branch. Check your own system to see which module is used for e-documents in 20.0 and which columns it has:

```sql
SELECT name, state FROM ir_module_module WHERE name LIKE 'l10n_tr%' ORDER BY name;
```

E-document add-ons from other companies are also used in old and new versions; their columns are different.

## Tax number and tax office

- The tax number (VKN, 10 digits) or national ID number (TCKN, 11 digits) is in `res_partner.vat`. It may start with `TR`; when comparing, keep only the digits with `regexp_replace(vat, '[^0-9]', '', 'g')`.
- In 20.0 the tax office is linked to [`l10n_tr_tax_office`](../modules/01-kisi-sirket-kullanici.md#l10n_tr_tax_office) through `res_partner.l10n_tr_tax_office_id`. In 18.0 and 19.0 the same field points to [`l10n_tr_nilvera_einvoice_extended_tax_office`](../modules/26-turkiye-e-belge.md#l10n_tr_nilvera_einvoice_extended_tax_office) and exists only if that module is installed.
- The company's own number is on its contact record as well: `res_company.partner_id`.

## VAT and VAT withholding

VAT rates are in [`account_tax`](../modules/02-muhasebe.md#account_tax) (`amount = 20` means 20 percent). The withholding taxes of the `l10n_tr` module are groups (`amount_type = 'group'`): they apply VAT together with a withholding tax that has a negative rate. The child taxes are in [`account_tax_filiation_rel`](../modules/25-iliski-tablolari.md#account_tax_filiation_rel).

The taxes of an invoice line are in [`account_move_line_account_tax_rel`](../modules/25-iliski-tablolari.md#account_move_line_account_tax_rel), while the tax amount is on the tax line of the document (the row with `tax_line_id` set). Base and amount by tax:

```sql
SELECT COALESCE(v.name ->> 'tr_TR', v.name ->> 'en_US') AS tax, m.move_type,
       SUM(l.tax_base_amount) AS base_amount, SUM(l.balance) AS tax_amount
FROM account_move_line l
JOIN account_move m ON m.id = l.move_id
JOIN account_tax v ON v.id = l.tax_line_id
WHERE l.parent_state = 'posted' AND l.company_id = 1
  AND l.date BETWEEN DATE '2026-06-01' AND DATE '2026-06-30'
GROUP BY v.id, v.name, m.move_type
ORDER BY m.move_type, tax;
```

## Checks and promissory notes

The Community edition has no table for a portfolio of checks and promissory notes in the Turkish sense (due dates, endorsement, sending for collection). `account_payment.check_number` is only the number of a printed payment check.

## 18.0 and 19.0: columns added by the Nilvera modules

Their own tables are on [a separate module page](../modules/26-turkiye-e-belge.md). The columns below exist only if the related module is installed.

### `account_move`

| Column | Type | Description |
|---|---|---|
| `l10n_tr_nilvera_uuid` | varchar | ETTN of the document (its unique identifier) |
| `l10n_tr_nilvera_send_status` | varchar | Sending status (see below) |
| `l10n_tr_gib_invoice_scenario` | varchar | Scenario: `TEMELFATURA` (basic invoice), `KAMU` (public sector), in 19.0 also `TICARIFATURA` (commercial invoice, can be rejected by the buyer) |
| `l10n_tr_gib_invoice_type` | varchar | Invoice type: `SATIS` (sale), `TEVKIFAT` (VAT withholding), `IHRACKAYITLI` (export registered), `ISTISNA` (exemption), in 19.0 also `IADE` (return), `TEVKIFATIADE` (return with VAT withholding) |
| `l10n_tr_is_export_invoice` | boolean | Is it an export invoice? |
| `l10n_tr_shipping_type` | varchar | Mode of transport for exports (1: Sea, 2: Rail, 3: Road, 4: Air, 5: Post) |
| `l10n_tr_exemption_code_id` | integer | Exemption code |
| `l10n_tr_original_invoice_date` | date | Date of the returned invoice (19.0) |

Values of `l10n_tr_nilvera_send_status`:

| Code | Meaning |
|---|---|
| `not_sent` | Not sent |
| `sent` | Sent, waiting for a response |
| `waiting` | Waiting |
| `succeed` | Successful |
| `error` | Error |
| `unknown` | Unknown |
| `commercial_approved` | Commercial invoice accepted (19.0) |
| `commercial_answered_automatically` | Commercial invoice accepted automatically (19.0) |
| `commercial_rejected` | Commercial invoice rejected (19.0) |

### Other tables

| Table | Column | Type | Description |
|---|---|---|---|
| `account_move_line` | `l10n_tr_ctsp_number` | varchar | Customs tariff (HS/CN) number |
| `account_tax` | `l10n_tr_tax_withholding_code_id` | integer | VAT withholding code |
| `account_journal` | `is_nilvera_journal` | boolean | Is it the journal for incoming e-invoices? |
| `product_product` | `l10n_tr_ctsp_number` | varchar | Customs tariff (HS/CN) number |
| `res_partner` | `l10n_tr_nilvera_customer_status` | varchar | Taxpayer status (not_checked: Not checked, einvoice: e-invoice user, earchive: e-archive) |
| `res_partner` | `l10n_tr_nilvera_customer_alias_id` | integer | Selected e-invoice mailbox |
| `res_company` | `l10n_tr_nilvera_purchase_journal_id` | integer | Journal for incoming invoices |
| `stock_picking` | `l10n_tr_nilvera_dispatch_type` | varchar | Delivery note type (SEVK: Dispatch, MATBUDAN: From a pre-printed form) |
| `stock_picking` | `l10n_tr_nilvera_dispatch_state` | varchar | e-delivery note status (to_send: To send, sent: Sent) |
| `stock_picking` | `l10n_tr_nilvera_carrier_id` | integer | Carrier company |
| `stock_picking` | `l10n_tr_vehicle_plate` | integer | Vehicle plate |
| `stock_picking` | `l10n_tr_nilvera_delivery_printed_number` | varchar | Number of the pre-printed delivery note |
| `stock_picking` | `l10n_tr_nilvera_delivery_date` | date | Date of the pre-printed delivery note |

`res_company` also holds the Nilvera API key (`l10n_tr_nilvera_api_key`); do not query it.
