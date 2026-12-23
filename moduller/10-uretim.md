# Üretim Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`mrp_production`](#mrp_production) | Üretim emirleri | 39 |
| [`mrp_production_group`](#mrp_production_group) | Üretim emri grupları | 1 |
| [`mrp_workorder`](#mrp_workorder) | İş emirleri: üretim emrinin operasyonları | 22 |
| [`mrp_bom`](#mrp_bom) | Ürün reçeteleri | 20 |
| [`mrp_bom_line`](#mrp_bom_line) | Reçete bileşenleri | 9 |
| [`mrp_bom_byproduct`](#mrp_bom_byproduct) | Reçetenin yan ürünleri | 8 |
| [`mrp_routing_workcenter`](#mrp_routing_workcenter) | Reçete operasyonları (rota) | 9 |
| [`mrp_workcenter`](#mrp_workcenter) | İş merkezleri | 18 |
| [`mrp_workcenter_tag`](#mrp_workcenter_tag) | İş merkezi etiketleri | 2 |
| [`mrp_workcenter_capacity`](#mrp_workcenter_capacity) | İş merkezinin ürün bazında kapasitesi | 6 |
| [`mrp_workcenter_productivity`](#mrp_workcenter_productivity) | İş merkezi süre kayıtları (çalışma ve duruş) | 10 |
| [`mrp_workcenter_productivity_loss`](#mrp_workcenter_productivity_loss) | Verim kaybı nedenleri | 4 |
| [`mrp_workcenter_productivity_loss_type`](#mrp_workcenter_productivity_loss_type) | Verim kaybı kategorileri | 1 |
| [`mrp_unbuild`](#mrp_unbuild) | Söküm emirleri | 10 |

## mrp_production

Üretim emirleri

> Odoo modeli `mrp.production`, `mrp` modülüyle gelir.

> Tüketilen bileşenler ve çıkan ürün `stock_move` tablosundadır: bileşenler `raw_material_production_id`, ürünler `production_id` ile bağlanır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Üretim emri numarası |
| `bom_id` | integer |  | Reçete |
| `product_id` | integer |  | Üretilen ürün |
| `state` | varchar |  | Durum (draft: Taslak, confirmed: Onaylandı, progress: Üretimde, to_close: Kapatılacak, done: Tamamlandı, cancel: İptal) |
| `user_id` | integer |  | Sorumlu |
| `backorder_sequence` | integer |  | Bölünen emrin sıra numarası |
| `product_qty` | numeric |  | Üretilecek miktar; emrin ölçü biriminde |
| `product_uom_qty` | double precision |  | Üretilecek miktar; ürünün ana biriminde |
| `qty_producing` | numeric |  | Şu an üretilen miktar |
| `uom_id` | integer |  | Emrin ölçü birimi |
| `origin` | varchar |  | Kaynak belge |
| `reservation_state` | varchar |  | Bileşen durumu (confirmed: Bekliyor, assigned: Hazır, waiting: Başka işlemi bekliyor) |
| `date_start` | timestamp |  | Planlanan başlangıç; üretim başlayınca gerçek başlangıç |
| `date_finished` | timestamp |  | Planlanan bitiş; üretim bitince gerçek bitiş |
| `date_deadline` | timestamp |  | Son tarih |
| `priority` | varchar |  | Öncelik (0: Normal, 1: Acil) |
| `is_planned` | boolean |  | Operasyonlar planlandı mı? |
| `is_locked` | boolean |  | Tüketim miktarları kilitli mi? |
| `location_src_id` | integer |  | Bileşenlerin alındığı konum |
| `location_dest_id` | integer |  | Ürünün konduğu konum |
| `production_location_id` | integer |  | Üretim konumu |
| `extra_cost` | double precision |  | Birim ek maliyet [`mrp_account` modülü] |
| `allow_workorder_dependencies` | boolean |  | İş emirleri birbirine bağlı mı? |
| `is_outdated_bom` | boolean |  | Reçete sonradan değişti mi? |
| `duration_expected` | double precision |  | Beklenen toplam süre (dakika) |
| `duration` | double precision |  | Gerçekleşen toplam süre (dakika) |
| `subcontractor_id` | integer |  | Fason üretici [`mrp_subcontracting` modülü] |
| `previous_date_start` | timestamp |  | Önceki planlanan başlangıç |
| `project_id` | integer |  | Proje [`project_mrp` modülü] |
| `subcontract_extra_move_id` | integer |  | Fason ek maliyet fişi [`mrp_subcontracting_purchase` modülü] |
| `production_group_id` | integer |  | Üretim emri grubu |
| `picking_type_id` | integer |  | Stok işlem türü |
| `forecasted_location_id` | integer |  | İhtiyacın hesaplandığı son konum |
| `product_description_variants` | varchar |  | Müşterinin seçtiği özel ürün değerlerinin metni |
| `orderpoint_id` | integer |  | Asgari stok kuralı |
| `propagate_cancel` | boolean |  | İptal sonraki harekete yansısın mı? |
| `note` | text |  | Not |
| `sale_line_id` | integer |  | Satış sipariş satırı [`sale_mrp` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `product_qty`, `uom_id`, `date_start`, `location_src_id`, `location_dest_id`, `picking_type_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | `mrp_bom.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `location_src_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `production_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `subcontractor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `subcontract_extra_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `production_group_id` | [`mrp_production_group`](#mrp_production_group) | `mrp_production_group.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `forecasted_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](09-stok.md#stock_warehouse_orderpoint) | `stock_warehouse_orderpoint.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`wip_move_production_rel`](25-iliski-tablolari.md#wip_move_production_rel) (`production_id`, `move_id` → [`account_move`](02-muhasebe.md#account_move)); [`stock_reference_production_rel`](25-iliski-tablolari.md#stock_reference_production_rel) (`production_id`, `reference_id` → [`stock_reference`](09-stok.md#stock_reference)); [`template_attribute_value_mrp_production_rel`](25-iliski-tablolari.md#template_attribute_value_mrp_production_rel) (`production_id`, `template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value)); [`mrp_production_stock_lot_rel`](25-iliski-tablolari.md#mrp_production_stock_lot_rel) (`mrp_production_id`, `stock_lot_id` → [`stock_lot`](09-stok.md#stock_lot))

## mrp_production_group

Üretim emri grupları

> Odoo modeli `mrp.production.group`, `mrp` modülüyle gelir.

> Bölünen veya birbirini doğuran üretim emirlerini birleştirir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Grup adı |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`mrp_production_group_rel`](25-iliski-tablolari.md#mrp_production_group_rel) (`parent_group_id`, `child_group_id` → [`mrp_production_group`](#mrp_production_group))

## mrp_workorder

İş emirleri: üretim emrinin operasyonları

> Odoo modeli `mrp.workorder`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Operasyon adı |
| `state` | varchar |  | Durum (blocked: Engelli, ready: Yapılacak, progress: Sürüyor, done: Tamamlandı, cancel: İptal) |
| `workcenter_id` | integer |  | İş merkezi |
| `production_id` | integer |  | Üretim emri |
| `production_availability` | varchar |  | Bileşen durumu (confirmed: Bekliyor, assigned: Hazır, waiting: Başka işlemi bekliyor) |
| `qty_produced` | numeric |  | Üretilen miktar |
| `date_start` | timestamp |  | Başlangıç zamanı |
| `date_finished` | timestamp |  | Bitiş zamanı |
| `duration_expected` | numeric |  | Beklenen süre (dakika) |
| `duration` | double precision |  | Gerçekleşen süre (dakika) |
| `duration_unit` | double precision |  | Birim başına süre (dakika) |
| `duration_percent` | integer |  | Süre sapması (yüzde) |
| `costs_hour` | double precision |  | İş merkezinin o andaki saatlik maliyeti |
| `leave_id` | integer |  | Takvimde ayrılan zaman |
| `barcode` | varchar |  | Barkod |
| `production_date` | timestamp |  | Üretim emrinin başlangıcı |
| `qty_reported_from_previous_wo` | numeric |  | Önceki iş emrinden devreden miktar |
| `operation_id` | integer |  | Reçetedeki operasyon |
| `cost_mode` | varchar |  | İşçilik maliyetinin hesap biçimi. Değerler: `actual`, `estimated` |
| `cost` | double precision |  | Maliyet |
| `sequence` | integer |  | Sıra |
| `properties` | jsonb |  | Kullanıcının tanımladığı ek alanların değerleri |

**Boş olamaz:** `name`, `workcenter_id`, `production_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |
| `production_id` | [`mrp_production`](#mrp_production) | `mrp_production.id` alanına eşit |
| `leave_id` | [`resource_calendar_leaves`](14-calisan.md#resource_calendar_leaves) | `resource_calendar_leaves.id` alanına eşit |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_workorder_dependencies_rel`](25-iliski-tablolari.md#mrp_workorder_dependencies_rel) (`workorder_id`, `blocked_by_id` → [`mrp_workorder`](#mrp_workorder)); [`mrp_workorder_mo_analytic_rel`](25-iliski-tablolari.md#mrp_workorder_mo_analytic_rel) (`mrp_workorder_id`, `account_analytic_line_id` → [`account_analytic_line`](03-analitik.md#account_analytic_line)); [`mrp_workorder_wc_analytic_rel`](25-iliski-tablolari.md#mrp_workorder_wc_analytic_rel) (`mrp_workorder_id`, `account_analytic_line_id` → [`account_analytic_line`](03-analitik.md#account_analytic_line))

## mrp_bom

Ürün reçeteleri

> Odoo modeli `mrp.bom`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `code` | varchar |  | Reçete referansı |
| `product_tmpl_id` | integer |  | Üretilen ürünün şablonu |
| `product_id` | integer |  | Varyant; boşsa bütün varyantlar |
| `type` | varchar |  | Tür (normal: Üretim, phantom: Set (kit), subcontract: Fason) |
| `product_qty` | numeric |  | Reçetenin ürettiği miktar |
| `uom_id` | integer |  | Üretilen miktarın birimi |
| `sequence` | integer |  | Sıra; aynı ürünün reçetelerinden ilki kullanılır |
| `ready_to_produce` | varchar |  | Üretime hazır sayılma (all_available: Bütün bileşenler hazırsa, asap: İlk operasyonun bileşenleri hazırsa) |
| `allow_operation_dependencies` | boolean |  | Operasyonlar birbirine bağlansın mı? |
| `produce_delay` | integer |  | Üretim süresi (gün) |
| `days_to_prepare_mo` | integer |  | Hazırlık süresi (gün) |
| `batch_size` | numeric |  | Parti büyüklüğü |
| `enable_batch_size` | boolean |  | Parti büyüklüğü kullanılsın mı? |
| `continuous` | boolean |  | Sürekli üretim mi? |
| `picking_type_id` | integer |  | Üretim işlem türü |
| `extra_cost` | numeric |  | Birim ek maliyet [`mrp_account` modülü] |
| `note` | text |  | Not |
| `project_id` | integer |  | Proje [`project_mrp` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_tmpl_id`, `type`, `product_qty`, `uom_id`, `ready_to_produce`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_bom_subcontractor`](25-iliski-tablolari.md#mrp_bom_subcontractor) (`mrp_bom_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## mrp_bom_line

Reçete bileşenleri

> Odoo modeli `mrp.bom.line`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bom_id` | integer |  | Bağlı olduğu reçete |
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `product_id` | integer |  | Bileşen |
| `product_qty` | numeric |  | Miktar (reçetenin ürettiği miktar için) |
| `operation_id` | integer |  | Bileşenin tüketildiği operasyon |
| `cost_share` | numeric |  | Set içinde maliyetten aldığı pay (yüzde) [`purchase_mrp` modülü] |
| `uom_id` | integer |  | Ölçü birimi |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `bom_id`, `product_id`, `product_qty`, `uom_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | `mrp_bom.id` alanına eşit |
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_bom_line_product_template_attribute_value_rel`](25-iliski-tablolari.md#mrp_bom_line_product_template_attribute_value_rel) (`mrp_bom_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## mrp_bom_byproduct

Reçetenin yan ürünleri

> Odoo modeli `mrp.bom.byproduct`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bom_id` | integer |  | Ürün reçetesi |
| `product_id` | integer |  | Ürün varyantı |
| `operation_id` | integer |  | Yan ürünün çıktığı operasyon |
| `product_qty` | numeric |  | Miktar |
| `uom_id` | integer |  | Ölçü birimi |
| `cost_share` | numeric |  | Maliyetten aldığı pay (yüzde) |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `product_id`, `product_qty`, `uom_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | `mrp_bom.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_bom_byproduct_product_template_attribute_value_rel`](25-iliski-tablolari.md#mrp_bom_byproduct_product_template_attribute_value_rel) (`mrp_bom_byproduct_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## mrp_routing_workcenter

Reçete operasyonları (rota)

> Odoo modeli `mrp.routing.workcenter`, `mrp` modülüyle gelir.

> Ayrı bir rota tablosu yoktur; operasyonlar doğrudan reçeteye bağlıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Operasyon adı |
| `bom_id` | integer |  | Ürün reçetesi |
| `time_mode` | varchar |  | Sürenin hesaplanışı (manual: Sabit, auto: Geçmiş iş emirlerinden) |
| `time_mode_batch` | integer |  | Ortalamada bakılan iş emri sayısı |
| `time_cycle_manual` | double precision |  | Elle girilen süre (dakika) |
| `cost_mode` | varchar |  | Maliyet (actual: Gerçek süreye göre, estimated: Beklenen süreye göre) |
| `workcenter_id` | integer |  | İş merkezi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `bom_id`, `workcenter_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | `mrp_bom.id` alanına eşit |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_routing_workcenter_product_template_attribute_value_rel`](25-iliski-tablolari.md#mrp_routing_workcenter_product_template_attribute_value_rel) (`mrp_routing_workcenter_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value)); [`mrp_routing_workcenter_dependencies_rel`](25-iliski-tablolari.md#mrp_routing_workcenter_dependencies_rel) (`operation_id`, `blocked_by_id` → [`mrp_routing_workcenter`](#mrp_routing_workcenter))

## mrp_workcenter

İş merkezleri

> Odoo modeli `mrp.workcenter`, `mrp` modülüyle gelir.

> Adı ve takvimi `resource_id` ile bağlı `resource_resource` kaydındadır; `name` burada saklanan kopyadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Kod |
| `working_state` | varchar |  | Durum (normal: Boşta, blocked: Durdu, done: Çalışıyor) |
| `oee_target` | double precision |  | Hedef verimlilik (OEE, yüzde) |
| `costs_hour` | double precision |  | Saatlik maliyet |
| `expense_account_id` | integer |  | Gider hesabı [`mrp_account` modülü] |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri [`mrp_account` modülü] |
| `resource_id` | integer |  | Kaynak kaydı |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `barcode` | varchar |  | Barkod |
| `time_efficiency` | double precision |  | Verimlilik (yüzde) |
| `note` | text |  | Not |
| `time_start` | double precision |  | Hazırlık süresi (dakika) |
| `time_stop` | double precision |  | Temizlik süresi (dakika) |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `resource_id`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `expense_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `resource_id` | [`resource_resource`](14-calisan.md#resource_resource) | `resource_resource.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_analytic_account_mrp_workcenter_rel`](25-iliski-tablolari.md#account_analytic_account_mrp_workcenter_rel) (`mrp_workcenter_id`, `account_analytic_account_id` → [`account_analytic_account`](03-analitik.md#account_analytic_account)); [`mrp_workcenter_alternative_rel`](25-iliski-tablolari.md#mrp_workcenter_alternative_rel) (`workcenter_id`, `alternative_workcenter_id` → [`mrp_workcenter`](#mrp_workcenter)); [`mrp_workcenter_mrp_workcenter_tag_rel`](25-iliski-tablolari.md#mrp_workcenter_mrp_workcenter_tag_rel) (`mrp_workcenter_id`, `mrp_workcenter_tag_id` → [`mrp_workcenter_tag`](#mrp_workcenter_tag))

## mrp_workcenter_tag

İş merkezi etiketleri

> Odoo modeli `mrp.workcenter.tag`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## mrp_workcenter_capacity

İş merkezinin ürün bazında kapasitesi

> Odoo modeli `mrp.workcenter.capacity`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `capacity` | double precision |  | Aynı anda üretilen miktar |
| `workcenter_id` | integer |  | İş merkezi |
| `uom_id` | integer |  | Ölçü birimi |
| `time_start` | double precision |  | Hazırlık süresi (dakika) |
| `time_stop` | double precision |  | Temizlik süresi (dakika) |

**Boş olamaz:** `workcenter_id`, `uom_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## mrp_workcenter_productivity

İş merkezi süre kayıtları (çalışma ve duruş)

> Odoo modeli `mrp.workcenter.productivity`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Çalışan kullanıcı |
| `date_start` | timestamp |  | Başlangıç zamanı |
| `date_end` | timestamp |  | Bitiş zamanı |
| `duration` | double precision |  | Süre (dakika) |
| `workcenter_id` | integer |  | İş merkezi |
| `workorder_id` | integer |  | İş emri |
| `loss_id` | integer |  | Verim kaybı nedeni |
| `description` | text |  | Açıklama |
| `account_move_line_id` | integer |  | Bağlı muhasebe kalemi [`mrp_account` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `date_start`, `workcenter_id`, `loss_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |
| `workorder_id` | [`mrp_workorder`](#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `loss_id` | [`mrp_workcenter_productivity_loss`](#mrp_workcenter_productivity_loss) | `mrp_workcenter_productivity_loss.id` alanına eşit |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## mrp_workcenter_productivity_loss

Verim kaybı nedenleri

> Odoo modeli `mrp.workcenter.productivity.loss`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `manual` | boolean |  | Duruş nedeni olarak seçilebilir mi? |
| `loss_id` | integer |  | Kaybın kategorisi |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loss_id` | [`mrp_workcenter_productivity_loss_type`](#mrp_workcenter_productivity_loss_type) | `mrp_workcenter_productivity_loss_type.id` alanına eşit |

## mrp_workcenter_productivity_loss_type

Verim kaybı kategorileri

> Odoo modeli `mrp.workcenter.productivity.loss.type`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loss_type` | varchar |  | Kategori (availability: Duruş, performance: Hız kaybı, quality: Kalite, productive: Verimli çalışma) |

**Boş olamaz:** `loss_type`

## mrp_unbuild

Söküm emirleri

> Odoo modeli `mrp.unbuild`, `mrp` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Söküm numarası |
| `bom_id` | integer |  | Ürün reçetesi |
| `product_id` | integer |  | Ürün varyantı |
| `state` | varchar |  | Durum (draft: Taslak, done: Yapıldı) |
| `mo_id` | integer |  | Sökülen ürünün üretim emri |
| `location_id` | integer |  | Ürünün alındığı konum |
| `location_dest_id` | integer |  | Bileşenlerin konduğu konum |
| `product_qty` | numeric |  | Miktar |
| `uom_id` | integer |  | Ölçü birimi |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `location_id`, `location_dest_id`, `product_qty`, `uom_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | `mrp_bom.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `mo_id` | [`mrp_production`](#mrp_production) | `mrp_production.id` alanına eşit |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mrp_unbuild_stock_lot_rel`](25-iliski-tablolari.md#mrp_unbuild_stock_lot_rel) (`mrp_unbuild_id`, `stock_lot_id` → [`stock_lot`](09-stok.md#stock_lot))
