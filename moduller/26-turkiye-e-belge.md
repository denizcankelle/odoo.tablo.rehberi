# Türkiye e-Belge (18.0 ve 19.0) Modülü

[← Ana sayfa](../README.md) · 4 tablo

Odoo'nun Nilvera üzerinden e-Fatura, e-Arşiv ve e-İrsaliye gönderen modüllerinin tabloları. Bu modüllerin fatura, cari ve transfer tablolarına eklediği sütunlar [Türkiye sayfasındadır](../odoo/turkiye.md).

| Tablo | Açıklama | Alan |
|---|---|---|
| [`l10n_tr_nilvera_alias`](#l10n_tr_nilvera_alias) | Müşterilerin e-Fatura posta kutusu etiketleri | 2 |
| [`l10n_tr_nilvera_trailer_plate`](#l10n_tr_nilvera_trailer_plate) | e-İrsaliyede kullanılan araç ve dorse plakaları | 2 |
| [`l10n_tr_nilvera_einvoice_extended_account_tax_code`](#l10n_tr_nilvera_einvoice_extended_account_tax_code) | GİB tevkifat ve istisna kodları | 4 |
| [`l10n_tr_nilvera_einvoice_extended_tax_office`](#l10n_tr_nilvera_einvoice_extended_tax_office) | Vergi daireleri (20.0'da yerini `l10n_tr_tax_office` aldı) | 3 |

## l10n_tr_nilvera_alias

Müşterilerin e-Fatura posta kutusu etiketleri

> Yalnızca 18.0 ve 19.0'da vardır; 20.0 Community kaynak kodunda bulunmaz. Odoo modeli `l10n_tr.nilvera.alias`, `l10n_tr_nilvera` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Etiket (ör. urn:mail:... biçiminde) |
| `partner_id` | integer |  | Müşteri |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## l10n_tr_nilvera_trailer_plate

e-İrsaliyede kullanılan araç ve dorse plakaları

> Yalnızca 18.0 ve 19.0'da vardır; 20.0 Community kaynak kodunda bulunmaz. Odoo modeli `l10n_tr.nilvera.trailer.plate`, `l10n_tr_nilvera_edispatch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Plaka |
| `plate_number_type` | varchar |  | Plaka türü (vehicle: Araç, trailer: Dorse) |

## l10n_tr_nilvera_einvoice_extended_account_tax_code

GİB tevkifat ve istisna kodları

> Yalnızca 18.0 ve 19.0'da vardır; 20.0 Community kaynak kodunda bulunmaz. Odoo modeli `l10n_tr_nilvera_einvoice_extended.account.tax.code`, `l10n_tr_nilvera_einvoice_extended` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Kodun açıklaması |
| `code` | integer |  | Kod |
| `percentage` | double precision |  | Oran |
| `code_type` | varchar |  | Kod türü (withholding: Tevkifat, exception: İstisna, export_exception: İhracat istisnası, export_registration: İhraç kaydı) |

## l10n_tr_nilvera_einvoice_extended_tax_office

Vergi daireleri (20.0'da yerini `l10n_tr_tax_office` aldı)

> Yalnızca 18.0 ve 19.0'da vardır; 20.0 Community kaynak kodunda bulunmaz. Odoo modeli `l10n_tr_nilvera_einvoice_extended.tax.office`, `l10n_tr_nilvera_einvoice_extended` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Vergi dairesinin adı |
| `code` | integer |  | Vergi dairesinin kodu |
| `state_id` | integer |  | İl |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
