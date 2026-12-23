# Onarım ve Bakım Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`repair_order`](#repair_order) | Onarım emirleri | 27 |
| [`repair_service_line`](#repair_service_line) | Onarımda verilen hizmetler | 6 |
| [`repair_tags`](#repair_tags) | Onarım etiketleri | 2 |
| [`maintenance_equipment`](#maintenance_equipment) | Bakımı yapılan ekipmanlar | 28 |
| [`maintenance_equipment_category`](#maintenance_equipment_category) | Ekipman kategorileri | 7 |
| [`maintenance_request`](#maintenance_request) | Bakım istekleri | 24 |
| [`maintenance_stage`](#maintenance_stage) | Bakım aşamaları | 3 |
| [`maintenance_team`](#maintenance_team) | Bakım ekipleri | 5 |

## repair_order

Onarım emirleri

> Odoo modeli `repair.order`, `repair` modülüyle gelir.

> Takılan ve sökülen parçalar `stock_move` tablosunda `repair_id` ile bağlıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Onarım numarası |
| `move_id` | integer |  | Onarılan ürünün stok hareketi |
| `picking_id` | integer |  | Ürünün geldiği transfer |
| `product_id` | integer |  | Onarılan ürün |
| `partner_id` | integer |  | Müşteri |
| `state` | varchar |  | Durum (draft: Yeni, confirmed: Onaylı, done: Tamamlandı, cancel: İptal) |
| `user_id` | integer |  | Sorumlu |
| `priority` | varchar |  | Öncelik (0: Normal, 1: Acil) |
| `internal_notes` | text |  | İç notlar |
| `under_warranty` | boolean |  | Garanti kapsamında mı? |
| `schedule_date` | timestamp |  | Planlanan zaman |
| `product_qty` | numeric |  | Onarılan miktar |
| `sale_order_id` | integer |  | Satış siparişi |
| `product_location_src_id` | integer |  | Ürünün onarım öncesi konumu |
| `product_location_dest_id` | integer |  | Ürünün onarım sonrası konumu |
| `location_id` | integer |  | Parçaların alındığı konum |
| `location_dest_id` | integer |  | Takılan parçaların gittiği konum |
| `parts_location_id` | integer |  | Sökülen parçaların konumu |
| `recycle_location_id` | integer |  | Geri kazanılan parçaların konumu |
| `is_parts_available` | boolean |  | Bütün parçalar hazır mı? |
| `is_parts_late` | boolean |  | Geciken parça var mı? |
| `repair_properties` | jsonb |  | Ek alanların değerleri |
| `uom_id` | integer |  | Ölçü birimi |
| `lot_id` | integer |  | Lot veya seri numarası |
| `picking_type_id` | integer |  | Stok işlem türü |
| `sale_order_line_id` | integer |  | Satış sipariş satırı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `schedule_date`, `product_location_src_id`, `product_location_dest_id`, `location_id`, `location_dest_id`, `parts_location_id`, `recycle_location_id`, `picking_type_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `picking_id` | [`stock_picking`](09-stok.md#stock_picking) | `stock_picking.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `product_location_src_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `product_location_dest_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `parts_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `recycle_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `lot_id` | [`stock_lot`](09-stok.md#stock_lot) | `stock_lot.id` alanına eşit |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`repair_order_repair_tags_rel`](25-iliski-tablolari.md#repair_order_repair_tags_rel) (`repair_order_id`, `repair_tags_id` → [`repair_tags`](#repair_tags)); [`stock_reference_repair_rel`](25-iliski-tablolari.md#stock_reference_repair_rel) (`repair_id`, `reference_id` → [`stock_reference`](09-stok.md#stock_reference))

## repair_service_line

Onarımda verilen hizmetler

> Odoo modeli `repair.service.line`, `repair` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `repair_id` | integer |  | Onarım emri |
| `uom_id` | integer |  | Ölçü birimi |
| `quantity` | numeric |  | Miktar |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `uom_id`, `quantity`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `repair_id` | [`repair_order`](#repair_order) | `repair_order.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## repair_tags

Onarım etiketleri

> Odoo modeli `repair.tags`, `repair` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## maintenance_equipment

Bakımı yapılan ekipmanlar

> Odoo modeli `maintenance.equipment`, `maintenance` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ekipman adı [çevrilebilir] |
| `partner_id` | integer |  | Tedarikçi |
| `employee_id` | integer |  | Verildiği çalışan [`hr_maintenance` modülü] |
| `serial_no` | varchar |  | Seri numarası |
| `model` | varchar |  | Model |
| `category_id` | integer |  | Ekipman kategorisi |
| `partner_ref` | varchar |  | Tedarikçideki kod |
| `owner_user_id` | integer |  | Sahibi olan kullanıcı |
| `assign_date` | date |  | Verildiği tarih |
| `effective_date` | date |  | Kullanıma alındığı tarih |
| `warranty_date` | date |  | Garanti bitiş tarihi |
| `scrap_date` | date |  | Hurdaya ayrıldığı tarih |
| `equipment_assign_to` | varchar |  | Kime verildi? (department: Departman, employee: Çalışan, vehicle: Araç, other: Diğer) |
| `department_id` | integer |  | Verildiği departman [`hr_maintenance` modülü] |
| `maintenance_count` | integer |  | Bakım sayısı |
| `maintenance_open_count` | integer |  | Açık bakım sayısı |
| `expected_mtbf` | integer |  | Arızalar arası beklenen süre (gün) |
| `location_id` | integer |  | Stok konumu [`stock_maintenance` modülü] |
| `cost` | double precision |  | Alış bedeli |
| `equipment_properties` | jsonb |  | Ek alanların değerleri |
| `equipment_req_properties_definition` | jsonb |  | Bakım isteklerindeki ek alanların tanımı |
| `maintenance_team_id` | integer |  | Bakım ekibi |
| `technician_user_id` | integer |  | Teknisyen |
| `note` | text |  | Not |
| `vehicle_id` | integer |  | Araç [`fleet_maintenance` modülü] |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `effective_date`, `equipment_assign_to`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `category_id` | [`maintenance_equipment_category`](#maintenance_equipment_category) | `maintenance_equipment_category.id` alanına eşit |
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `maintenance_team_id` | [`maintenance_team`](#maintenance_team) | `maintenance_team.id` alanına eşit |
| `technician_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## maintenance_equipment_category

Ekipman kategorileri

> Odoo modeli `maintenance.equipment.category`, `maintenance` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `technician_user_id` | integer |  | Sorumlu teknisyen |
| `equipment_properties_definition` | jsonb |  | Ekipmanlardaki ek alanların tanımı |
| `note` | jsonb |  | Not [çevrilebilir] |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `technician_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## maintenance_request

Bakım istekleri

> Odoo modeli `maintenance.request`, `maintenance` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | İsteğin konusu |
| `employee_id` | integer |  | Çalışan [`hr_maintenance` modülü] |
| `state` | varchar |  | Durum (normal: Sürüyor, changes_requested: Değişiklik istendi, approved: Onaylandı, done: Tamamlandı, cancelled: İptal) |
| `owner_user_id` | integer |  | İsteği açan kullanıcı |
| `equipment_id` | integer |  | Ekipman |
| `stage_id` | integer |  | Aşama |
| `priority` | varchar |  | Öncelik. Değerler: `0`, `1`, `2`, `3` |
| `maintenance_type` | varchar |  | Tür (corrective: Arıza, preventive: Önleyici) |
| `schedule_date` | timestamp |  | Planlanan başlangıç |
| `schedule_end` | timestamp |  | Planlanan bitiş |
| `duration` | double precision |  | Süre (saat) |
| `close_date` | date |  | Kapanış tarihi |
| `recurring_maintenance` | boolean |  | Tekrarlı mı? |
| `description` | text |  | Açıklama |
| `instruction_text` | text |  | Talimat metni |
| `equipment_req_properties` | jsonb |  | Ek alanların değerleri |
| `category_id` | integer |  | Kategori |
| `maintenance_team_id` | integer |  | Bakım ekibi |
| `repeat_interval` | integer |  | Tekrar aralığı |
| `repeat_unit` | varchar |  | Tekrar aralığının birimi. Değerler: `day`, `week`, `month`, `year` |
| `repeat_type` | varchar |  | Tekrarın bitişi (forever: Sürekli, until: Tarihe kadar) |
| `repeat_until` | date |  | Tekrarın bittiği tarih |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `state`, `maintenance_team_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `equipment_id` | [`maintenance_equipment`](#maintenance_equipment) | `maintenance_equipment.id` alanına eşit |
| `stage_id` | [`maintenance_stage`](#maintenance_stage) | `maintenance_stage.id` alanına eşit |
| `category_id` | [`maintenance_equipment_category`](#maintenance_equipment_category) | `maintenance_equipment_category.id` alanına eşit |
| `maintenance_team_id` | [`maintenance_team`](#maintenance_team) | `maintenance_team.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`maintenance_request_res_users_rel`](25-iliski-tablolari.md#maintenance_request_res_users_rel) (`maintenance_request_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## maintenance_stage

Bakım aşamaları

> Odoo modeli `maintenance.stage`, `maintenance` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`maintenance_stage_maintenance_team_rel`](25-iliski-tablolari.md#maintenance_stage_maintenance_team_rel) (`maintenance_stage_id`, `maintenance_team_id` → [`maintenance_team`](#maintenance_team))

## maintenance_team

Bakım ekipleri

> Odoo modeli `maintenance.team`, `maintenance` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `alias_id` | integer |  | Bağlı e-posta takma adı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `alias_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`maintenance_team_users_rel`](25-iliski-tablolari.md#maintenance_team_users_rel) (`maintenance_team_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))
