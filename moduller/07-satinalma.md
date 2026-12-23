# Satınalma Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`purchase_order`](#purchase_order) | Satınalma teklif istekleri ve siparişleri | 39 |
| [`purchase_order_line`](#purchase_order_line) | Satınalma sipariş satırları | 34 |
| [`purchase_order_group`](#purchase_order_group) | Alternatif satınalma tekliflerini birleştiren grup | 1 |
| [`purchase_requisition`](#purchase_requisition) | Satınalma anlaşmaları ve çerçeve siparişler | 14 |
| [`purchase_requisition_line`](#purchase_requisition_line) | Satınalma anlaşması satırları | 13 |

## purchase_order

Satınalma teklif istekleri ve siparişleri

> Odoo modeli `purchase.order`, `purchase` modülüyle gelir.

> `draft` ve `sent` teklif isteği, `purchase` onaylı sipariştir. 19.0'dan beri `done` durumu yoktur; kilitli sipariş için `locked` alanına bakın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Sipariş numarası |
| `partner_id` | integer |  | Tedarikçi |
| `date_order` | timestamp |  | Teklifin son tarihi; bu tarihe kadar sipariş verilmelidir |
| `state` | varchar |  | Durum (draft: Teklif isteği, sent: Gönderildi, to approve: Onay bekliyor, purchase: Sipariş, cancel: İptal) |
| `user_id` | integer |  | Satınalma sorumlusu |
| `partner_ref` | varchar |  | Tedarikçinin sipariş veya teklif numarası |
| `origin` | varchar |  | Kaynak belge |
| `date_approve` | timestamp |  | Siparişin onaylandığı zaman |
| `date_calendar_start` | timestamp |  | Takvimde gösterilen zaman |
| `dest_address_id` | integer |  | Doğrudan sevkiyat adresi |
| `invoice_count` | integer |  | Alış faturası sayısı |
| `invoice_status` | varchar |  | Faturalama durumu (no: Beklenen yok, to invoice: Fatura bekleniyor, invoiced: Tamamı faturalandı) |
| `amount_total_cc` | numeric |  | Toplam tutar (şirket para birimi) |
| `currency_rate` | numeric |  | Sipariş kuru: 1 birim şirket parasının dövizdeki karşılığı |
| `receipt_status` | varchar |  | Teslim alma durumu (pending: Gelmedi, partial: Kısmen geldi, full: Tamamı geldi) |
| `effective_date` | timestamp |  | İlk teslim alma zamanı [`purchase_stock` modülü] |
| `acknowledged` | boolean |  | Tedarikçi onayladı mı? |
| `purchase_group_id` | integer |  | Alternatif siparişler grubu [`purchase_alternative` modülü] |
| `picking_type_id` | integer |  | Teslim alma işlem türü (hangi depoya) [`purchase_stock` modülü] |
| `priority` | varchar |  | Öncelik (0: Normal, 1: Acil) |
| `document_tax_mode` | varchar |  | Satır fiyatları (tax_excluded: Vergi hariç, tax_included: Vergi dahil) |
| `currency_id` | integer |  | Para birimi |
| `locked` | boolean |  | Kilitli mi? Kilitli belge değiştirilemez |
| `note` | text |  | Not |
| `date_planned` | timestamp |  | Beklenen teslim zamanı |
| `amount_untaxed` | numeric |  | Vergi hariç toplam |
| `amount_tax` | numeric |  | Vergi toplamı |
| `amount_total` | numeric |  | Vergi dahil toplam |
| `fiscal_position_id` | integer |  | Vergi ve hesap eşleme kuralı (mali konum) |
| `payment_term_id` | integer |  | Ödeme koşulu |
| `incoterm_id` | integer |  | Teslim şekli (Incoterm) |
| `incoterm_location` | varchar |  | Teslim şeklinde geçen yer |
| `receipt_reminder_email` | boolean |  | Teslimden önce hatırlatma e-postası gönderilsin mi? |
| `reminder_date_before_receipt` | integer |  | Hatırlatmanın teslimden kaç gün önce gönderileceği |
| `project_id` | integer |  | Proje [`project_purchase` modülü] |
| `requisition_id` | integer |  | Satınalma anlaşması [`purchase_requisition` modülü] |
| `date_promised` | timestamp |  | Söz verilen teslim zamanı [`purchase_stock` modülü] |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `partner_id`, `date_order`, `picking_type_id`, `document_tax_mode`, `currency_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `dest_address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `purchase_group_id` | [`purchase_order_group`](#purchase_order_group) | `purchase_order_group.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | `account_payment_term.id` alanına eşit |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | `account_incoterms.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `requisition_id` | [`purchase_requisition`](#purchase_requisition) | `purchase_requisition.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_reference_purchase_rel`](25-iliski-tablolari.md#stock_reference_purchase_rel) (`purchase_id`, `reference_id` → [`stock_reference`](09-stok.md#stock_reference)); [`account_move_purchase_order_rel`](25-iliski-tablolari.md#account_move_purchase_order_rel) (`purchase_order_id`, `account_move_id` → [`account_move`](02-muhasebe.md#account_move)); [`purchase_order_stock_picking_rel`](25-iliski-tablolari.md#purchase_order_stock_picking_rel) (`purchase_order_id`, `stock_picking_id` → [`stock_picking`](09-stok.md#stock_picking))

## purchase_order_line

Satınalma sipariş satırları

> Odoo modeli `purchase.order.line`, `purchase` modülüyle gelir.

> Bölüm ve not satırlarında `display_type` doludur, miktar 0'dır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | text |  | Satır açıklaması |
| `order_id` | integer |  | Sipariş |
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Tedarikçi |
| `display_type` | varchar |  | Ürün satırında boştur (line_section: Bölüm, line_subsection: Alt bölüm, line_note: Not) |
| `product_qty` | numeric |  | Sipariş miktarı; satırın ölçü biriminde |
| `product_uom_qty` | double precision |  | Sipariş miktarı; ürünün ana biriminde |
| `qty_received` | numeric |  | Teslim alınan miktar; satırın ölçü biriminde |
| `qty_received_manual` | numeric |  | Elle girilen teslim alma miktarı |
| `qty_received_method` | varchar |  | Teslim miktarının kaynağı (manual: Elle, stock_moves: Stok hareketi) |
| `qty_to_invoice_raw` | numeric |  | Faturalanmamış miktar (ham) |
| `price_unit` | double precision |  | Birim fiyat (sipariş para birimi) |
| `price_unit_product_uom` | double precision |  | Ürünün ana birimine göre birim fiyat |
| `price_total_cc` | numeric |  | Satır tutarı (şirket para birimi) [`purchase_alternative` modülü] |
| `non_deductible_tax` | double precision |  | İndirilemeyen vergi |
| `propagate_cancel` | boolean |  | İptal bağlı stok hareketine yansısın mı? [`purchase_stock` modülü] |
| `sale_line_id` | integer |  | Kaynak satış sipariş satırı [`sale_purchase` modülü] |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `date_planned` | timestamp |  | Beklenen teslim zamanı |
| `discount` | double precision |  | İskonto yüzdesi |
| `uom_id` | integer |  | Ölçü birimi |
| `price_subtotal` | numeric |  | Vergi hariç satır tutarı |
| `price_total` | numeric |  | Vergi dahil satır tutarı |
| `price_tax` | double precision |  | Satırın vergi tutarı |
| `qty_invoiced` | numeric |  | Faturalanan miktar |
| `qty_to_invoice` | numeric |  | Faturalanacak miktar |
| `is_downpayment` | boolean |  | Avans satırı mı? |
| `technical_price_unit` | double precision |  | Sistemin hesapladığı son fiyat; elle değişikliği anlamak için kullanılır |
| `orderpoint_id` | integer |  | Asgari stok kuralı [`purchase_stock` modülü] |
| `product_description_variants` | varchar |  | Müşterinin seçtiği özel ürün değerlerinin metni [`purchase_stock` modülü] |
| `forecasted_location_id` | integer |  | İhtiyacın hesaplandığı son konum [`purchase_stock` modülü] |
| `date_promised` | timestamp |  | Söz verilen teslim zamanı [`purchase_stock` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `order_id`, `product_qty`, `price_unit`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`purchase_order`](#purchase_order) | `purchase_order.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](09-stok.md#stock_warehouse_orderpoint) | `stock_warehouse_orderpoint.id` alanına eşit |
| `forecasted_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_tax_purchase_order_line_rel`](25-iliski-tablolari.md#account_tax_purchase_order_line_rel) (`purchase_order_line_id`, `account_tax_id` → [`account_tax`](02-muhasebe.md#account_tax)); [`stock_move_created_purchase_line_rel`](25-iliski-tablolari.md#stock_move_created_purchase_line_rel) (`created_purchase_line_id`, `move_id` → [`stock_move`](09-stok.md#stock_move)); [`purchase_order_line_accrual_move_rel`](25-iliski-tablolari.md#purchase_order_line_accrual_move_rel) (`order_line_id`, `move_id` → [`account_move`](02-muhasebe.md#account_move)); [`product_template_attribute_value_purchase_order_line_rel`](25-iliski-tablolari.md#product_template_attribute_value_purchase_order_line_rel) (`purchase_order_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## purchase_order_group

Alternatif satınalma tekliflerini birleştiren grup

> Odoo modeli `purchase.order.group`, `purchase_alternative` modülüyle gelir.

> Sistem alanları dışında sütunu yoktur; siparişler `purchase_order.purchase_group_id` ile bağlanır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id` | integer |  | Kayıt numarası |

## purchase_requisition

Satınalma anlaşmaları ve çerçeve siparişler

> Odoo modeli `purchase.requisition`, `purchase_requisition` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Anlaşma numarası |
| `reference` | varchar |  | Referans |
| `state` | varchar |  | Durum (draft: Taslak, confirmed: Onaylı, done: Kapandı, cancel: İptal) |
| `user_id` | integer |  | Satınalma sorumlusu |
| `requisition_type` | varchar |  | Tür (blanket_order: Çerçeve sipariş, purchase_template: Satınalma şablonu) |
| `vendor_id` | integer |  | Tedarikçi |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `description` | text |  | Açıklama |
| `currency_id` | integer |  | Para birimi |
| `warehouse_id` | integer |  | Depo [`purchase_requisition_stock` modülü] |
| `picking_type_id` | integer |  | Stok işlem türü [`purchase_requisition_stock` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `state`, `requisition_type`, `currency_id`, `picking_type_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## purchase_requisition_line

Satınalma anlaşması satırları

> Odoo modeli `purchase.requisition.line`, `purchase_requisition` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | text |  | Ad |
| `product_id` | integer |  | Ürün varyantı |
| `display_type` | varchar |  | Ürün satırında boştur. Değerler: `line_section`, `line_subsection`, `line_note` |
| `product_qty` | numeric |  | Anlaşılan miktar |
| `move_dest_id` | integer |  | İhtiyacı doğuran stok hareketi [`purchase_requisition_stock` modülü] |
| `requisition_id` | integer |  | Anlaşma |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `uom_id` | integer |  | Ölçü birimi |
| `product_description_variants` | varchar |  | Müşterinin seçtiği özel ürün değerlerinin metni |
| `price_unit` | double precision |  | Birim fiyat |
| `price_subtotal` | numeric |  | Vergi hariç satır tutarı |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `requisition_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `move_dest_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `requisition_id` | [`purchase_requisition`](#purchase_requisition) | `purchase_requisition.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
