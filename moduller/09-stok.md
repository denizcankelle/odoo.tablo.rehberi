# Stok ve Teslimat Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`stock_quant`](#stock_quant) | Eldeki stok: ürün, konum, lot, paket ve sahip bazında | 18 |
| [`stock_move`](#stock_move) | Stok hareketleri | 65 |
| [`stock_move_line`](#stock_move_line) | Stok hareket ayrıntıları: lot, seri, paket ve raf | 23 |
| [`stock_picking`](#stock_picking) | Transfer belgeleri (irsaliye): teslim alma, sevkiyat, depo içi transfer | 36 |
| [`stock_picking_type`](#stock_picking_type) | Stok işlem türleri (teslim alma, sevkiyat, transfer) | 74 |
| [`stock_picking_batch`](#stock_picking_batch) | Toplu transferler ve toplama dalgaları | 15 |
| [`stock_location`](#stock_location) | Stok konumları (depo içi yer, müşteri, tedarikçi, sayım farkı) | 16 |
| [`stock_warehouse`](#stock_warehouse) | Depolar | 48 |
| [`stock_lot`](#stock_lot) | Lot ve seri numaraları | 13 |
| [`stock_package`](#stock_package) | Paket ve paletler | 10 |
| [`stock_package_type`](#stock_package_type) | Paket türleri ve ölçüleri | 13 |
| [`stock_package_history`](#stock_package_history) | Paket hareketlerinin geçmişi | 11 |
| [`stock_route`](#stock_route) | Stok rotaları | 12 |
| [`stock_rule`](#stock_rule) | Stok kuralları (çekme, itme, satınalma, üretim) | 19 |
| [`stock_warehouse_orderpoint`](#stock_warehouse_orderpoint) | Asgari ve azami stok kuralları (ikmal) | 20 |
| [`stock_putaway_rule`](#stock_putaway_rule) | Yerleştirme kuralları | 9 |
| [`stock_storage_category`](#stock_storage_category) | Depolama kategorileri | 4 |
| [`stock_storage_category_capacity`](#stock_storage_category_capacity) | Depolama kategorisinin kapasitesi | 4 |
| [`stock_reference`](#stock_reference) | Stok belgelerini birbirine bağlayan referanslar | 1 |
| [`stock_scrap_reason_tag`](#stock_scrap_reason_tag) | Hurda nedenleri | 3 |
| [`product_removal`](#product_removal) | Stoktan çıkış yöntemleri (FIFO, LIFO, FEFO gibi) | 2 |
| [`stock_landed_cost`](#stock_landed_cost) | Ek maliyet belgeleri (navlun, gümrük gibi) | 10 |
| [`stock_landed_cost_lines`](#stock_landed_cost_lines) | Ek maliyet kalemleri | 6 |
| [`stock_valuation_adjustment_lines`](#stock_valuation_adjustment_lines) | Ek maliyetin ürünlere dağılımı | 11 |
| [`delivery_carrier`](#delivery_carrier) | Teslimat yöntemleri ve kargo firmaları | 31 |
| [`delivery_price_rule`](#delivery_price_rule) | Teslimat ücreti kuralları | 8 |
| [`delivery_zip_prefix`](#delivery_zip_prefix) | Teslimat yapılan posta kodu ön ekleri | 1 |

## stock_quant

Eldeki stok: ürün, konum, lot, paket ve sahip bazında

> Odoo modeli `stock.quant`, `stock` modülüyle gelir.

> Güncel stok bakiyesi buradadır; ürün kartında stok miktarı sütunu yoktur. Aynı kırılım için birden çok satır olabilir, her zaman `SUM(quantity)` alın. Müşteri ve sayım farkı konumlarının satırları da bulunabilir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `user_id` | integer |  | Sayımı yapacak kullanıcı |
| `quantity` | numeric |  | Eldeki miktar; ürünün ana biriminde |
| `reserved_quantity` | numeric |  | Rezerve miktar; ürünün ana biriminde |
| `in_date` | timestamp |  | Mala ilk giriş zamanı (FIFO sırası) |
| `inventory_quantity` | numeric |  | Sayılan miktar |
| `inventory_diff_quantity` | numeric |  | Sayım farkı |
| `inventory_date` | date |  | Planlanan sayım tarihi |
| `inventory_quantity_set` | boolean |  | Sayım girildi mi? |
| `accounting_date` | date |  | Sayım farkının muhasebe tarihi [`stock_account` modülü] |
| `location_id` | integer |  | Stok konumu |
| `lot_id` | integer |  | Lot veya seri numarası |
| `lot_properties` | jsonb |  | Lota özel ek alanların değerleri |
| `package_id` | integer |  | Paket |
| `owner_id` | integer |  | Malın sahibi (konsinye stokta dolu) |
| `expiration_date` | timestamp |  | Son kullanma veya geçerlilik bitiş tarihi [`product_expiry` modülü] |
| `removal_date` | timestamp |  | Stoktan çıkarılması gereken tarih [`product_expiry` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `reserved_quantity`, `in_date`, `location_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `lot_id` | [`stock_lot`](#stock_lot) | `stock_lot.id` alanına eşit |
| `package_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_move

Stok hareketleri

> Odoo modeli `stock.move`, `stock` modülüyle gelir.

> Planlanan ve gerçekleşen hareketler birlikte durur. Gerçekleşenler için `state = 'done'` koşulu zorunludur. Giriş veya çıkış olduğunu hareketin iki ucundaki konumların `usage` değeri söyler. 19.0'da `name` sütunu kalktı; 20.0'da `product_uom` sütununun adı `uom_id` oldu, hurda kayıtları da burada `is_scrap` ile tutulur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference` | varchar |  | Belge numarası |
| `picking_id` | integer |  | Transfer belgesi |
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Teslimat adresi |
| `date` | timestamp |  | Gerçekleşme zamanı; yapılmadıysa planlanan zaman |
| `state` | varchar |  | Durum (draft: Yeni, waiting: Başka hareketi bekliyor, confirmed: Stok bekliyor, partially_available: Kısmen hazır, assigned: Hazır, done: Yapıldı, cancel: İptal) |
| `date_deadline` | timestamp |  | Son tarih |
| `product_uom_qty` | numeric |  | İstenen miktar; hareketin ölçü biriminde |
| `product_qty` | numeric |  | İstenen miktar; ürünün ana biriminde |
| `quantity` | numeric |  | Gerçekleşen veya rezerve miktar; hareketin ölçü biriminde |
| `quantity_product_uom` | numeric |  | Gerçekleşen miktar; ürünün ana biriminde |
| `uom_id` | integer |  | Hareketin ölçü birimi |
| `location_id` | integer |  | Çıktığı konum |
| `location_dest_id` | integer |  | Girdiği konum |
| `is_scrap` | boolean |  | Hurda hareketi mi? |
| `is_inventory` | boolean |  | Sayım hareketi mi? |
| `inventory_name` | varchar |  | Sayım açıklaması |
| `price_unit` | double precision |  | Birim maliyet |
| `value` | numeric |  | Hareketin stok değeri (şirket para birimi) [`stock_account` modülü] |
| `rule_id` | integer |  | Hareketi oluşturan stok kuralı |
| `origin` | varchar |  | Kaynak belge |
| `origin_returned_move_id` | integer |  | İade edilen asıl hareket |
| `restrict_partner_id` | integer |  | Yalnızca bu sahibin malından |
| `warehouse_id` | integer |  | İkmal deposu |
| `reservation_date` | date |  | Rezervasyonun yapılacağı tarih |
| `packaging_uom_id` | integer |  | Ambalaj birimi |
| `packaging_uom_qty` | double precision |  | Ambalaj miktarı |
| `account_move_id` | integer |  | Muhasebe fişi [`stock_account` modülü] |
| `to_refund` | boolean |  | İade, siparişin teslim miktarını düşürsün mü? [`stock_account` modülü] |
| `is_in` | boolean |  | Değerlenen giriş mi? [`stock_account` modülü] |
| `is_out` | boolean |  | Değerlenen çıkış mı? [`stock_account` modülü] |
| `is_dropship` | boolean |  | Doğrudan sevkiyat mı? [`stock_account` modülü] |
| `sale_line_id` | integer |  | Satış sipariş satırı [`sale_stock` modülü] |
| `purchase_line_id` | integer |  | Satınalma sipariş satırı [`purchase_stock` modülü] |
| `production_id` | integer |  | Bu hareketle ürünü giren üretim emri [`mrp` modülü] |
| `raw_material_production_id` | integer |  | Bu hareketle bileşeni tüketen üretim emri [`mrp` modülü] |
| `created_production_id` | integer |  | Bu ihtiyaç için açılan üretim emri [`mrp` modülü] |
| `unbuild_id` | integer |  | Söküm emri [`mrp` modülü] |
| `consume_unbuild_id` | integer |  | Tüketimi yapan söküm emri [`mrp` modülü] |
| `bom_line_id` | integer |  | Reçete satırı [`mrp` modülü] |
| `byproduct_id` | integer |  | Yan ürün satırı [`mrp` modülü] |
| `workorder_id` | integer |  | İş emri [`mrp` modülü] |
| `unit_factor` | double precision |  | Birim ürün başına miktar [`mrp` modülü] |
| `is_subcontract` | boolean |  | Fason teslim alma mı? [`mrp_subcontracting` modülü] |
| `repair_id` | integer |  | Onarım emri [`repair` modülü] |
| `repair_line_type` | varchar |  | Onarım satırı (add: Takılan, remove: Sökülen, recycle: Geri kazanılan) [`repair` modülü] |
| `additional` | boolean |  | Transfere sonradan mı eklendi? |
| `procure_method` | varchar |  | Temin yöntemi (make_to_stock: Stoktan, make_to_order: Önceki hareketten) |
| `delay_alert_date` | timestamp |  | Gecikme uyarı tarihi |
| `description_picking_manual` | text |  | Elle yazılan açıklama |
| `next_serial` | varchar |  | Üretilecek ilk seri veya lot numarası |
| `next_serial_count` | integer |  | Üretilecek seri veya lot sayısı |
| `should_replenish_scrapped` | boolean |  | Hurdaya ayrılan miktar yeniden temin edilsin mi? |
| `priority` | varchar |  | Öncelik. Değerler: `0`, `1` |
| `forecasted_location_id` | integer |  | İhtiyacın hesaplandığı son konum |
| `picked` | boolean |  | Toplandı mı? |
| `propagate_cancel` | boolean |  | İptal sonraki harekete yansısın mı? |
| `picking_type_id` | integer |  | Stok işlem türü |
| `orderpoint_id` | integer |  | Asgari stok kuralı |
| `production_group_id` | integer |  | Üretim emri grubu [`mrp` modülü] |
| `operation_id` | integer |  | Reçetedeki operasyon [`mrp` modülü] |
| `cost_share` | numeric |  | Maliyetten aldığı pay (yüzde) [`mrp` modülü] |
| `weight` | numeric |  | Ağırlık [`stock_delivery` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `date`, `product_uom_qty`, `uom_id`, `location_id`, `location_dest_id`, `procure_method`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `picking_id` | [`stock_picking`](#stock_picking) | `stock_picking.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `rule_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `origin_returned_move_id` | [`stock_move`](#stock_move) | `stock_move.id` alanına eşit |
| `restrict_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `packaging_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `raw_material_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `created_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | `mrp_unbuild.id` alanına eşit |
| `consume_unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | `mrp_unbuild.id` alanına eşit |
| `bom_line_id` | [`mrp_bom_line`](10-uretim.md#mrp_bom_line) | `mrp_bom_line.id` alanına eşit |
| `byproduct_id` | [`mrp_bom_byproduct`](10-uretim.md#mrp_bom_byproduct) | `mrp_bom_byproduct.id` alanına eşit |
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `repair_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | `repair_order.id` alanına eşit |
| `forecasted_location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](#stock_warehouse_orderpoint) | `stock_warehouse_orderpoint.id` alanına eşit |
| `production_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | `mrp_production_group.id` alanına eşit |
| `operation_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`template_attribute_value_stock_move_rel`](25-iliski-tablolari.md#template_attribute_value_stock_move_rel) (`move_id`, `template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value)); [`stock_move_move_rel`](25-iliski-tablolari.md#stock_move_move_rel) (`move_orig_id`, `move_dest_id` → [`stock_move`](#stock_move)); [`stock_reference_move_rel`](25-iliski-tablolari.md#stock_reference_move_rel) (`move_id`, `reference_id` → [`stock_reference`](#stock_reference)); [`stock_route_move`](25-iliski-tablolari.md#stock_route_move) (`move_id`, `route_id` → [`stock_route`](#stock_route)); [`stock_move_stock_scrap_reason_tag_rel`](25-iliski-tablolari.md#stock_move_stock_scrap_reason_tag_rel) (`stock_move_id`, `stock_scrap_reason_tag_id` → [`stock_scrap_reason_tag`](#stock_scrap_reason_tag)); [`account_analytic_line_stock_move_rel`](25-iliski-tablolari.md#account_analytic_line_stock_move_rel) (`stock_move_id`, `account_analytic_line_id` → [`account_analytic_line`](03-analitik.md#account_analytic_line)); [`stock_move_created_purchase_line_rel`](25-iliski-tablolari.md#stock_move_created_purchase_line_rel) (`move_id`, `created_purchase_line_id` → [`purchase_order_line`](07-satinalma.md#purchase_order_line))

## stock_move_line

Stok hareket ayrıntıları: lot, seri, paket ve raf

> Odoo modeli `stock.move.line`, `stock` modülüyle gelir.

> Lot veya seri numarasını izlemek için bu tabloyu kullanın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | Stok hareketi |
| `picking_id` | integer |  | Transfer belgesi (irsaliye) |
| `product_id` | integer |  | Ürün varyantı |
| `date` | timestamp |  | Gerçekleşme zamanı |
| `state` | varchar |  | Hareketin durumu (draft: Yeni, waiting: Başka hareketi bekliyor, confirmed: Stok bekliyor, partially_available: Kısmen hazır, assigned: Hazır, done: Yapıldı, cancel: İptal) |
| `quantity` | numeric |  | Miktar; satırın ölçü biriminde |
| `quantity_product_uom` | numeric |  | Miktar; ürünün ana biriminde |
| `lot_name` | varchar |  | Yeni oluşturulacak lot veya seri numarası |
| `location_id` | integer |  | Çıktığı konum |
| `location_dest_id` | integer |  | Girdiği konum |
| `package_id` | integer |  | Çıktığı paket |
| `result_package_id` | integer |  | Girdiği paket |
| `is_entire_pack` | boolean |  | Paketin tamamı mı taşındı? |
| `package_history_id` | integer |  | Paket geçmişi |
| `expiration_date` | timestamp |  | Son kullanma tarihi [`product_expiry` modülü] |
| `uom_id` | integer |  | Ölçü birimi |
| `picked` | boolean |  | Toplandı mı? |
| `lot_id` | integer |  | Lot veya seri numarası |
| `owner_id` | integer |  | Malın sahibi (konsinye stokta dolu) |
| `workorder_id` | integer |  | İş emri [`mrp` modülü] |
| `production_id` | integer |  | Üretim emri [`mrp` modülü] |
| `removal_date` | timestamp |  | Stoktan çıkarılması gereken tarih [`product_expiry` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `location_id`, `location_dest_id`, `uom_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](#stock_move) | `stock_move.id` alanına eşit |
| `picking_id` | [`stock_picking`](#stock_picking) | `stock_picking.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `package_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `result_package_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `package_history_id` | [`stock_package_history`](#stock_package_history) | `stock_package_history.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `lot_id` | [`stock_lot`](#stock_lot) | `stock_lot.id` alanına eşit |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_move_line_consume_rel`](25-iliski-tablolari.md#stock_move_line_consume_rel) (`consume_line_id`, `produce_line_id` → [`stock_move_line`](#stock_move_line))

## stock_picking

Transfer belgeleri (irsaliye): teslim alma, sevkiyat, depo içi transfer

> Odoo modeli `stock.picking`, `stock` modülüyle gelir.

> Yönü `picking_type_id` ile bağlı işlem türünün `code` alanı söyler.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Belge numarası (ör. WH/OUT/00012) |
| `partner_id` | integer |  | Müşteri veya tedarikçi adresi |
| `state` | varchar |  | Durum (draft: Taslak, waiting: Başka işlemi bekliyor, confirmed: Stok bekliyor, assigned: Hazır, done: Yapıldı, cancel: İptal) |
| `move_type` | varchar |  | Sevkiyat biçimi (direct: Hazır oldukça, one: Hepsi bir arada) |
| `user_id` | integer |  | Sorumlu |
| `origin` | varchar |  | Kaynak belge |
| `note` | text |  | Not |
| `backorder_id` | integer |  | Kalan miktarın geldiği önceki transfer |
| `return_id` | integer |  | İadesi olduğu transfer |
| `priority` | varchar |  | Öncelik (0: Normal, 1: Acil) |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `date_deadline` | timestamp |  | Son tarih |
| `date_done` | timestamp |  | Tamamlanma zamanı |
| `has_deadline_issue` | boolean |  | Gecikiyor mu? |
| `location_id` | integer |  | Çıkış konumu |
| `location_dest_id` | integer |  | Giriş konumu |
| `printed` | boolean |  | Yazdırıldı mı? |
| `is_locked` | boolean |  | Kilitli mi? |
| `batch_id` | integer |  | Toplu transfer |
| `batch_sequence` | integer |  | Toplu transferdeki sıra |
| `sale_id` | integer |  | Satış siparişi [`sale_stock` modülü] |
| `carrier_price` | double precision |  | Kargo ücreti [`stock_delivery` modülü] |
| `carrier_tracking_ref` | varchar |  | Kargo takip numarası [`stock_delivery` modülü] |
| `weight` | numeric |  | Ağırlık [`stock_delivery` modülü] |
| `return_reason_id` | integer |  | İade nedeni [`sale_stock` modülü] |
| `picking_properties` | jsonb |  | Ek alanların değerleri |
| `show_return` | boolean |  | İade düğmesi gösterilsin mi? |
| `picking_type_id` | integer |  | Stok işlem türü |
| `owner_id` | integer |  | Malın sahibi (konsinye stokta dolu) |
| `shipping_weight` | numeric |  | Sevk ağırlığı |
| `project_id` | integer |  | Proje [`project_stock` modülü] |
| `pos_session_id` | integer |  | Kasa oturumu [`pos_stock` modülü] |
| `pos_order_id` | integer |  | Satış noktası siparişi [`pos_stock` modülü] |
| `carrier_id` | integer |  | Teslimat yöntemi [`stock_delivery` modülü] |
| `company_id` | integer |  | Şirket |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale_stock` modülü] |

**Boş olamaz:** `move_type`, `location_id`, `location_dest_id`, `picking_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `backorder_id` | [`stock_picking`](#stock_picking) | `stock_picking.id` alanına eşit |
| `return_id` | [`stock_picking`](#stock_picking) | `stock_picking.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `batch_id` | [`stock_picking_batch`](#stock_picking_batch) | `stock_picking_batch.id` alanına eşit |
| `sale_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `return_reason_id` | [`return_reason`](05-satis.md#return_reason) | `return_reason.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |
| `carrier_id` | [`delivery_carrier`](#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_package_history_stock_picking_rel`](25-iliski-tablolari.md#stock_package_history_stock_picking_rel) (`stock_picking_id`, `stock_package_history_id` → [`stock_package_history`](#stock_package_history))

## stock_picking_type

Stok işlem türleri (teslim alma, sevkiyat, transfer)

> Odoo modeli `stock.picking.type`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | İşlemin yönü (incoming: Teslim alma, outgoing: Sevkiyat, internal: Depo içi transfer, mrp_operation: Üretim, repair_operation: Onarım, dropship: Doğrudan sevkiyat) |
| `move_type` | varchar |  | Sevkiyat biçimi (direct: Hazır oldukça, one: Hepsi bir arada) |
| `default_location_src_id` | integer |  | Varsayılan çıkış konumu |
| `default_location_dest_id` | integer |  | Varsayılan giriş konumu |
| `return_picking_type_id` | integer |  | İadelerde kullanılacak işlem türü |
| `warehouse_id` | integer |  | Depo |
| `use_create_lots` | boolean |  | Yeni lot veya seri numarası açılabilir mi? |
| `use_existing_lots` | boolean |  | Var olan lot veya seri numarası kullanılabilir mi? |
| `show_entire_packs` | boolean |  | Paketler bütün olarak taşınabilir mi? |
| `print_label` | boolean |  | Kargo etiketi üretilsin mi? |
| `reservation_method` | varchar |  | Rezervasyon zamanı (at_confirm: Onayda, manual: Elle, by_date: Planlanan tarihten önce) |
| `reservation_days_before` | integer |  | Kaç gün önce rezerve edileceği |
| `create_backorder` | varchar |  | Kalan miktar için yeni belge (ask: Sor, always: Her zaman, never: Asla) |
| `auto_batch` | boolean |  | Toplu transfer kendiliğinden oluşsun mu? |
| `batch_max_lines` | integer |  | Toplu transferde en çok satır |
| `batch_max_pickings` | integer |  | Toplu transferde en çok belge |
| `picking_properties_definition` | jsonb |  | Transferlerdeki ek alanların tanımı |
| `analytic_costs` | boolean |  | Maliyet projeye yazılsın mı? [`project_stock_account` modülü] |
| `dispatch_management` | boolean |  | Sevkiyat planlaması kullanılsın mı? [`stock_fleet` modülü] |
| `barcode` | varchar |  | Barkod |
| `allocated_location_id` | integer |  | Siparişe ayrılan malın konumu |
| `set_package_type` | boolean |  | Paket türü sorulsun mu? |
| `reservation_days_before_priority` | integer |  | Acil belgelerde kaç gün önce rezerve edileceği |
| `auto_show_allocation_report` | boolean |  | Dağıtım raporu kendiliğinden açılsın mı? |
| `auto_print_delivery_slip` | boolean |  | Sevk irsaliyesi kendiliğinden yazdırılsın mı? |
| `auto_print_return_slip` | boolean |  | İade belgesi kendiliğinden yazdırılsın mı? |
| `auto_print_product_labels` | boolean |  | Ürün etiketleri kendiliğinden yazdırılsın mı? |
| `product_label_format` | varchar |  | Ürün etiketi biçimi |
| `auto_print_lot_labels` | boolean |  | Lot etiketleri kendiliğinden yazdırılsın mı? |
| `lot_label_format` | varchar |  | Lot etiketi biçimi |
| `auto_print_reception_report` | boolean |  | Dağıtım raporu kendiliğinden yazdırılsın mı? |
| `auto_print_reception_report_labels` | boolean |  | Dağıtım etiketleri kendiliğinden yazdırılsın mı? |
| `auto_print_packages` | boolean |  | Paket listesi kendiliğinden yazdırılsın mı? |
| `auto_print_package_label` | boolean |  | Paket etiketi kendiliğinden yazdırılsın mı? |
| `package_label_to_print` | varchar |  | Paket etiketi biçimi (pdf: PDF, zpl: Etiket yazıcısı) |
| `batch_group_by_partner` | boolean |  | Toplu transfer cariye göre mi ayrılsın? |
| `batch_group_by_destination` | boolean |  | Toplu transfer hedef ülkeye göre mi ayrılsın? |
| `batch_group_by_src_loc` | boolean |  | Toplu transfer çıkış konumuna göre mi ayrılsın? |
| `batch_group_by_dest_loc` | boolean |  | Toplu transfer giriş konumuna göre mi ayrılsın? |
| `batch_group_by_carrier` | boolean |  | Toplu transfer teslimat yöntemine göre mi ayrılsın? [`stock_delivery` modülü] |
| `batch_max_weight` | integer |  | Toplu transferde en yüksek ağırlık [`stock_delivery` modülü] |
| `batch_auto_confirm` | boolean |  | Toplu transfer kendiliğinden onaylansın mı? |
| `batch_properties_definition` | jsonb |  | Toplu transferlerdeki ek alanların tanımı |
| `wave_group_by_product` | boolean |  | Toplama dalgası ürüne göre mi ayrılsın? |
| `wave_group_by_category` | boolean |  | Toplama dalgası ürün kategorisine göre mi ayrılsın? |
| `wave_group_by_location` | boolean |  | Toplama dalgası konuma göre mi ayrılsın? |
| `wave_group_by_date` | boolean |  | Toplama dalgası tarihe göre mi ayrılsın? |
| `wave_date_granularity` | varchar |  | Dalgada tarih aralığı (day: Gün, week: Hafta) |
| `use_create_components_lots` | boolean |  | Bileşenler için yeni lot açılabilir mi? [`mrp` modülü] |
| `auto_confirm_production` | boolean |  | Üretim emri kendiliğinden onaylansın mı? [`mrp` modülü] |
| `auto_print_done_production_order` | boolean |  | Biten üretim emri yazdırılsın mı? [`mrp` modülü] |
| `auto_print_done_mrp_product_labels` | boolean |  | Üretilen ürünün etiketi yazdırılsın mı? [`mrp` modülü] |
| `mrp_product_label_to_print` | varchar |  | Üretimde ürün etiketi biçimi [`mrp` modülü] |
| `auto_print_done_mrp_lot` | boolean |  | Üretilen lotun etiketi yazdırılsın mı? [`mrp` modülü] |
| `done_mrp_lot_label_to_print` | varchar |  | Üretilen lot etiketinin biçimi [`mrp` modülü] |
| `auto_print_mrp_reception_report` | boolean |  | Üretimde dağıtım raporu yazdırılsın mı? [`mrp` modülü] |
| `auto_print_mrp_reception_report_labels` | boolean |  | Üretimde dağıtım etiketleri yazdırılsın mı? [`mrp` modülü] |
| `auto_print_generated_mrp_lot` | boolean |  | Lot numarası oluşunca etiketi yazdırılsın mı? [`mrp` modülü] |
| `generated_mrp_lot_label_to_print` | varchar |  | Oluşan lot etiketinin biçimi [`mrp` modülü] |
| `wo_properties_definition` | jsonb |  | İş emirlerindeki ek alanların tanımı [`mrp` modülü] |
| `auto_print_cmr_report` | boolean |  | CMR taşıma belgesi yazdırılsın mı? [`stock_fleet` modülü] |
| `default_product_location_src_id` | integer |  | Onarılan ürünün alındığı konum [`repair` modülü] |
| `default_product_location_dest_id` | integer |  | Onarılan ürünün konduğu konum [`repair` modülü] |
| `default_remove_location_dest_id` | integer |  | Sökülen parçaların konumu [`repair` modülü] |
| `default_recycle_location_dest_id` | integer |  | Geri kazanılan parçaların konumu [`repair` modülü] |
| `repair_properties_definition` | jsonb |  | Onarım emirlerindeki ek alanların tanımı [`repair` modülü] |
| `auto_print_carrier_labels` | boolean |  | Kargo etiketleri yazdırılsın mı? [`stock_delivery` modülü] |
| `auto_print_export_documents` | boolean |  | İhracat belgeleri yazdırılsın mı? [`stock_delivery` modülü] |
| `sequence_id` | integer |  | Numara serisi |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `code`, `move_type`, `default_location_src_id`, `default_location_dest_id`, `reservation_method`, `create_backorder`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `default_location_src_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `default_location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `return_picking_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `allocated_location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `default_product_location_src_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `default_product_location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `default_remove_location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `default_recycle_location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`picking_type_favorite_user_rel`](25-iliski-tablolari.md#picking_type_favorite_user_rel) (`picking_type_id`, `user_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`product_category_stock_picking_type_rel`](25-iliski-tablolari.md#product_category_stock_picking_type_rel) (`stock_picking_type_id`, `product_category_id` → [`product_category`](08-urun.md#product_category)); [`stock_location_stock_picking_type_rel`](25-iliski-tablolari.md#stock_location_stock_picking_type_rel) (`stock_picking_type_id`, `stock_location_id` → [`stock_location`](#stock_location)); [`dock_location_stock_picking_type_rel`](25-iliski-tablolari.md#dock_location_stock_picking_type_rel) (`stock_picking_type_id`, `stock_location_id` → [`stock_location`](#stock_location))

## stock_picking_batch

Toplu transferler ve toplama dalgaları

> Odoo modeli `stock.picking.batch`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `state` | varchar |  | Durum (draft: Taslak, in_progress: Sürüyor, done: Yapıldı, cancel: İptal) |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `is_wave` | boolean |  | Toplama dalgası mı? |
| `vehicle_category_id` | integer |  | Araç kategorisi [`stock_fleet` modülü] |
| `dock_id` | integer |  | Yükleme yeri [`stock_fleet` modülü] |
| `description` | varchar |  | Açıklama |
| `priority` | varchar |  | Öncelik |
| `picking_type_id` | integer |  | Stok işlem türü |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `vehicle_id` | integer |  | Araç [`stock_fleet` modülü] |
| `driver_id` | integer |  | Sürücü (kişi kaydı) [`stock_fleet` modülü] |
| `end_date` | timestamp |  | Bitiş tarihi [`stock_fleet` modülü] |
| `company_id` | integer |  | Şirket |
| `properties` | jsonb |  | Kullanıcının tanımladığı ek alanların değerleri |

**Boş olamaz:** `name`, `state`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `vehicle_category_id` | [`fleet_vehicle_model_category`](12-filo.md#fleet_vehicle_model_category) | `fleet_vehicle_model_category.id` alanına eşit |
| `dock_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_location

Stok konumları (depo içi yer, müşteri, tedarikçi, sayım farkı)

> Odoo modeli `stock.location`, `stock` modülüyle gelir.

> Eldeki stok için `usage = 'internal'` koşulunu kullanın. Müşteri ve tedarikçi de birer konumdur; mal çıkışı `internal` konumdan `customer` konumuna harekettir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Konum adı |
| `complete_name` | varchar |  | Üst konumlarla birlikte tam ad (ör. WH/Stock/Raf 1) |
| `usage` | varchar |  | Tür (internal: Depo içi, view: Üst başlık, customer: Müşteri, supplier: Tedarikçi, inventory: Sayım farkı ve fire, production: Üretim, transit: Yolda) |
| `location_id` | integer |  | Üst konum |
| `warehouse_id` | integer |  | Konumun deposu |
| `replenish_location` | boolean |  | İkmal yapılan konum mu? |
| `barcode` | varchar |  | Barkod |
| `cyclic_inventory_frequency` | integer |  | Kaç günde bir sayılacağı |
| `last_inventory_date` | date |  | Son sayım tarihi |
| `next_inventory_date` | date |  | Sonraki sayım tarihi |
| `valuation_account_id` | integer |  | Stok değerleme hesabı [`stock_account` modülü] |
| `company_id` | integer |  | Şirket; boşsa ortak konum |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `removal_strategy_id` | integer |  | Stoktan çıkış yöntemi |
| `storage_category_id` | integer |  | Depolama kategorisi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `usage`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `valuation_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `removal_strategy_id` | [`product_removal`](#product_removal) | `product_removal.id` alanına eşit |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | `stock_storage_category.id` alanına eşit |

## stock_warehouse

Depolar

> Odoo modeli `stock.warehouse`, `stock` modülüyle gelir.

> Depo tanımıdır, stok tutmaz. Stok konumlarda (`stock_location`) durur; deponun ana stok konumu `lot_stock_id` alanındadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Kısa ad (ör. WH) |
| `partner_id` | integer |  | Deponun adresi |
| `view_location_id` | integer |  | Deponun kök konumu |
| `lot_stock_id` | integer |  | Ana stok konumu |
| `reception_steps` | varchar |  | Teslim alma (one_step: Tek adım, two_steps: İki adım, three_steps: Kalite kontrollü üç adım) |
| `delivery_steps` | varchar |  | Sevkiyat (ship_only: Tek adım, pick_ship: Topla ve sevk et, pick_pack_ship: Topla, paketle, sevk et) |
| `wh_input_stock_loc_id` | integer |  | Giriş konumu |
| `wh_qc_stock_loc_id` | integer |  | Kalite kontrol konumu |
| `wh_output_stock_loc_id` | integer |  | Çıkış konumu |
| `wh_pack_stock_loc_id` | integer |  | Paketleme konumu |
| `in_type_id` | integer |  | Teslim alma işlem türü |
| `out_type_id` | integer |  | Sevkiyat işlem türü |
| `int_type_id` | integer |  | Depo içi transfer işlem türü |
| `pick_type_id` | integer |  | Toplama işlem türü |
| `pack_type_id` | integer |  | Paketleme işlem türü |
| `qc_type_id` | integer |  | Kalite kontrol işlem türü |
| `store_type_id` | integer |  | Yerleştirme işlem türü |
| `xdock_type_id` | integer |  | Çapraz sevkiyat işlem türü |
| `reception_route_id` | integer |  | Teslim alma rotası |
| `delivery_route_id` | integer |  | Sevkiyat rotası |
| `mto_pull_id` | integer |  | Siparişe özel temin kuralı |
| `manufacture_steps` | varchar |  | Üretim adımları (mrp_one_step: Tek adım, pbm: Topla ve üret, pbm_sam: Topla, üret, stoğa al) [`mrp` modülü] |
| `manu_type_id` | integer |  | Üretim işlem türü [`mrp` modülü] |
| `manufacture_pull_id` | integer |  | Üretim kuralı [`mrp` modülü] |
| `buy_pull_id` | integer |  | Satınalma kuralı [`purchase_stock` modülü] |
| `pos_type_id` | integer |  | Satış noktası işlem türü [`pos_stock` modülü] |
| `repair_type_id` | integer |  | Onarım işlem türü [`repair` modülü] |
| `subcontracting_to_resupply` | boolean |  | Fasoncuya malzeme gönderilsin mi? [`mrp_subcontracting` modülü] |
| `pbm_loc_id` | integer |  | Üretim öncesi konumu [`mrp` modülü] |
| `sam_loc_id` | integer |  | Üretim sonrası konumu [`mrp` modülü] |
| `manufacture_mto_pull_id` | integer |  | Siparişe özel üretim kuralı [`mrp` modülü] |
| `pbm_mto_pull_id` | integer |  | Üretim öncesi toplama kuralı [`mrp` modülü] |
| `sam_rule_id` | integer |  | Üretim sonrası stoğa alma kuralı [`mrp` modülü] |
| `pbm_type_id` | integer |  | Üretim öncesi toplama işlem türü [`mrp` modülü] |
| `sam_type_id` | integer |  | Üretim sonrası stoğa alma işlem türü [`mrp` modülü] |
| `pbm_route_id` | integer |  | Üretim öncesi toplama rotası [`mrp` modülü] |
| `subcontracting_mto_pull_id` | integer |  | Siparişe özel fason kuralı [`mrp_subcontracting` modülü] |
| `subcontracting_pull_id` | integer |  | Stoktan fason kuralı [`mrp_subcontracting` modülü] |
| `subcontracting_route_id` | integer |  | Fasoncuya ikmal rotası [`mrp_subcontracting` modülü] |
| `subcontracting_type_id` | integer |  | Fason işlem türü [`mrp_subcontracting` modülü] |
| `subcontracting_resupply_type_id` | integer |  | Fasoncuya malzeme gönderme işlem türü [`mrp_subcontracting` modülü] |
| `repair_mto_pull_id` | integer |  | Siparişe özel onarım kuralı [`repair` modülü] |
| `subcontracting_dropshipping_pull_id` | integer |  | Fasoncuya doğrudan sevkiyat kuralı [`mrp_subcontracting_dropshipping` modülü] |
| `opening_hours` | integer |  | Mağazadan teslim saatleri [`website_sale_collect` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `code`, `view_location_id`, `lot_stock_id`, `reception_steps`, `delivery_steps`, `manufacture_steps`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `view_location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `lot_stock_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `wh_input_stock_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `wh_qc_stock_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `wh_output_stock_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `wh_pack_stock_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `in_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `out_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `int_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `pick_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `pack_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `qc_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `store_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `xdock_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `reception_route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `delivery_route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `mto_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `manu_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `manufacture_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `buy_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `pos_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `repair_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `pbm_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `sam_loc_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `manufacture_mto_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `pbm_mto_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `sam_rule_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `pbm_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `sam_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `pbm_route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `subcontracting_mto_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `subcontracting_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `subcontracting_route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `subcontracting_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `subcontracting_resupply_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `repair_mto_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `subcontracting_dropshipping_pull_id` | [`stock_rule`](#stock_rule) | `stock_rule.id` alanına eşit |
| `opening_hours` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_route_warehouse`](25-iliski-tablolari.md#stock_route_warehouse) (`warehouse_id`, `route_id` → [`stock_route`](#stock_route)); [`stock_wh_resupply_table`](25-iliski-tablolari.md#stock_wh_resupply_table) (`supplied_wh_id`, `supplier_wh_id` → [`stock_warehouse`](#stock_warehouse))

## stock_lot

Lot ve seri numaraları

> Odoo modeli `stock.lot`, `stock` modülüyle gelir.

> İzleme türünü ürün şablonunun `tracking` alanı söyler. Lotun stoku `stock_quant` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Lot veya seri numarası |
| `product_id` | integer |  | Ürün varyantı |
| `ref` | varchar |  | Dahili referans |
| `expiration_date` | timestamp |  | Son kullanma tarihi [`product_expiry` modülü] |
| `use_date` | timestamp |  | Tavsiye edilen tüketim tarihi [`product_expiry` modülü] |
| `removal_date` | timestamp |  | Stoktan çıkarma tarihi [`product_expiry` modülü] |
| `alert_date` | timestamp |  | Uyarı tarihi [`product_expiry` modülü] |
| `product_expiry_reminded` | boolean |  | Son kullanma hatırlatması yapıldı mı? [`product_expiry` modülü] |
| `standard_price` | jsonb |  | Lotun birim maliyeti [şirkete göre, `stock_account` modülü] |
| `location_id` | integer |  | Lotun bulunduğu tek konum; dağınıksa boş |
| `note` | text |  | Not |
| `lot_properties` | jsonb |  | Lota özel ek alanların değerleri |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `product_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_partner_stock_lot_rel`](25-iliski-tablolari.md#res_partner_stock_lot_rel) (`stock_lot_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## stock_package

Paket ve paletler

> Odoo modeli `stock.package`, `stock` modülüyle gelir.

> 19.0'da adı `stock_quant_package` yerine `stock_package` oldu.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Paket numarası |
| `parent_package_id` | integer |  | İçinde bulunduğu paket |
| `package_dest_id` | integer |  | Gireceği paket |
| `pack_date` | date |  | Paketleme tarihi |
| `location_id` | integer |  | Paketin konumu |
| `complete_name` | varchar |  | Üst kayıtlarla birlikte tam ad |
| `package_type_id` | integer |  | Paket türü |
| `shipping_weight` | double precision |  | Sevk ağırlığı |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_package_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `package_dest_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `package_type_id` | [`stock_package_type`](#stock_package_type) | `stock_package_type.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_package_type

Paket türleri ve ölçüleri

> Odoo modeli `stock.package.type`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `height` | double precision |  | Yükseklik |
| `width` | double precision |  | Genişlik |
| `packaging_length` | double precision |  | Uzunluk |
| `base_weight` | double precision |  | Boş ağırlık |
| `package_use` | varchar |  | Kullanımı (disposable: Tek kullanımlık, reusable: Tekrar kullanılır) |
| `shipper_package_code` | varchar |  | Kargo firmasındaki kod [`stock_delivery` modülü] |
| `package_carrier_type` | varchar |  | Kargo firması [`stock_delivery` modülü] |
| `sequence_id` | integer |  | Numara serisi |
| `max_weight` | double precision |  | En yüksek ağırlık |
| `barcode` | varchar |  | Barkod |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `package_use`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_package_type_stock_route_rel`](25-iliski-tablolari.md#stock_package_type_stock_route_rel) (`stock_package_type_id`, `stock_route_id` → [`stock_route`](#stock_route))

## stock_package_history

Paket hareketlerinin geçmişi

> Odoo modeli `stock.package.history`, `stock` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `package_name` | varchar |  | Paket numarası |
| `parent_orig_id` | integer |  | Önceki üst paket |
| `parent_dest_id` | integer |  | Yeni üst paket |
| `outermost_dest_id` | integer |  | En dıştaki paket |
| `parent_orig_name` | varchar |  | Önceki üst paketin numarası |
| `parent_dest_name` | varchar |  | Yeni üst paketin numarası |
| `location_id` | integer |  | Stok konumu |
| `location_dest_id` | integer |  | Hedef stok konumu |
| `package_id` | integer |  | Paket |
| `production_id` | integer |  | Üretim emri [`mrp` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `package_name`, `package_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_orig_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `parent_dest_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `outermost_dest_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `package_id` | [`stock_package`](#stock_package) | `stock_package.id` alanına eşit |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_package_history_stock_picking_rel`](25-iliski-tablolari.md#stock_package_history_stock_picking_rel) (`stock_package_history_id`, `stock_picking_id` → [`stock_picking`](#stock_picking))

## stock_route

Stok rotaları

> Odoo modeli `stock.route`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `product_selectable` | boolean |  | Üründe seçilebilir mi? |
| `product_categ_selectable` | boolean |  | Kategoride seçilebilir mi? |
| `warehouse_selectable` | boolean |  | Depoda seçilebilir mi? |
| `package_type_selectable` | boolean |  | Paket türünde seçilebilir mi? |
| `sale_selectable` | boolean |  | Satış satırında seçilebilir mi? [`sale_stock` modülü] |
| `shipping_selectable` | boolean |  | Teslimat yönteminde seçilebilir mi? [`stock_delivery` modülü] |
| `supplied_wh_id` | integer |  | İkmal edilen depo |
| `supplier_wh_id` | integer |  | İkmal eden depo |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `supplied_wh_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `supplier_wh_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_route_product`](25-iliski-tablolari.md#stock_route_product) (`route_id`, `product_id` → [`product_template`](08-urun.md#product_template)); [`stock_route_categ`](25-iliski-tablolari.md#stock_route_categ) (`route_id`, `categ_id` → [`product_category`](08-urun.md#product_category)); [`stock_route_warehouse`](25-iliski-tablolari.md#stock_route_warehouse) (`route_id`, `warehouse_id` → [`stock_warehouse`](#stock_warehouse))

## stock_rule

Stok kuralları (çekme, itme, satınalma, üretim)

> Odoo modeli `stock.rule`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `action` | varchar |  | Kuralın yaptığı iş (pull: Çek, push: İt, pull_push: Çek ve it, buy: Satın al, manufacture: Üret) |
| `location_src_id` | integer |  | Kaynak konum |
| `location_dest_id` | integer |  | Hedef konum |
| `location_dest_from_rule` | boolean |  | Hedef konum kuraldan mı alınsın? |
| `partner_address_id` | integer |  | Adres |
| `propagate_carrier` | boolean |  | Teslimat yöntemi sonraki belgeye geçsin mi? |
| `delay` | integer |  | Süre (gün) |
| `auto` | varchar |  | Otomatik hareket (manual: Ayrı işlem, transparent: Adım eklemeden) |
| `route_sequence` | integer |  | Rotanın sırası |
| `push_domain` | varchar |  | İtme kuralının geçerli olduğu hareketlerin süzgeci |
| `route_id` | integer |  | Stok rotası |
| `procure_method` | varchar |  | Temin yöntemi (make_to_stock: Stoktan, make_to_order: Siparişe özel, mts_else_mto: Stok yoksa siparişe özel) |
| `picking_type_id` | integer |  | Stok işlem türü |
| `propagate_cancel` | boolean |  | İptal sonraki harekete yansısın mı? |
| `warehouse_id` | integer |  | Depo |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `action`, `location_dest_id`, `auto`, `route_id`, `procure_method`, `picking_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `location_src_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `partner_address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_warehouse_orderpoint

Asgari ve azami stok kuralları (ikmal)

> Odoo modeli `stock.warehouse.orderpoint`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kural numarası |
| `bom_id` | integer |  | Kullanılacak reçete [`mrp` modülü] |
| `product_id` | integer |  | Ürün varyantı |
| `trigger` | varchar |  | Çalışma biçimi (auto: Otomatik, manual: Elle) |
| `product_min_qty` | numeric |  | En az stok |
| `product_max_qty` | numeric |  | En çok stok |
| `qty_to_order_computed` | numeric |  | Hesaplanan sipariş miktarı |
| `qty_to_order_manual` | numeric |  | Elle girilen sipariş miktarı |
| `daily_demand` | numeric |  | Günlük ihtiyaç |
| `min_max_based_on` | varchar |  | En az ve en çok stokun hesaplandığı dönem. Değerler: `one_week`, `one_month`, `three_months`, `one_year`, `last_year`, `last_year_2`, `last_year_3`, `last_year_quarter`, `custom` |
| `snoozed_until` | date |  | Ertelendiği tarih |
| `deadline_date` | date |  | En geç sipariş tarihi |
| `replenishment_uom_id` | integer |  | Sipariş katı |
| `supplier_id` | integer |  | Tedarikçi fiyat satırı [`purchase_stock` modülü] |
| `min_max_based_on_factor` | integer |  | Hesaplanan ihtiyaca uygulanan yüzde |
| `warehouse_id` | integer |  | Depo |
| `location_id` | integer |  | Stok konumu |
| `route_id` | integer |  | Stok rotası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `product_id`, `trigger`, `product_min_qty`, `product_max_qty`, `daily_demand`, `min_max_based_on`, `min_max_based_on_factor`, `warehouse_id`, `location_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | `mrp_bom.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `replenishment_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `supplier_id` | [`product_supplierinfo`](08-urun.md#product_supplierinfo) | `product_supplierinfo.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `location_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `route_id` | [`stock_route`](#stock_route) | `stock_route.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_putaway_rule

Yerleştirme kuralları

> Odoo modeli `stock.putaway.rule`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `location_in_id` | integer |  | Malın geldiği konum |
| `location_out_id` | integer |  | Yerleştirileceği alt konum |
| `sublocation` | varchar |  | Alt konum seçimi (no: Yok, last_used: Son kullanılan, closest_location: En yakın) |
| `category_id` | integer |  | Kategori |
| `storage_category_id` | integer |  | Depolama kategorisi |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `location_in_id`, `location_out_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `location_in_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `location_out_id` | [`stock_location`](#stock_location) | `stock_location.id` alanına eşit |
| `category_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | `stock_storage_category.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_package_type_stock_putaway_rule_rel`](25-iliski-tablolari.md#stock_package_type_stock_putaway_rule_rel) (`stock_putaway_rule_id`, `stock_package_type_id` → [`stock_package_type`](#stock_package_type))

## stock_storage_category

Depolama kategorileri

> Odoo modeli `stock.storage.category`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `allow_new_product` | varchar |  | Yeni ürün (empty: Boşsa, same: Aynı ürünse, mixed: Karışık olabilir) |
| `max_weight` | numeric |  | En yüksek ağırlık |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `allow_new_product`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## stock_storage_category_capacity

Depolama kategorisinin kapasitesi

> Odoo modeli `stock.storage.category.capacity`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `quantity` | double precision |  | En yüksek miktar |
| `storage_category_id` | integer |  | Depolama kategorisi |
| `package_type_id` | integer |  | Paket türü |

**Boş olamaz:** `quantity`, `storage_category_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | `stock_storage_category.id` alanına eşit |
| `package_type_id` | [`stock_package_type`](#stock_package_type) | `stock_package_type.id` alanına eşit |

## stock_reference

Stok belgelerini birbirine bağlayan referanslar

> Odoo modeli `stock.reference`, `stock` modülüyle gelir.

> 19.0'da `procurement_group` tablosunun yerine geldi.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Referans (ör. sipariş numarası) |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`stock_reference_move_rel`](25-iliski-tablolari.md#stock_reference_move_rel) (`reference_id`, `move_id` → [`stock_move`](#stock_move)); [`stock_reference_production_rel`](25-iliski-tablolari.md#stock_reference_production_rel) (`reference_id`, `production_id` → [`mrp_production`](10-uretim.md#mrp_production)); [`stock_reference_pos_order_rel`](25-iliski-tablolari.md#stock_reference_pos_order_rel) (`reference_id`, `pos_order_id` → [`pos_order`](17-satis-noktasi.md#pos_order)); [`stock_reference_purchase_rel`](25-iliski-tablolari.md#stock_reference_purchase_rel) (`reference_id`, `purchase_id` → [`purchase_order`](07-satinalma.md#purchase_order)); [`stock_reference_sale_rel`](25-iliski-tablolari.md#stock_reference_sale_rel) (`reference_id`, `sale_id` → [`sale_order`](05-satis.md#sale_order))

## stock_scrap_reason_tag

Hurda nedenleri

> Odoo modeli `stock.scrap.reason.tag`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## product_removal

Stoktan çıkış yöntemleri (FIFO, LIFO, FEFO gibi)

> Odoo modeli `product.removal`, `stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `method` | jsonb |  | Yöntemin teknik adı [çevrilebilir] |

**Boş olamaz:** `name`, `method`

## stock_landed_cost

Ek maliyet belgeleri (navlun, gümrük gibi)

> Odoo modeli `stock.landed.cost`, `stock_landed_costs` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Belge numarası |
| `date` | date |  | Tarih |
| `state` | varchar |  | Durum (draft: Taslak, done: Kaydedildi, cancel: İptal) |
| `target_model` | varchar |  | Uygulandığı belge (picking: Transfer, manufacturing: Üretim emri) |
| `account_journal_id` | integer |  | Yevmiye |
| `vendor_bill_id` | integer |  | Kaynak alış faturası |
| `amount_total` | numeric |  | Toplam ek maliyet |
| `description` | text |  | Açıklama |
| `account_move_id` | integer |  | Bağlı muhasebe belgesi |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `date`, `target_model`, `account_journal_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `vendor_bill_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_landed_cost_stock_picking_rel`](25-iliski-tablolari.md#stock_landed_cost_stock_picking_rel) (`stock_landed_cost_id`, `stock_picking_id` → [`stock_picking`](#stock_picking)); [`mrp_production_stock_landed_cost_rel`](25-iliski-tablolari.md#mrp_production_stock_landed_cost_rel) (`stock_landed_cost_id`, `mrp_production_id` → [`mrp_production`](10-uretim.md#mrp_production))

## stock_landed_cost_lines

Ek maliyet kalemleri

> Odoo modeli `stock.landed.cost.lines`, `stock_landed_costs` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `product_id` | integer |  | Ürün varyantı |
| `price_unit` | numeric |  | Maliyet tutarı |
| `split_method` | varchar |  | Dağıtım yöntemi (equal: Eşit, by_quantity: Miktara göre, by_current_cost_price: Maliyete göre, by_weight: Ağırlığa göre, by_volume: Hacme göre) |
| `cost_id` | integer |  | Ek maliyet belgesi |
| `account_id` | integer |  | Muhasebe hesabı |

**Boş olamaz:** `product_id`, `price_unit`, `split_method`, `cost_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `cost_id` | [`stock_landed_cost`](#stock_landed_cost) | `stock_landed_cost.id` alanına eşit |
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_product_stock_landed_cost_lines_rel`](25-iliski-tablolari.md#product_product_stock_landed_cost_lines_rel) (`stock_landed_cost_lines_id`, `product_product_id` → [`product_product`](08-urun.md#product_product))

## stock_valuation_adjustment_lines

Ek maliyetin ürünlere dağılımı

> Odoo modeli `stock.valuation.adjustment.lines`, `stock_landed_costs` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `move_id` | integer |  | Stok hareketi |
| `product_id` | integer |  | Ürün varyantı |
| `cost_line_id` | integer |  | Ek maliyet kalemi |
| `former_cost` | numeric |  | Önceki değer |
| `additional_landed_cost` | numeric |  | Eklenen maliyet |
| `final_cost` | numeric |  | Yeni değer |
| `cost_id` | integer |  | Ek maliyet belgesi |
| `quantity` | numeric |  | Miktar |
| `weight` | numeric |  | Ağırlık |
| `volume` | numeric |  | Hacim |

**Boş olamaz:** `product_id`, `cost_id`, `quantity`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](#stock_move) | `stock_move.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `cost_line_id` | [`stock_landed_cost_lines`](#stock_landed_cost_lines) | `stock_landed_cost_lines.id` alanına eşit |
| `cost_id` | [`stock_landed_cost`](#stock_landed_cost) | `stock_landed_cost.id` alanına eşit |

## delivery_carrier

Teslimat yöntemleri ve kargo firmaları

> Odoo modeli `delivery.carrier`, `delivery` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `product_id` | integer |  | Kargo hizmeti ürünü |
| `delivery_type` | varchar |  | Sağlayıcı (fixed: Sabit fiyat, base_on_rule: Kurala göre, in_store: Mağazadan teslim, gelato: Gelato) |
| `allow_cash_on_delivery` | boolean |  | Kapıda ödeme olsun mu? |
| `integration_level` | varchar |  | Kapsam (rate: Yalnızca fiyat, rate_and_ship: Fiyat ve sevkiyat) |
| `prod_environment` | boolean |  | Gerçek ortam mı? |
| `invoice_policy` | varchar |  | Kargo faturası (estimated: Tahminî tutar, real: Gerçek tutar) |
| `tracking_url` | varchar |  | Takip bağlantısı |
| `margin` | double precision |  | Kargo fiyatına eklenen oran |
| `fixed_margin` | double precision |  | Kargo fiyatına eklenen tutar |
| `free_over` | boolean |  | Belirli tutarın üstünde ücretsiz mi? |
| `amount` | double precision |  | Ücretsiz kargo sınırı |
| `max_volume` | double precision |  | En yüksek hacim |
| `carrier_description` | jsonb |  | Müşteriye gösterilen açıklama [çevrilebilir] |
| `shipping_insurance` | integer |  | Sigorta yüzdesi |
| `debug_logging` | boolean |  | Kargo bağlantısı günlüğe yazılsın mı? |
| `return_label_on_delivery` | boolean |  | Sevkiyatta iade etiketi de üretilsin mi? |
| `get_return_label_from_portal` | boolean |  | Müşteri iade etiketini portaldan alabilsin mi? |
| `enable_delivery_estimate` | boolean |  | Tahminî teslim tarihi gösterilsin mi? [`website_sale` modülü] |
| `delivery_estimate_lead_days` | integer |  | Tahminde hazırlık süresi (gün) [`website_sale` modülü] |
| `delivery_estimate_range_days` | integer |  | Tahminde tarih aralığı (gün) [`website_sale` modülü] |
| `delivery_calendar_id` | integer |  | Tahminde kullanılan çalışma takvimi [`website_sale` modülü] |
| `max_weight` | double precision |  | En yüksek ağırlık |
| `fixed_price` | double precision |  | Sabit fiyat |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_sale` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_sale` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `product_id`, `delivery_type`, `invoice_policy`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `delivery_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`delivery_carrier_country_rel`](25-iliski-tablolari.md#delivery_carrier_country_rel) (`carrier_id`, `country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country)); [`delivery_carrier_state_rel`](25-iliski-tablolari.md#delivery_carrier_state_rel) (`carrier_id`, `state_id` → [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state)); [`delivery_zip_prefix_rel`](25-iliski-tablolari.md#delivery_zip_prefix_rel) (`carrier_id`, `zip_prefix_id` → [`delivery_zip_prefix`](#delivery_zip_prefix)); [`product_tag_delivery_carrier_must_have_rel`](25-iliski-tablolari.md#product_tag_delivery_carrier_must_have_rel) (`delivery_carrier_id`, `product_tag_id` → [`product_tag`](08-urun.md#product_tag)); [`product_tag_delivery_carrier_excluded_rel`](25-iliski-tablolari.md#product_tag_delivery_carrier_excluded_rel) (`delivery_carrier_id`, `product_tag_id` → [`product_tag`](08-urun.md#product_tag)); [`stock_route_shipping`](25-iliski-tablolari.md#stock_route_shipping) (`shipping_id`, `route_id` → [`stock_route`](#stock_route)); [`delivery_carrier_stock_warehouse_rel`](25-iliski-tablolari.md#delivery_carrier_stock_warehouse_rel) (`delivery_carrier_id`, `stock_warehouse_id` → [`stock_warehouse`](#stock_warehouse))

## delivery_price_rule

Teslimat ücreti kuralları

> Odoo modeli `delivery.price.rule`, `delivery` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `variable` | varchar |  | Koşulun baktığı değer (weight: Ağırlık, volume: Hacim, wv: Ağırlık x hacim, price: Tutar, quantity: Miktar) |
| `operator` | varchar |  | Karşılaştırma işareti. Değerler: `==`, `<=`, `<`, `>=`, `>` |
| `max_value` | double precision |  | Karşılaştırılan değer |
| `list_base_price` | double precision |  | Sabit ücret |
| `list_price` | double precision |  | Birim başına eklenen ücret |
| `variable_factor` | varchar |  | Ek ücretin çarpılacağı değer. Değerler: `weight`, `volume`, `wv`, `price`, `quantity` |
| `carrier_id` | integer |  | Teslimat yöntemi |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `variable`, `operator`, `max_value`, `list_base_price`, `list_price`, `variable_factor`, `carrier_id`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](#delivery_carrier) | `delivery_carrier.id` alanına eşit |

## delivery_zip_prefix

Teslimat yapılan posta kodu ön ekleri

> Odoo modeli `delivery.zip.prefix`, `delivery` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ön ek |

**Boş olamaz:** `name`
