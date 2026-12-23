# Yemek Siparişi Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`lunch_order`](#lunch_order) | Yemek siparişleri | 15 |
| [`lunch_product`](#lunch_product) | Yemekler | 8 |
| [`lunch_product_category`](#lunch_product_category) | Yemek kategorileri | 3 |
| [`lunch_supplier`](#lunch_supplier) | Yemek firmaları | 23 |
| [`lunch_topping`](#lunch_topping) | Yemek ekstraları | 5 |
| [`lunch_cashmove`](#lunch_cashmove) | Yemek hesabına yatırılan paralar | 5 |
| [`lunch_location`](#lunch_location) | Yemek teslim yerleri | 3 |
| [`lunch_alert`](#lunch_alert) | Yemek duyuruları | 16 |

## lunch_order

Yemek siparişleri

> Odoo modeli `lunch.order`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Yemek |
| `date` | date |  | Sipariş günü |
| `state` | varchar |  | Durum (new: Sepette, ordered: Sipariş verildi, sent: Firmaya gönderildi, confirmed: Geldi, cancelled: İptal) |
| `user_id` | integer |  | Siparişi veren |
| `category_id` | integer |  | Yemek kategorisi |
| `supplier_id` | integer |  | Yemek firması |
| `lunch_location_id` | integer |  | Teslim yeri |
| `quantity` | double precision |  | Miktar |
| `price` | numeric |  | Toplam tutar (ekstralar dahil) |
| `notified` | boolean |  | Geldi bildirimi gönderildi mi? |
| `display_toppings` | text |  | Seçilen ekstralar (metin) |
| `note` | text |  | Not |
| `currency_id` | integer |  | Para birimi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `date`, `quantity`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`lunch_product`](#lunch_product) | `lunch_product.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `category_id` | [`lunch_product_category`](#lunch_product_category) | `lunch_product_category.id` alanına eşit |
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | `lunch_supplier.id` alanına eşit |
| `lunch_location_id` | [`lunch_location`](#lunch_location) | `lunch_location.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`lunch_order_topping`](25-iliski-tablolari.md#lunch_order_topping) (`order_id`, `topping_id` → [`lunch_topping`](#lunch_topping))

## lunch_product

Yemekler

> Odoo modeli `lunch.product`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Yemek adı [çevrilebilir] |
| `category_id` | integer |  | Kategori |
| `supplier_id` | integer |  | Yemek firması |
| `price` | numeric |  | Fiyat |
| `new_until` | date |  | Yeni etiketinin gösterileceği son gün |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `category_id`, `supplier_id`, `price`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`lunch_product_category`](#lunch_product_category) | `lunch_product_category.id` alanına eşit |
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | `lunch_supplier.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`lunch_product_favorite_user_rel`](25-iliski-tablolari.md#lunch_product_favorite_user_rel) (`product_id`, `user_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## lunch_product_category

Yemek kategorileri

> Odoo modeli `lunch.product.category`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## lunch_supplier

Yemek firmaları

> Odoo modeli `lunch.supplier`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Firmanın cari kartı |
| `responsible_id` | integer |  | Sorumlu kullanıcı |
| `send_by` | varchar |  | Siparişin iletilmesi (phone: Telefonla, mail: E-postayla) |
| `automatic_email_time` | double precision |  | Siparişin gönderildiği saat |
| `cron_id` | integer |  | Siparişi gönderen zamanlanmış görev |
| `mon` | boolean |  | Pazartesi çalışıyor mu? |
| `tue` | boolean |  | Salı çalışıyor mu? |
| `wed` | boolean |  | Çarşamba çalışıyor mu? |
| `thu` | boolean |  | Perşembe çalışıyor mu? |
| `fri` | boolean |  | Cuma çalışıyor mu? |
| `sat` | boolean |  | Cumartesi çalışıyor mu? |
| `sun` | boolean |  | Pazar çalışıyor mu? |
| `recurrency_end_date` | date |  | Hizmetin son günü |
| `delivery` | varchar |  | Teslimat (delivery: Getirir, no_delivery: Gidip alınır) |
| `topping_label_1` | varchar |  | Birinci ekstra grubunun adı |
| `topping_label_2` | varchar |  | İkinci ekstra grubunun adı |
| `topping_label_3` | varchar |  | Üçüncü ekstra grubunun adı |
| `topping_quantity_1` | varchar |  | Birinci gruptan seçim (0_more: İsteğe bağlı, 1_more: En az bir, 1: Yalnızca bir) |
| `topping_quantity_2` | varchar |  | İkinci gruptan seçim (0_more: İsteğe bağlı, 1_more: En az bir, 1: Yalnızca bir) |
| `topping_quantity_3` | varchar |  | Üçüncü gruptan seçim (0_more: İsteğe bağlı, 1_more: En az bir, 1: Yalnızca bir) |
| `tz` | varchar |  | Saat dilimi |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `partner_id`, `automatic_email_time`, `cron_id`, `topping_label_1`, `topping_label_2`, `topping_label_3`, `topping_quantity_1`, `topping_quantity_2`, `topping_quantity_3`, `tz`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `cron_id` | [`ir_cron`](24-sistem.md#ir_cron) | `ir_cron.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`lunch_location_lunch_supplier_rel`](25-iliski-tablolari.md#lunch_location_lunch_supplier_rel) (`lunch_supplier_id`, `lunch_location_id` → [`lunch_location`](#lunch_location))

## lunch_topping

Yemek ekstraları

> Odoo modeli `lunch.topping`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ekstra adı |
| `supplier_id` | integer |  | Yemek firması |
| `price` | numeric |  | Fiyat |
| `topping_category` | integer |  | Ekstra grubu (1, 2 veya 3) |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `price`, `topping_category`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | `lunch_supplier.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## lunch_cashmove

Yemek hesabına yatırılan paralar

> Odoo modeli `lunch.cashmove`, `lunch` modülüyle gelir.

> Kalan bakiye: buradaki tutarlardan, iptal edilmemiş ve sepette beklemeyen siparişler düşülür.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `date` | date |  | Tarih |
| `user_id` | integer |  | Kullanıcı |
| `amount` | double precision |  | Tutar; yatırılan artı |
| `description` | text |  | Açıklama |
| `currency_id` | integer |  | Para birimi |

**Boş olamaz:** `date`, `amount`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |

## lunch_location

Yemek teslim yerleri

> Odoo modeli `lunch.location`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `address` | text |  | Adres |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## lunch_alert

Yemek duyuruları

> Odoo modeli `lunch.alert`, `lunch` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Duyuru adı [çevrilebilir] |
| `message` | jsonb |  | Mesaj [çevrilebilir] |
| `mode` | varchar |  | Gösterim (alert: Uygulamada, chat: Sohbet mesajı) |
| `recipients` | varchar |  | Alıcılar (everyone: Herkes, last_week: Geçen hafta sipariş verenler, last_month: Geçen ay sipariş verenler, last_year: Geçen yıl sipariş verenler) |
| `notification_time` | double precision |  | Gönderim saati |
| `until` | date |  | Gösterileceği son gün |
| `cron_id` | integer |  | Duyuruyu gönderen zamanlanmış görev |
| `mon` | boolean |  | Pazartesi gösterilsin mi? |
| `tue` | boolean |  | Salı gösterilsin mi? |
| `wed` | boolean |  | Çarşamba gösterilsin mi? |
| `thu` | boolean |  | Perşembe gösterilsin mi? |
| `fri` | boolean |  | Cuma gösterilsin mi? |
| `sat` | boolean |  | Cumartesi gösterilsin mi? |
| `sun` | boolean |  | Pazar gösterilsin mi? |
| `tz` | varchar |  | Saat dilimi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `message`, `cron_id`, `tz`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cron_id` | [`ir_cron`](24-sistem.md#ir_cron) | `ir_cron.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`lunch_alert_lunch_location_rel`](25-iliski-tablolari.md#lunch_alert_lunch_location_rel) (`lunch_alert_id`, `lunch_location_id` → [`lunch_location`](#lunch_location))
