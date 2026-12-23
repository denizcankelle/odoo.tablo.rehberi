# Çevrim İçi Ödeme Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`payment_transaction`](#payment_transaction) | Çevrim içi ödeme işlemleri | 29 |
| [`payment_provider`](#payment_provider) | Çevrim içi ödeme sağlayıcıları | 29 |
| [`payment_method`](#payment_method) | Ödeme yöntemleri (kart, havale gibi) | 11 |
| [`payment_token`](#payment_token) | Kayıtlı kartlar | 7 |
| [`payment_data`](#payment_data) | İşlenmeyi bekleyen ödeme bildirimleri | 4 |

## payment_transaction

Çevrim içi ödeme işlemleri

> Odoo modeli `payment.transaction`, `payment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference` | varchar |  | İşlem numarası |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `state` | varchar |  | Durum (draft: Taslak, pending: Bekliyor, authorized: Yetkilendirildi, done: Onaylandı, cancel: İptal, error: Hata) |
| `provider_reference` | varchar |  | Sağlayıcıdaki işlem numarası |
| `state_message` | text |  | Durum açıklaması |
| `last_state_change` | timestamp |  | Durumun son değiştiği zaman |
| `operation` | varchar |  | İşlem türü (online_redirect: Yönlendirmeli ödeme, online_direct: Doğrudan ödeme, online_token: Kayıtlı kartla ödeme, offline: Müşteri yokken kayıtlı kartla, validation: Kart doğrulama, refund: İade) |
| `token_id` | integer |  | Kayıtlı kart |
| `source_transaction_id` | integer |  | İade veya kısmi tahsilatın kaynak işlemi |
| `is_post_processed` | boolean |  | Sonraki işlemler yapıldı mı? |
| `tokenize` | boolean |  | Kart kaydedilsin mi? |
| `landing_route` | varchar |  | Ödeme sonrası açılan sayfa |
| `partner_email` | varchar |  | Müşterinin e-postası |
| `partner_address` | varchar |  | Müşterinin adresi |
| `partner_zip` | varchar |  | Posta kodu |
| `partner_city` | varchar |  | Şehir |
| `partner_state_id` | integer |  | İl |
| `partner_country_id` | integer |  | Ülke |
| `payment_id` | integer |  | Oluşan ödeme kaydı [`account_payment` modülü] |
| `partner_lang` | varchar |  | Müşterinin dili |
| `provider_id` | integer |  | Ödeme sağlayıcısı |
| `payment_method_id` | integer |  | Ödeme yöntemi |
| `amount` | numeric |  | Tutar |
| `currency_id` | integer |  | Para birimi |
| `is_live` | boolean |  | Gerçek ortam mı? false ise deneme |
| `partner_name` | varchar |  | Kişinin adı |
| `partner_phone` | varchar |  | Kişinin telefonu |
| `pos_order_id` | integer |  | Satış noktası siparişi [`pos_online_payment` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `reference`, `partner_id`, `state`, `provider_id`, `payment_method_id`, `amount`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `token_id` | [`payment_token`](#payment_token) | `payment_token.id` alanına eşit |
| `source_transaction_id` | [`payment_transaction`](#payment_transaction) | `payment_transaction.id` alanına eşit |
| `partner_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
| `partner_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | `account_payment.id` alanına eşit |
| `provider_id` | [`payment_provider`](#payment_provider) | `payment_provider.id` alanına eşit |
| `payment_method_id` | [`payment_method`](#payment_method) | `payment_method.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_invoice_transaction_rel`](25-iliski-tablolari.md#account_invoice_transaction_rel) (`transaction_id`, `invoice_id` → [`account_move`](02-muhasebe.md#account_move)); [`sale_order_transaction_rel`](25-iliski-tablolari.md#sale_order_transaction_rel) (`transaction_id`, `sale_order_id` → [`sale_order`](05-satis.md#sale_order))

## payment_provider

Çevrim içi ödeme sağlayıcıları

> Odoo modeli `payment.provider`, `payment` modülüyle gelir.

> Tabloda sağlayıcıların gizli anahtarları da sütun olarak bulunur; bu rehberde yazılmadı. Tabloyu `SELECT *` ile okumayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Sağlayıcının teknik kodu |
| `allow_tokenization` | boolean |  | Kart kaydına izin var mı? |
| `allow_express_checkout` | boolean |  | Hızlı ödemeye izin var mı? |
| `capture_manually` | boolean |  | Tahsilat elle mi onaylanır? |
| `maximum_amount` | numeric |  | En yüksek ödeme tutarı |
| `minimum_amount` | numeric |  | En düşük ödeme tutarı |
| `custom_mode` | varchar |  | Özel yöntem (wire_transfer: Havale, cash_on_delivery: Kapıda ödeme, on_site: Mağazada, pay_on_invoice: Faturayla) [`payment_custom` modülü] |
| `pre_msg` | jsonb |  | Ödeme öncesi mesaj [çevrilebilir] |
| `pending_msg` | jsonb |  | Bekleyen ödeme mesajı [çevrilebilir] |
| `done_msg` | jsonb |  | Başarılı ödeme mesajı [çevrilebilir] |
| `cancel_msg` | jsonb |  | İptal mesajı [çevrilebilir] |
| `auth_msg` | jsonb |  | Yetkilendirme mesajı [çevrilebilir] |
| `redirect_form_view_id` | integer |  | Yönlendirme formu şablonu |
| `inline_form_view_id` | integer |  | Sayfa içi ödeme formu şablonu |
| `token_inline_form_view_id` | integer |  | Kayıtlı kart formu şablonu |
| `express_checkout_form_view_id` | integer |  | Hızlı ödeme formu şablonu |
| `iyzico_key_id` | varchar |  | iyzico API anahtarı (gizli) [`payment_iyzico` modülü] |
| `iyzico_key_secret` | varchar |  | iyzico gizli anahtarı (sorgulamayın) [`payment_iyzico` modülü] |
| `so_reference_type` | varchar |  | Havale açıklaması (so_name: Belge numarası, partner: Müşteri numarası) [`sale` modülü] |
| `is_live` | boolean |  | Gerçek ortam mı? false ise deneme |
| `module_id` | integer |  | Modül |
| `qr_code` | boolean |  | QR kod [`payment_custom` modülü] |
| `partner_bank_id` | integer |  | Banka hesabı [`payment_custom` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_payment` modülü] |

**Boş olamaz:** `name`, `code`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `redirect_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `inline_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `token_inline_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `express_checkout_form_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `module_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | `ir_module_module.id` alanına eşit |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`payment_currency_rel`](25-iliski-tablolari.md#payment_currency_rel) (`payment_provider_id`, `currency_id` → [`res_currency`](01-kisi-sirket-kullanici.md#res_currency)); [`payment_country_rel`](25-iliski-tablolari.md#payment_country_rel) (`payment_id`, `country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country)); [`payment_provider_product_pricelist_rel`](25-iliski-tablolari.md#payment_provider_product_pricelist_rel) (`payment_provider_id`, `product_pricelist_id` → [`product_pricelist`](08-urun.md#product_pricelist))

## payment_method

Ödeme yöntemleri (kart, havale gibi)

> Odoo modeli `payment.method`, `payment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Teknik kod |
| `primary_payment_method_id` | integer |  | Ana ödeme yöntemi (ör. kart markası için kart) |
| `support_tokenization` | boolean |  | Kart kaydını destekliyor mu? |
| `support_express_checkout` | boolean |  | Hızlı ödemeyi destekliyor mu? |
| `support_manual_capture` | varchar |  | Elle tahsilat onayı (none: Yok, full_only: Yalnızca tamamı, partial: Kısmi de olur) |
| `support_refund` | varchar |  | İade desteği (none: Yok, full_only: Yalnızca tamamı, partial: Kısmi de olur) |
| `allow_amount_selection` | boolean |  | Müşteri tutarı seçebilir mi? |
| `provider_id` | integer |  | Ödeme sağlayıcısı |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `code`, `support_manual_capture`, `support_refund`, `provider_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `primary_payment_method_id` | [`payment_method`](#payment_method) | `payment_method.id` alanına eşit |
| `provider_id` | [`payment_provider`](#payment_provider) | `payment_provider.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`payment_method_res_country_rel`](25-iliski-tablolari.md#payment_method_res_country_rel) (`payment_method_id`, `res_country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country)); [`payment_method_res_currency_rel`](25-iliski-tablolari.md#payment_method_res_currency_rel) (`payment_method_id`, `res_currency_id` → [`res_currency`](01-kisi-sirket-kullanici.md#res_currency))

## payment_token

Kayıtlı kartlar

> Odoo modeli `payment.token`, `payment` modülüyle gelir.

> Kart numarası tutulmaz; yalnızca sağlayıcının verdiği anahtar vardır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `payment_details` | varchar |  | Kartın gösterilen kısmı (ör. son 4 hane) |
| `provider_ref` | varchar |  | Sağlayıcıdaki anahtar |
| `provider_id` | integer |  | Ödeme sağlayıcısı |
| `payment_method_id` | integer |  | Ödeme yöntemi |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `partner_id`, `provider_ref`, `provider_id`, `payment_method_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `provider_id` | [`payment_provider`](#payment_provider) | `payment_provider.id` alanına eşit |
| `payment_method_id` | [`payment_method`](#payment_method) | `payment_method.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## payment_data

İşlenmeyi bekleyen ödeme bildirimleri

> Odoo modeli `payment.data`, `payment` modülüyle gelir.

> 20.0'da geldi.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `errored` | boolean |  | Hata aldı mı? |
| `error_traceback` | text |  | Hata ayrıntısı |
| `transaction_id` | integer |  | Ödeme işlemi |
| `payload` | jsonb |  | İşlenecek veri |

**Boş olamaz:** `transaction_id`, `payload`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `transaction_id` | [`payment_transaction`](#payment_transaction) | `payment_transaction.id` alanına eşit |
