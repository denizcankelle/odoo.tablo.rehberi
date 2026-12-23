# Turkey e-Documents (18.0 and 19.0)

[← Home](../README.md) · [Türkçe](../../moduller/26-turkiye-e-belge.md) · 4 tables

| Table | Description |
|---|---|
| [`l10n_tr_nilvera_alias`](#l10n_tr_nilvera_alias) | Customers' e-invoice (e-Fatura) mailbox labels |
| [`l10n_tr_nilvera_trailer_plate`](#l10n_tr_nilvera_trailer_plate) | Vehicle and trailer plates used in e-delivery notes ("e-İrsaliye") |
| [`l10n_tr_nilvera_einvoice_extended_account_tax_code`](#l10n_tr_nilvera_einvoice_extended_account_tax_code) | VAT withholding and exemption codes of the Turkish Revenue Administration |
| [`l10n_tr_nilvera_einvoice_extended_tax_office`](#l10n_tr_nilvera_einvoice_extended_tax_office) | Tax offices (replaced by `l10n_tr_tax_office` in 20.0) |

## l10n_tr_nilvera_alias

Customers' e-invoice (e-Fatura) mailbox labels

> Exists only in 18.0 and 19.0; not in the 20.0 Community source code. Odoo model `l10n_tr.nilvera.alias`, added by the `l10n_tr_nilvera` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Label (e.g. in the form urn:mail:...) |
| `partner_id` | integer |  | Customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## l10n_tr_nilvera_trailer_plate

Vehicle and trailer plates used in e-delivery notes ("e-İrsaliye")

> Exists only in 18.0 and 19.0; not in the 20.0 Community source code. Odoo model `l10n_tr.nilvera.trailer.plate`, added by the `l10n_tr_nilvera_edispatch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | License plate |
| `plate_number_type` | varchar |  | Plate type (vehicle: Vehicle, trailer: Trailer) |

## l10n_tr_nilvera_einvoice_extended_account_tax_code

VAT withholding and exemption codes of the Turkish Revenue Administration

> Exists only in 18.0 and 19.0; not in the 20.0 Community source code. Odoo model `l10n_tr_nilvera_einvoice_extended.account.tax.code`, added by the `l10n_tr_nilvera_einvoice_extended` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Description of the code |
| `code` | integer |  | Code |
| `percentage` | double precision |  | Rate |
| `code_type` | varchar |  | Code type (withholding: VAT withholding, exception: Exemption, export_exception: Export exemption, export_registration: Export registration) |

## l10n_tr_nilvera_einvoice_extended_tax_office

Tax offices (replaced by `l10n_tr_tax_office` in 20.0)

> Exists only in 18.0 and 19.0; not in the 20.0 Community source code. Odoo model `l10n_tr_nilvera_einvoice_extended.tax.office`, added by the `l10n_tr_nilvera_einvoice_extended` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Tax office name |
| `code` | integer |  | Tax office code |
| `state_id` | integer |  | State / province |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
