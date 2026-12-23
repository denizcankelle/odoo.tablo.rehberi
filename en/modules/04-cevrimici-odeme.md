# Online Payments

[← Home](../README.md) · [Türkçe](../../moduller/04-cevrimici-odeme.md) · 5 tables

| Table | Description |
|---|---|
| [`payment_transaction`](#payment_transaction) | Online payment transactions |
| [`payment_provider`](#payment_provider) | Online payment providers |
| [`payment_method`](#payment_method) | Payment methods (such as card or wire transfer) |
| [`payment_token`](#payment_token) | Saved cards |
| [`payment_data`](#payment_data) | Payment notifications waiting to be processed |

## payment_transaction

Online payment transactions

> Odoo model `payment.transaction`, added by the `payment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference` | varchar |  | Transaction reference |
| `partner_id` | integer |  | Contact or company |
| `state` | varchar |  | Status (draft: Draft, pending: Pending, authorized: Authorized, done: Confirmed, cancel: Cancelled, error: Error) |
| `provider_reference` | varchar |  | Transaction reference at the provider |
| `state_message` | text |  | Status message |
| `last_state_change` | timestamp |  | Time of the last status change |
| `operation` | varchar |  | Operation type (online_redirect: Payment with redirection, online_direct: Direct payment, online_token: Payment by saved card, offline: By saved card without the customer, validation: Card validation, refund: Refund) |
| `token_id` | integer |  | Saved card |
| `source_transaction_id` | integer |  | Source transaction of the refund or partial capture |
| `is_post_processed` | boolean |  | Was the post-processing done? |
| `tokenize` | boolean |  | Save the card? |
| `landing_route` | varchar |  | Page opened after the payment |
| `partner_email` | varchar |  | Customer's email |
| `partner_address` | varchar |  | Customer's address |
| `partner_zip` | varchar |  | ZIP code |
| `partner_city` | varchar |  | City |
| `partner_state_id` | integer |  | State / province |
| `partner_country_id` | integer |  | Country |
| `payment_id` | integer |  | Resulting payment record [`account_payment` module] |
| `partner_lang` | varchar |  | Customer's language |
| `provider_id` | integer |  | Payment provider |
| `payment_method_id` | integer |  | Payment method |
| `amount` | numeric |  | Amount |
| `currency_id` | integer |  | Currency |
| `is_live` | boolean |  | Is it the live environment? false means test |
| `partner_name` | varchar |  | Contact's name |
| `partner_phone` | varchar |  | Contact's phone |
| `pos_order_id` | integer |  | Point of sale order [`pos_online_payment` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `token_id` | [`payment_token`](#payment_token) | Equals payment_token.id |
| `source_transaction_id` | [`payment_transaction`](#payment_transaction) | Equals payment_transaction.id |
| `partner_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
| `partner_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | Equals account_payment.id |
| `provider_id` | [`payment_provider`](#payment_provider) | Equals payment_provider.id |
| `payment_method_id` | [`payment_method`](#payment_method) | Equals payment_method.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## payment_provider

Online payment providers

> Odoo model `payment.provider`, added by the `payment` module.

> The table also contains the providers' secret keys as columns; they are not listed in this guide. Do not read the table with `SELECT *`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Technical code of the provider |
| `allow_tokenization` | boolean |  | Is saving cards allowed? |
| `allow_express_checkout` | boolean |  | Is express checkout allowed? |
| `capture_manually` | boolean |  | Is the capture confirmed manually? |
| `maximum_amount` | numeric |  | Maximum payment amount |
| `minimum_amount` | numeric |  | Minimum payment amount |
| `custom_mode` | varchar |  | Custom method (wire_transfer: Wire transfer, cash_on_delivery: Cash on delivery, on_site: On site, pay_on_invoice: On invoice) [`payment_custom` module] |
| `pre_msg` | jsonb |  | Message shown before payment [translatable] |
| `pending_msg` | jsonb |  | Pending payment message [translatable] |
| `done_msg` | jsonb |  | Successful payment message [translatable] |
| `cancel_msg` | jsonb |  | Cancellation message [translatable] |
| `auth_msg` | jsonb |  | Authorization message [translatable] |
| `redirect_form_view_id` | integer |  | Template of the redirect form |
| `inline_form_view_id` | integer |  | Template of the inline payment form |
| `token_inline_form_view_id` | integer |  | Template of the saved card form |
| `express_checkout_form_view_id` | integer |  | Template of the express checkout form |
| `iyzico_key_id` | varchar |  | iyzico API key (secret) [`payment_iyzico` module] |
| `iyzico_key_secret` | varchar |  | iyzico secret key (do not query) [`payment_iyzico` module] |
| `so_reference_type` | varchar |  | Wire transfer reference (so_name: Document number, partner: Customer number) [`sale` module] |
| `is_live` | boolean |  | Is it the live environment? false means test |
| `module_id` | integer |  | Module |
| `qr_code` | boolean |  | QR code [`payment_custom` module] |
| `partner_bank_id` | integer |  | Bank account [`payment_custom` module] |
| `is_published` | boolean |  | Published on the website? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `website_id` | integer |  | Website where it applies; empty means all [`website_payment` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `redirect_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `inline_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `token_inline_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `express_checkout_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `module_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | Equals ir_module_module.id |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## payment_method

Payment methods (such as card or wire transfer)

> Odoo model `payment.method`, added by the `payment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Technical code |
| `primary_payment_method_id` | integer |  | Primary payment method (e.g. card, for a card brand) |
| `support_tokenization` | boolean |  | Does it support saving cards? |
| `support_express_checkout` | boolean |  | Does it support express checkout? |
| `support_manual_capture` | varchar |  | Manual capture (none: None, full_only: Full only, partial: Partial as well) |
| `support_refund` | varchar |  | Refund support (none: None, full_only: Full only, partial: Partial as well) |
| `allow_amount_selection` | boolean |  | Can the customer choose the amount? |
| `provider_id` | integer |  | Payment provider |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `primary_payment_method_id` | [`payment_method`](#payment_method) | Equals payment_method.id |
| `provider_id` | [`payment_provider`](#payment_provider) | Equals payment_provider.id |

## payment_token

Saved cards

> Odoo model `payment.token`, added by the `payment` module.

> Card numbers are not stored; only the token issued by the provider is.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `payment_details` | varchar |  | Visible part of the card (e.g. last 4 digits) |
| `provider_ref` | varchar |  | Token at the provider |
| `provider_id` | integer |  | Payment provider |
| `payment_method_id` | integer |  | Payment method |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `provider_id` | [`payment_provider`](#payment_provider) | Equals payment_provider.id |
| `payment_method_id` | [`payment_method`](#payment_method) | Equals payment_method.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## payment_data

Payment notifications waiting to be processed

> Odoo model `payment.data`, added by the `payment` module.

> New in 20.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `errored` | boolean |  | Did it fail? |
| `error_traceback` | text |  | Error details |
| `transaction_id` | integer |  | Payment transaction |
| `payload` | jsonb |  | Data to process |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transaction_id` | [`payment_transaction`](#payment_transaction) | Equals payment_transaction.id |
