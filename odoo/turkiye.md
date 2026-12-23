# Türkiye'ye Özel Bilgiler

[← Ana sayfa](../README.md)

## Hangi sürümde ne var?

| Modül | 18.0 | 19.0 | 20.0 |
|---|---|---|---|
| `l10n_tr`: hesap planı, KDV ve tevkifat tanımları | Var | Var | Var |
| `l10n_tr_nilvera`: Nilvera bağlantısı | Var | Var | Yok |
| `l10n_tr_nilvera_einvoice`: e-Fatura ve e-Arşiv | Var | Var | Yok |
| `l10n_tr_nilvera_einvoice_extended`: tevkifat, istisna, ihracat | Var | Var | Yok |
| `l10n_tr_nilvera_edispatch`: e-İrsaliye | Var | Var | Yok |
| `l10n_tr_gib_invoice_scenarios`: ticari fatura ve iade | Yok | Var | Yok |

Tablo, Community kaynak deposunun 23.12.2026 tarihli dallarına göredir. Nilvera modülleri 20.0 dalında bulunmuyor. 20.0'da e-belge için hangi modülün kullanıldığını ve sütunlarını kendi sisteminizden kontrol edin:

```sql
SELECT name, state FROM ir_module_module WHERE name LIKE 'l10n_tr%' ORDER BY name;
```

Eski ve yeni sürümlerde başka firmaların e-belge eklentileri de kullanılır; onların sütunları farklıdır.

## Vergi numarası ve vergi dairesi

