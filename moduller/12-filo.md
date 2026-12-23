# Filo Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`fleet_vehicle`](#fleet_vehicle) | Araçlar | 45 |
| [`fleet_vehicle_assignation_log`](#fleet_vehicle_assignation_log) | Araç sürücü geçmişi | 5 |
| [`fleet_vehicle_log_contract`](#fleet_vehicle_log_contract) | Araç sözleşmeleri (kira, sigorta) | 16 |
| [`fleet_vehicle_log_services`](#fleet_vehicle_log_services) | Araç bakım ve hizmet kayıtları | 19 |
| [`fleet_service_type`](#fleet_service_type) | Araç hizmet ve sözleşme türleri | 3 |
| [`fleet_vehicle_model`](#fleet_vehicle_model) | Araç modelleri | 21 |
| [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | Araç markaları | 3 |
| [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | Araç kategorileri | 4 |
| [`fleet_vehicle_odometer`](#fleet_vehicle_odometer) | Kilometre kayıtları | 5 |
| [`fleet_vehicle_state`](#fleet_vehicle_state) | Araç durumları | 3 |
| [`fleet_vehicle_tag`](#fleet_vehicle_tag) | Araç etiketleri | 2 |

## fleet_vehicle

Araçlar

> Odoo modeli `fleet.vehicle`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Araç adı (marka, model, plaka) |
| `license_plate` | varchar |  | Plaka |
| `vin_sn` | varchar |  | Şasi numarası |
| `driver_id` | integer |  | Sürücü |
| `future_driver_id` | integer |  | Sonraki sürücü |
| `manager_id` | integer |  | Filo sorumlusu |
| `state_id` | integer |  | Araç durumu |
| `model_id` | integer |  | Araç modeli |
| `trailer_hook` | boolean |  | Çeki demiri var mı? |
| `next_assignation_date` | date |  | Boşa çıkacağı tarih |
| `order_date` | date |  | Sipariş tarihi |
| `acquisition_date` | date |  | Tescil tarihi |
| `write_off_date` | date |  | Kayıttan çıkış tarihi |
| `odometer_unit` | varchar |  | Kilometre sayacının birimi (kilometers: km, miles: mil) |
| `fuel_type` | varchar |  | Yakıt türü (diesel: Dizel, gasoline: Benzin, full_hybrid: Hibrit, plug_in_hybrid_diesel: Şarjlı dizel hibrit, plug_in_hybrid_gasoline: Şarjlı benzinli hibrit, cng: CNG, lpg: LPG, hydrogen: Hidrojen, electric: Elektrik) |
| `co2` | double precision |  | CO2 salımı |
| `car_value` | double precision |  | Katalog değeri (vergi dahil) |
| `net_car_value` | double precision |  | Alış bedeli |
| `residual_value` | double precision |  | Kalan değer |
| `plan_to_change_vehicle` | boolean |  | Değiştirilmesi planlanıyor mu? |
| `color` | varchar |  | Renk (metin) |
| `location` | varchar |  | Bulunduğu yer (metin) |
| `vehicle_properties` | jsonb |  | Ek alanların değerleri |
| `future_driver_employee_id` | integer |  | Sonraki sürücü (çalışan) [`hr_fleet` modülü] |
| `co2_emission_unit` | varchar |  | CO2 salımının birimi. Değerler: `g/km`, `g/mi` |
| `frame_type` | varchar |  | Bisiklet kadro türü (diamant: Elmas, trapez: Trapez, wave: Dalga) |
| `frame_size` | double precision |  | Bisiklet kadro ölçüsü |
| `description` | text |  | Açıklama |
| `brand_id` | integer |  | Marka |
| `contract_date_start` | date |  | Sözleşme başlangıç tarihi |
| `seats` | integer |  | Koltuk sayısı |
| `model_year` | varchar |  | Model yılı |
| `doors` | integer |  | Kapı sayısı |
| `transmission` | varchar |  | Vites türü (manual: Düz, automatic: Otomatik, semi_automatic: Yarı otomatik) |
| `power_unit` | varchar |  | Gücün birimi (power: kW, horsepower: Beygir) |
| `horsepower` | double precision |  | Beygir gücü |
| `power` | double precision |  | Güç |
| `co2_standard` | varchar |  | Emisyon standardı |
| `category_id` | integer |  | Kategori |
| `electric_assistance` | boolean |  | Elektrik destekli mi? |
| `vehicle_range` | integer |  | Menzil |
| `range_unit` | varchar |  | Menzilin birimi (km: Kilometre, mi: Mil) |
| `driver_employee_id` | integer |  | Sürücü olan çalışan [`hr_fleet` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `odometer_unit`, `co2_emission_unit`, `power_unit`, `range_unit`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `future_driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `state_id` | [`fleet_vehicle_state`](#fleet_vehicle_state) | `fleet_vehicle_state.id` alanına eşit |
| `model_id` | [`fleet_vehicle_model`](#fleet_vehicle_model) | `fleet_vehicle_model.id` alanına eşit |
| `future_driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | `fleet_vehicle_model_brand.id` alanına eşit |
| `category_id` | [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | `fleet_vehicle_model_category.id` alanına eşit |
| `driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`fleet_vehicle_vehicle_tag_rel`](25-iliski-tablolari.md#fleet_vehicle_vehicle_tag_rel) (`vehicle_tag_id`, `tag_id` → [`fleet_vehicle_tag`](#fleet_vehicle_tag))

## fleet_vehicle_assignation_log

Araç sürücü geçmişi

> Odoo modeli `fleet.vehicle.assignation.log`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `driver_id` | integer |  | Sürücü |
| `vehicle_id` | integer |  | Araç |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `driver_employee_id` | integer |  | Sürücü olan çalışan [`hr_fleet` modülü] |

**Boş olamaz:** `driver_id`, `vehicle_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## fleet_vehicle_log_contract

Araç sözleşmeleri (kira, sigorta)

> Odoo modeli `fleet.vehicle.log.contract`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Sözleşme adı |
| `date` | date |  | Tarih |
| `state` | varchar |  | Durum (futur: Yeni, open: Yürürlükte, expired: Süresi doldu, done: Tamamlandı, closed: Kapandı) |
| `user_id` | integer |  | Sorumlu |
| `cost_subtype_id` | integer |  | Sözleşme türü |
| `insurer_id` | integer |  | Sözleşme yapılan firma |
| `ins_ref` | varchar | 64 | Sözleşme numarası |
| `start_date` | date |  | Başlangıç tarihi |
| `expiration_date` | date |  | Bitiş tarihi |
| `amount` | numeric |  | Tek seferlik tutar |
| `cost_generated` | numeric |  | Tekrarlanan tutar |
| `cost_frequency` | varchar |  | Tekrar sıklığı (no: Yok, daily: Günlük, weekly: Haftalık, monthly: Aylık, yearly: Yıllık) |
| `vehicle_id` | integer |  | Araç |
| `notes` | text |  | Notlar |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `cost_frequency`, `vehicle_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `cost_subtype_id` | [`fleet_service_type`](#fleet_service_type) | `fleet_service_type.id` alanına eşit |
| `insurer_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`fleet_service_type_fleet_vehicle_log_contract_rel`](25-iliski-tablolari.md#fleet_service_type_fleet_vehicle_log_contract_rel) (`fleet_vehicle_log_contract_id`, `fleet_service_type_id` → [`fleet_service_type`](#fleet_service_type))

## fleet_vehicle_log_services

Araç bakım ve hizmet kayıtları

> Odoo modeli `fleet.vehicle.log.services`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `state` | varchar |  | Durum (new: Yeni, running: Sürüyor, done: Tamamlandı, cancelled: İptal) |
| `odometer_id` | integer |  | Kilometre kaydı |
| `purchaser_id` | integer |  | Sürücü |
| `inv_ref` | varchar |  | Firmanın belge numarası |
| `service_type_id` | integer |  | Hizmet türü |
| `purchaser_employee_id` | integer |  | Sürücü olan çalışan [`hr_fleet` modülü] |
| `vehicle_id` | integer |  | Araç |
| `model_id` | integer |  | Model kaydı |
| `brand_id` | integer |  | Marka |
| `manager_id` | integer |  | Yönetici |
| `amount` | numeric |  | Tutar |
| `description` | varchar |  | Açıklama |
| `date_from` | date |  | Başlangıç tarihi |
| `date_to` | date |  | Bitiş tarihi |
| `vendor_id` | integer |  | Tedarikçi |
| `notes` | text |  | Notlar |
| `account_move_line_id` | integer |  | Bağlı muhasebe kalemi [`account_fleet` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `service_type_id`, `vehicle_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `odometer_id` | [`fleet_vehicle_odometer`](#fleet_vehicle_odometer) | `fleet_vehicle_odometer.id` alanına eşit |
| `purchaser_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `service_type_id` | [`fleet_service_type`](#fleet_service_type) | `fleet_service_type.id` alanına eşit |
| `purchaser_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `model_id` | [`fleet_vehicle_model`](#fleet_vehicle_model) | `fleet_vehicle_model.id` alanına eşit |
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | `fleet_vehicle_model_brand.id` alanına eşit |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## fleet_service_type

Araç hizmet ve sözleşme türleri

> Odoo modeli `fleet.service.type`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `category` | varchar |  | Tür (contract: Sözleşme, service: Hizmet) |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `category`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## fleet_vehicle_model

Araç modelleri

> Odoo modeli `fleet.vehicle.model`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `vehicle_type` | varchar |  | Tür (car: Otomobil, bike: Bisiklet, other: Diğer) |
| `default_co2` | double precision |  | CO2 salımı |
| `default_fuel_type` | varchar |  | Yakıt türü. Değerler: `diesel`, `gasoline`, `full_hybrid`, `plug_in_hybrid_diesel`, `plug_in_hybrid_gasoline`, `cng`, `lpg`, `hydrogen`, `electric` |
| `drive_type` | varchar |  | Çekiş (fwd: Önden, rwd: Arkadan, awd: Dört çeker, 4wd: 4x4) |
| `vehicle_properties_definition` | jsonb |  | Araçlardaki ek alanların tanımı |
| `brand_id` | integer |  | Marka |
| `category_id` | integer |  | Kategori |
| `transmission` | varchar |  | Vites türü (manual: Düz, automatic: Otomatik, semi_automatic: Yarı otomatik) |
| `model_year` | varchar |  | Model yılı |
| `seats` | integer |  | Koltuk sayısı |
| `doors` | integer |  | Kapı sayısı |
| `co2_standard` | varchar |  | Emisyon standardı |
| `power` | double precision |  | Güç |
| `horsepower` | double precision |  | Beygir gücü |
| `electric_assistance` | boolean |  | Elektrik destekli mi? |
| `power_unit` | varchar |  | Gücün birimi (power: kW, horsepower: Beygir) |
| `vehicle_range` | integer |  | Menzil |
| `range_unit` | varchar |  | Menzilin birimi (km: Kilometre, mi: Mil) |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `vehicle_type`, `brand_id`, `power_unit`, `range_unit`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | `fleet_vehicle_model_brand.id` alanına eşit |
| `category_id` | [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | `fleet_vehicle_model_category.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`fleet_vehicle_model_vendors`](25-iliski-tablolari.md#fleet_vehicle_model_vendors) (`model_id`, `partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## fleet_vehicle_model_brand

Araç markaları

> Odoo modeli `fleet.vehicle.model.brand`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `model_count` | integer |  | Model sayısı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

## fleet_vehicle_model_category

Araç kategorileri

> Odoo modeli `fleet.vehicle.model.category`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `weight_capacity` | double precision |  | Taşıma ağırlığı [`stock_fleet` modülü] |
| `volume_capacity` | double precision |  | Taşıma hacmi [`stock_fleet` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## fleet_vehicle_odometer

Kilometre kayıtları

> Odoo modeli `fleet.vehicle.odometer`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `date` | date |  | Tarih |
| `value` | double precision |  | Sayaç değeri |
| `vehicle_id` | integer |  | Araç |
| `driver_id` | integer |  | Sürücü (kişi kaydı) |

**Boş olamaz:** `vehicle_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## fleet_vehicle_state

Araç durumları

> Odoo modeli `fleet.vehicle.state`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## fleet_vehicle_tag

Araç etiketleri

> Odoo modeli `fleet.vehicle.tag`, `fleet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`