- Vergi numarası veya T.C. kimlik numarası `res_partner.vat` alanındadır. Başında `TR` olabilir; karşılaştırırken `regexp_replace(vat, '[^0-9]', '', 'g')` ile yalnızca rakamları alın.
- Vergi dairesi 20.0'da `res_partner.l10n_tr_tax_office_id` ile [`l10n_tr_tax_office`](../moduller/01-kisi-sirket-kullanici.md#l10n_tr_tax_office) tablosuna bağlıdır. 18.0 ve 19.0'da aynı alan [`l10n_tr_nilvera_einvoice_extended_tax_office`](../moduller/26-turkiye-e-belge.md#l10n_tr_nilvera_einvoice_extended_tax_office) tablosunu gösterir ve yalnızca o modül kuruluysa bulunur.
- Şirketin kendi numarası da cari karttadır: `res_company.partner_id`.

## KDV ve tevkifat

KDV oranları [`account_tax`](../moduller/02-muhasebe.md#account_tax) tablosundadır (`amount = 20` yüzde 20'dir). `l10n_tr` modülünün tevkifatlı vergileri birer gruptur (`amount_type = 'group'`): KDV ile eksi oranlı tevkifatı birlikte uygular. Alt vergiler [`account_tax_filiation_rel`](../moduller/25-iliski-tablolari.md#account_tax_filiation_rel) tablosundadır.

Fatura satırının vergileri [`account_move_line_account_tax_rel`](../moduller/25-iliski-tablolari.md#account_move_line_account_tax_rel) tablosunda, verginin tutarı ise belgenin vergi satırındadır (`tax_line_id` dolu olan satır). Vergi bazında matrah ve tutar:

```sql
SELECT COALESCE(v.name ->> 'tr_TR', v.name ->> 'en_US') AS vergi, m.move_type,
       SUM(l.tax_base_amount) AS matrah, SUM(l.balance) AS vergi_tutari
FROM account_move_line l
JOIN account_move m ON m.id = l.move_id
JOIN account_tax v ON v.id = l.tax_line_id
WHERE l.parent_state = 'posted' AND l.company_id = 1
  AND l.date BETWEEN DATE '2026-06-01' AND DATE '2026-06-30'
GROUP BY v.id, v.name, m.move_type
ORDER BY m.move_type, vergi;
```

## Çek ve senet

Community sürümünde Türkiye'deki anlamıyla çek ve senet portföyü (vade, ciro, tahsile verme) için tablo yoktur. `account_payment.check_number` yalnızca basılan ödeme çekinin numarasıdır.

## 18.0 ve 19.0: Nilvera modüllerinin eklediği sütunlar

Kendi tabloları [ayrı modül sayfasındadır](../moduller/26-turkiye-e-belge.md). Aşağıdaki sütunlar yalnızca ilgili modül kuruluysa bulunur.

### `account_move`

| Sütun | Tip | Açıklama |
|---|---|---|
| `l10n_tr_nilvera_uuid` | varchar | Belgenin ETTN değeri (benzersiz kimlik) |
| `l10n_tr_nilvera_send_status` | varchar | Gönderim durumu (aşağıda) |
| `l10n_tr_gib_invoice_scenario` | varchar | Senaryo: `TEMELFATURA`, `KAMU`, 19.0'da ayrıca `TICARIFATURA` |
| `l10n_tr_gib_invoice_type` | varchar | Fatura tipi: `SATIS`, `TEVKIFAT`, `IHRACKAYITLI`, `ISTISNA`, 19.0'da ayrıca `IADE`, `TEVKIFATIADE` |
| `l10n_tr_is_export_invoice` | boolean | İhracat faturası mı? |
| `l10n_tr_shipping_type` | varchar | İhracatta taşıma şekli (1: Deniz, 2: Demiryolu, 3: Karayolu, 4: Hava, 5: Posta) |
| `l10n_tr_exemption_code_id` | integer | İstisna kodu |
| `l10n_tr_original_invoice_date` | date | İade edilen faturanın tarihi (19.0) |

`l10n_tr_nilvera_send_status` değerleri:

| Kod | Anlamı |
|---|---|
| `not_sent` | Gönderilmedi |
| `sent` | Gönderildi, yanıt bekleniyor |
| `waiting` | Bekliyor |
| `succeed` | Başarılı |
| `error` | Hatalı |
| `unknown` | Bilinmiyor |
| `commercial_approved` | Ticari fatura kabul edildi (19.0) |
| `commercial_answered_automatically` | Ticari fatura kendiliğinden kabul edildi (19.0) |
| `commercial_rejected` | Ticari fatura reddedildi (19.0) |

### Diğer tablolar

| Tablo | Sütun | Tip | Açıklama |
|---|---|---|---|
| `account_move_line` | `l10n_tr_ctsp_number` | varchar | GTİP numarası |
| `account_tax` | `l10n_tr_tax_withholding_code_id` | integer | Tevkifat kodu |
| `account_journal` | `is_nilvera_journal` | boolean | Gelen e-faturaların yevmiyesi mi? |
| `product_product` | `l10n_tr_ctsp_number` | varchar | GTİP numarası |
| `res_partner` | `l10n_tr_nilvera_customer_status` | varchar | Mükellef durumu (not_checked: Bakılmadı, einvoice: e-Fatura, earchive: e-Arşiv) |
| `res_partner` | `l10n_tr_nilvera_customer_alias_id` | integer | Seçili e-Fatura posta kutusu |
| `res_company` | `l10n_tr_nilvera_purchase_journal_id` | integer | Gelen faturaların yevmiyesi |
| `stock_picking` | `l10n_tr_nilvera_dispatch_type` | varchar | İrsaliye tipi (SEVK: Sevk, MATBUDAN: Matbudan) |
| `stock_picking` | `l10n_tr_nilvera_dispatch_state` | varchar | e-İrsaliye durumu (to_send: Gönderilecek, sent: Gönderildi) |
| `stock_picking` | `l10n_tr_nilvera_carrier_id` | integer | Taşıyıcı firma |
| `stock_picking` | `l10n_tr_vehicle_plate` | integer | Araç plakası |
| `stock_picking` | `l10n_tr_nilvera_delivery_printed_number` | varchar | Matbu irsaliye numarası |
| `stock_picking` | `l10n_tr_nilvera_delivery_date` | date | Matbu irsaliye tarihi |

`res_company` tablosunda Nilvera API anahtarı da durur (`l10n_tr_nilvera_api_key`); sorgulamayın.
