# Etkinlik Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`event_event`](#event_event) | Etkinlikler | 49 |
| [`event_registration`](#event_registration) | Etkinlik katılımcıları | 25 |
| [`event_event_ticket`](#event_event_ticket) | Etkinlik biletleri | 14 |
| [`event_slot`](#event_slot) | Etkinliğin saat dilimleri | 7 |
| [`event_stage`](#event_stage) | Etkinlik aşamaları | 5 |
| [`event_tag`](#event_tag) | Etkinlik etiketleri | 9 |
| [`event_tag_category`](#event_tag_category) | Etkinlik etiketi kategorileri | 6 |
| [`event_type`](#event_type) | Etkinlik şablonları | 13 |
| [`event_type_ticket`](#event_type_ticket) | Etkinlik şablonunun biletleri | 8 |
| [`event_type_mail`](#event_type_mail) | Etkinlik şablonunun otomatik iletileri | 5 |
| [`event_mail`](#event_mail) | Etkinliğin otomatik iletileri | 11 |
| [`event_mail_registration`](#event_mail_registration) | Katılımcı bazında gönderim kayıtları | 4 |
| [`event_mail_slot`](#event_mail_slot) | Saat dilimi bazında gönderim kayıtları | 6 |
| [`event_question`](#event_question) | Kayıt formundaki sorular | 8 |
| [`event_question_answer`](#event_question_answer) | Soruların seçenekleri | 3 |
| [`event_registration_answer`](#event_registration_answer) | Katılımcıların yanıtları | 5 |
| [`event_booth`](#event_booth) | Etkinlik stantları | 14 |
| [`event_booth_category`](#event_booth_category) | Stant kategorileri | 9 |
| [`event_booth_registration`](#event_booth_registration) | Satış siparişindeki stant kayıtları | 11 |
| [`event_type_booth`](#event_type_booth) | Etkinlik şablonunun stantları | 4 |
| [`event_lead_rule`](#event_lead_rule) | Katılımcılardan müşteri adayı oluşturma kuralları | 10 |
| [`event_lead_request`](#event_lead_request) | Toplu müşteri adayı oluşturma istekleri | 2 |
| [`event_sponsor`](#event_sponsor) | Etkinlik sponsorları | 18 |
| [`event_sponsor_type`](#event_sponsor_type) | Sponsor düzeyleri | 3 |
| [`website_event_menu`](#website_event_menu) | Etkinlik sayfası menüleri | 10 |
| [`event_track`](#event_track) | Etkinlik programındaki konuşma ve oturumlar | 40 |
| [`event_track_stage`](#event_track_stage) | Oturum aşamaları | 12 |
| [`event_track_location`](#event_track_location) | Etkinlik salonları | 2 |
| [`event_track_tag`](#event_track_tag) | Oturum etiketleri | 4 |
| [`event_track_tag_category`](#event_track_tag_category) | Oturum etiketi kategorileri | 2 |
| [`event_track_visitor`](#event_track_visitor) | Ziyaretçilerin oturum tercihleri | 7 |
| [`event_quiz`](#event_quiz) | Oturum sınavları | 4 |
| [`event_quiz_question`](#event_quiz_question) | Oturum sınavı soruları | 3 |
| [`event_quiz_answer`](#event_quiz_answer) | Oturum sınavı yanıt seçenekleri | 6 |

## event_event

Etkinlikler

> Odoo modeli `event.event`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Etkinlik adı [çevrilebilir] |
| `user_id` | integer |  | Sorumlu |
| `note` | text |  | İç not |
| `organizer_id` | integer |  | Düzenleyen |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `stage_id` | integer |  | Aşama |
| `date_begin` | timestamp |  | Başlangıç zamanı (UTC) |
| `date_end` | timestamp |  | Bitiş zamanı (UTC) |
| `date_tz` | varchar |  | Etkinliğin saat dilimi |
| `is_multi_slots` | boolean |  | Birden çok saat dilimi var mı? |
| `seats_max` | integer |  | En çok katılımcı |
| `address_id` | integer |  | Etkinlik yeri |
| `event_url` | varchar |  | Çevrim içi adres |
| `website_visibility` | varchar |  | Kimler görür? (public: Herkes, link: Bağlantısı olan, logged_users: Giriş yapanlar) [`website_event` modülü] |
| `kanban_state` | varchar |  | Durum (normal: Sürüyor, done: Sonraki aşamaya hazır, blocked: Engelli, cancel: İptal) |
| `badge_format` | varchar |  | Yaka kartı ölçüsü. Değerler: `A4_french_fold`, `A6`, `four_per_sheet` |
| `cover_properties` | text |  | Kapak görseli ayarları [`website_event` modülü] |
| `registration_properties_definition` | jsonb |  | Katılımcılardaki ek alanların tanımı |
| `introduction_menu` | boolean |  | Tanıtım menüsü gösterilsin mi? [`website_event` modülü] |
| `register_menu` | boolean |  | Kayıt menüsü gösterilsin mi? [`website_event` modülü] |
| `website_track` | boolean |  | Program sayfası olsun mu? [`website_event_track` modülü] |
| `website_track_proposal` | boolean |  | Konuşma önerisi alınsın mı? [`website_event_track` modülü] |
| `location_display_upcoming_track_count` | varchar |  | Salon ekranında gösterilen sonraki oturum sayısı. Değerler: `2`, `3`, `4`, `5` [`website_event_track` modülü] |
| `header_visible` | boolean |  | Sayfa başlığı gösterilsin mi? [`website_event` modülü] |
| `footer_visible` | boolean |  | Sayfa altlığı gösterilsin mi? [`website_event` modülü] |
| `breadcrumb_visible` | boolean |  | Gezinme yolu gösterilsin mi? [`website_event` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `seats_limited` | boolean |  | Kontenjan sınırlı mı? |
| `country_id` | integer |  | Ülke |
| `lang` | varchar |  | Dil |
| `ticket_instructions` | jsonb |  | Bilette yazan bilgiler [çevrilebilir] |
| `subtitle` | jsonb |  | Alt başlık [çevrilebilir, `website_event` modülü] |
| `menu_id` | integer |  | Menü [`website_event` modülü] |
| `community_menu` | boolean |  | Topluluk menüsü gösterilsin mi? [`website_event` modülü] |
| `booth_menu` | boolean |  | Stant menüsü gösterilsin mi? [`website_event_booth` modülü] |
| `exhibitor_menu` | boolean |  | Katılımcı firmalar menüsü gösterilsin mi? [`website_event_exhibitor` modülü] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_event` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_event` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_event` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_event` modülü] |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? [`website_event` modülü] |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir, `website_event` modülü] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir, `website_event` modülü] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir, `website_event` modülü] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli [`website_event` modülü] |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir, `website_event` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `website_menu` | boolean |  | Etkinliğe özel menü olsun mu? [`website_event` modülü] |

**Boş olamaz:** `name`, `date_begin`, `date_end`, `date_tz`, `website_visibility`, `badge_format`, `location_display_upcoming_track_count`, `seats_limited`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `organizer_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |
| `stage_id` | [`event_stage`](#event_stage) | `event_stage.id` alanına eşit |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | `website_menu.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_event_event_tag_rel`](25-iliski-tablolari.md#event_event_event_tag_rel) (`event_event_id`, `event_tag_id` → [`event_tag`](#event_tag)); [`event_event_event_question_rel`](25-iliski-tablolari.md#event_event_event_question_rel) (`event_event_id`, `event_question_id` → [`event_question`](#event_question)); [`event_allowed_track_tags_rel`](25-iliski-tablolari.md#event_allowed_track_tags_rel) (`event_event_id`, `event_track_tag_id` → [`event_track_tag`](#event_track_tag)); [`event_track_tags_rel`](25-iliski-tablolari.md#event_track_tags_rel) (`event_event_id`, `event_track_tag_id` → [`event_track_tag`](#event_track_tag))

## event_registration

Etkinlik katılımcıları

> Odoo modeli `event.registration`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Katılımcının adı |
| `partner_id` | integer |  | Kaydı yapan cari |
| `state` | varchar |  | Durum (draft: Onaysız, open: Kayıtlı, done: Katıldı, cancel: İptal) |
| `date_closed` | timestamp |  | Katılım zamanı |
| `event_begin_date` | timestamp |  | Etkinliğin başlangıcı |
| `barcode` | varchar |  | Bilet barkodu |
| `main_registration_id` | integer |  | Birlikte kaydedilen ilk katılımcı |
| `sale_status` | varchar |  | Ödeme durumu (to_pay: Ödenmedi, sold: Ödendi, free: Ücretsiz) [`event_product` modülü] |
| `utm_campaign_id` | integer |  | Kampanya |
| `utm_source_id` | integer |  | Kaynak |
| `utm_medium_id` | integer |  | Kanal |
| `registration_properties` | jsonb |  | Ek alanların değerleri |
| `event_id` | integer |  | Etkinlik |
| `event_slot_id` | integer |  | Etkinliğin saat dilimi |
| `event_ticket_id` | integer |  | Etkinlik bileti |
| `email` | varchar |  | E-posta adresi |
| `phone` | varchar |  | Telefon |
| `company_name` | varchar |  | Şirket adı |
| `pos_order_line_id` | integer |  | Satış noktası sipariş satırı [`pos_event` modülü] |
| `uuid` | varchar |  | Benzersiz kimlik [`pos_event` modülü] |
| `visitor_id` | integer |  | Site ziyaretçisi [`website_event` modülü] |
| `sale_order_id` | integer |  | Satış siparişi [`event_sale` modülü] |
| `sale_order_line_id` | integer |  | Satış sipariş satırı [`event_sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `main_registration_id` | [`event_registration`](#event_registration) | `event_registration.id` alanına eşit |
| `utm_campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `utm_source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |
| `utm_medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `event_slot_id` | [`event_slot`](#event_slot) | `event_slot.id` alanına eşit |
| `event_ticket_id` | [`event_event_ticket`](#event_event_ticket) | `event_event_ticket.id` alanına eşit |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | `pos_order_line.id` alanına eşit |
| `visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | `website_visitor.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`crm_lead_event_registration_rel`](25-iliski-tablolari.md#crm_lead_event_registration_rel) (`event_registration_id`, `crm_lead_id` → [`crm_lead`](06-crm.md#crm_lead))

## event_event_ticket

Etkinlik biletleri

> Odoo modeli `event.event.ticket`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Bilet adı [çevrilebilir] |
| `product_id` | integer |  | Bilet ürünü [`event_product` modülü] |
| `price` | double precision |  | Fiyat [`event_product` modülü] |
| `start_sale_datetime` | timestamp |  | Satış başlangıcı |
| `end_sale_datetime` | timestamp |  | Satış bitişi |
| `entry_limit` | integer |  | Bilet başına giriş sınırı |
| `limit_max_per_order` | integer |  | Sipariş başına sınır |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `seats_limited` | boolean |  | Kontenjan sınırlı mı? |
| `seats_max` | integer |  | En çok katılımcı sayısı |
| `event_id` | integer |  | Etkinlik |
| `sequence` | integer |  | Sıra |
| `color` | varchar |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `product_id`, `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_event_ticket_product_product_rel`](25-iliski-tablolari.md#event_event_ticket_product_product_rel) (`event_event_ticket_id`, `product_product_id` → [`product_product`](08-urun.md#product_product))

## event_slot

Etkinliğin saat dilimleri

> Odoo modeli `event.slot`, `event` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `date` | date |  | Tarih |
| `start_hour` | double precision |  | Başlangıç saati |
| `end_hour` | double precision |  | Bitiş saati |
| `event_id` | integer |  | Etkinlik |
| `start_datetime` | timestamp |  | Başlangıç zamanı |
| `end_datetime` | timestamp |  | Bitiş zamanı |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `date`, `start_hour`, `end_hour`, `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |

## event_stage

Etkinlik aşamaları

> Odoo modeli `event.stage`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `pipe_end` | boolean |  | Bitiş aşaması mı? |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## event_tag

Etkinlik etiketleri

> Odoo modeli `event.tag`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `category_id` | integer |  | Etiket kategorisi |
| `category_sequence` | integer |  | Kategorinin sırası |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_event` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_event` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_event` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_event` modülü] |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `category_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`event_tag_category`](#event_tag_category) | `event_tag_category.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## event_tag_category

Etkinlik etiketi kategorileri

> Odoo modeli `event.tag.category`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_event` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_event` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_event` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_event` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## event_type

Etkinlik şablonları

> Odoo modeli `event.type`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `has_seats_limitation` | boolean |  | Kontenjan sınırlı mı? |
| `default_timezone` | varchar |  | Saat dilimi |
| `website_track` | boolean |  | Program sayfası olsun mu? [`website_event_track` modülü] |
| `website_track_proposal` | boolean |  | Konuşma önerisi alınsın mı? [`website_event_track` modülü] |
| `note` | text |  | Not |
| `seats_max` | integer |  | En çok katılımcı sayısı |
| `ticket_instructions` | jsonb |  | Bilette yazan bilgiler [çevrilebilir] |
| `community_menu` | boolean |  | Topluluk menüsü gösterilsin mi? [`website_event` modülü] |
| `booth_menu` | boolean |  | Stant menüsü gösterilsin mi? [`website_event_booth` modülü] |
| `exhibitor_menu` | boolean |  | Katılımcı firmalar menüsü gösterilsin mi? [`website_event_exhibitor` modülü] |
| `sequence` | integer |  | Sıra |
| `website_menu` | boolean |  | Etkinliğe özel menü olsun mu? [`website_event` modülü] |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`event_tag_event_type_rel`](25-iliski-tablolari.md#event_tag_event_type_rel) (`event_type_id`, `event_tag_id` → [`event_tag`](#event_tag)); [`event_question_event_type_rel`](25-iliski-tablolari.md#event_question_event_type_rel) (`event_type_id`, `event_question_id` → [`event_question`](#event_question))

## event_type_ticket

Etkinlik şablonunun biletleri

> Odoo modeli `event.type.ticket`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `product_id` | integer |  | Ürün varyantı [`event_product` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `seats_limited` | boolean |  | Kontenjan sınırlı mı? |
| `seats_max` | integer |  | En çok katılımcı sayısı |
| `price` | double precision |  | Fiyat [`event_product` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `product_id`, `event_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_type_ticket_product_product_rel`](25-iliski-tablolari.md#event_type_ticket_product_product_rel) (`event_type_ticket_id`, `product_product_id` → [`product_product`](08-urun.md#product_product))

## event_type_mail

Etkinlik şablonunun otomatik iletileri

> Odoo modeli `event.type.mail`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `interval_unit` | varchar |  | Aralığın birimi (now: Hemen, hours: Saat, days: Gün, weeks: Hafta, months: Ay) |
| `interval_type` | varchar |  | Gönderim anı (after_sub: Kayıttan sonra, before_event: Etkinlikten önce, after_event_start: Başladıktan sonra, after_event: Bittikten sonra, before_event_end: Bitmeden önce) |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `interval_nbr` | integer |  | Aralık sayısı |
| `template_ref` | varchar |  | Gönderilecek şablon (model,numara) |

**Boş olamaz:** `interval_unit`, `interval_type`, `event_type_id`, `template_ref`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |

## event_mail

Etkinliğin otomatik iletileri

> Odoo modeli `event.mail`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `interval_unit` | varchar |  | Aralığın birimi (now: Hemen, hours: Saat, days: Gün, weeks: Hafta, months: Ay) |
| `interval_type` | varchar |  | Gönderim anı (after_sub: Kayıttan sonra, before_event: Etkinlikten önce, after_event_start: Başladıktan sonra, after_event: Bittikten sonra, before_event_end: Bitmeden önce) |
| `error_datetime` | timestamp |  | Son hata zamanı |
| `event_id` | integer |  | Etkinlik |
| `interval_nbr` | integer |  | Aralık sayısı |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `last_registration_id` | integer |  | İşlenen son katılım kaydı |
| `mail_done` | boolean |  | Gönderim bitti mi? |
| `mail_count_done` | integer |  | Gönderilen e-posta sayısı |
| `template_ref` | varchar |  | Gönderilecek şablon (model,numara) |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `interval_unit`, `interval_type`, `event_id`, `template_ref`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `last_registration_id` | [`event_registration`](#event_registration) | `event_registration.id` alanına eşit |

## event_mail_registration

Katılımcı bazında gönderim kayıtları

> Odoo modeli `event.mail.registration`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_sent` | boolean |  | Gönderildi mi? |
| `scheduler_id` | integer |  | Gönderim planı |
| `registration_id` | integer |  | Katılım kaydı |
| `scheduled_date` | timestamp |  | Planlanan zaman |

**Boş olamaz:** `scheduler_id`, `registration_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `scheduler_id` | [`event_mail`](#event_mail) | `event_mail.id` alanına eşit |
| `registration_id` | [`event_registration`](#event_registration) | `event_registration.id` alanına eşit |

## event_mail_slot

Saat dilimi bazında gönderim kayıtları

> Odoo modeli `event.mail.slot`, `event` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_slot_id` | integer |  | Etkinliğin saat dilimi |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `scheduler_id` | integer |  | Gönderim planı |
| `last_registration_id` | integer |  | İşlenen son katılım kaydı |
| `mail_count_done` | integer |  | Gönderilen e-posta sayısı |
| `mail_done` | boolean |  | Gönderim bitti mi? |

**Boş olamaz:** `event_slot_id`, `scheduler_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_slot_id` | [`event_slot`](#event_slot) | `event_slot.id` alanına eşit |
| `scheduler_id` | [`event_mail`](#event_mail) | `event_mail.id` alanına eşit |
| `last_registration_id` | [`event_registration`](#event_registration) | `event_registration.id` alanına eşit |

## event_question

Kayıt formundaki sorular

> Odoo modeli `event.question`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `question_type` | varchar |  | Soru türü (simple_choice: Seçmeli, text_box: Metin, name: Ad, email: E-posta, phone: Telefon, company_name: Şirket) |
| `once_per_order` | boolean |  | Siparişte bir kez mi sorulsun? |
| `is_mandatory_answer` | boolean |  | Yanıt zorunlu mu? |
| `is_reusable` | boolean |  | Başka etkinlikte kullanılabilir mi? |
| `title` | jsonb |  | Başlık [çevrilebilir] |
| `is_default` | boolean |  | Varsayılan mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `question_type`, `title`

**Çoktan çoğa ilişki tabloları:** [`event_question_event_type_rel`](25-iliski-tablolari.md#event_question_event_type_rel) (`event_question_id`, `event_type_id` → [`event_type`](#event_type)); [`event_event_event_question_rel`](25-iliski-tablolari.md#event_event_event_question_rel) (`event_question_id`, `event_event_id` → [`event_event`](#event_event))

## event_question_answer

Soruların seçenekleri

> Odoo modeli `event.question.answer`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `question_id` | integer |  | Soru |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `question_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `question_id` | [`event_question`](#event_question) | `event_question.id` alanına eşit |

## event_registration_answer

Katılımcıların yanıtları

> Odoo modeli `event.registration.answer`, `event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `value_answer_id` | integer |  | Seçilen yanıt |
| `question_id` | integer |  | Soru |
| `registration_id` | integer |  | Katılım kaydı |
| `value_text_box` | text |  | Serbest metin yanıt |
| `uuid` | varchar |  | Benzersiz kimlik [`pos_event` modülü] |

**Boş olamaz:** `question_id`, `registration_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `value_answer_id` | [`event_question_answer`](#event_question_answer) | `event_question_answer.id` alanına eşit |
| `question_id` | [`event_question`](#event_question) | `event_question.id` alanına eşit |
| `registration_id` | [`event_registration`](#event_registration) | `event_registration.id` alanına eşit |

## event_booth

Etkinlik stantları

> Odoo modeli `event.booth`, `event_booth` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `partner_id` | integer |  | Kiralayan |
| `state` | varchar |  | Durum (available: Boş, unavailable: Dolu) |
| `is_paid` | boolean |  | Ödendi mi? [`event_booth_sale` modülü] |
| `sponsor_id` | integer |  | Oluşan sponsor kaydı [`website_event_booth_exhibitor` modülü] |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `booth_category_id` | integer |  | Stant kategorisi |
| `price` | double precision |  | Fiyat [`event_booth_sale` modülü] |
| `event_id` | integer |  | Etkinlik |
| `contact_name` | varchar |  | İlgili kişinin adı |
| `contact_email` | varchar |  | İlgili kişinin e-postası |
| `contact_phone` | varchar |  | İlgili kişinin telefonu |
| `sale_order_line_id` | integer |  | Satış sipariş satırı [`event_booth_sale` modülü] |
| `sale_order_id` | integer |  | Satış siparişi [`event_booth_sale` modülü] |

**Boş olamaz:** `name`, `state`, `booth_category_id`, `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `sponsor_id` | [`event_sponsor`](#event_sponsor) | `event_sponsor.id` alanına eşit |
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |
| `booth_category_id` | [`event_booth_category`](#event_booth_category) | `event_booth_category.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |

## event_booth_category

Stant kategorileri

> Odoo modeli `event.booth.category`, `event_booth` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `product_id` | integer |  | Ürün varyantı [`event_booth_sale` modülü] |
| `use_sponsor` | boolean |  | Kiralayan sponsor olarak eklensin mi? [`website_event_booth_exhibitor` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `sponsor_type_id` | integer |  | Sponsor düzeyi [`website_event_booth_exhibitor` modülü] |
| `exhibitor_type` | varchar |  | Katılımcı firma türü [`website_event_booth_exhibitor` modülü] |
| `price` | double precision |  | Fiyat [`event_booth_sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `product_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `sponsor_type_id` | [`event_sponsor_type`](#event_sponsor_type) | `event_sponsor_type.id` alanına eşit |

## event_booth_registration

Satış siparişindeki stant kayıtları

> Odoo modeli `event.booth.registration`, `event_booth_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `event_booth_id` | integer |  | Stant |
| `sponsor_name` | varchar |  | Sponsor adı [`website_event_booth_sale_exhibitor` modülü] |
| `sponsor_email` | varchar |  | Sponsor e-postası [`website_event_booth_sale_exhibitor` modülü] |
| `sponsor_phone` | varchar |  | Sponsor telefonu [`website_event_booth_sale_exhibitor` modülü] |
| `sponsor_subtitle` | varchar |  | Sponsor sloganı [`website_event_booth_sale_exhibitor` modülü] |
| `sponsor_website_description` | text |  | Sponsor açıklaması [`website_event_booth_sale_exhibitor` modülü] |
| `sale_order_line_id` | integer |  | Satış sipariş satırı |
| `contact_name` | varchar |  | İlgili kişinin adı |
| `contact_email` | varchar |  | İlgili kişinin e-postası |
| `contact_phone` | varchar |  | İlgili kişinin telefonu |

**Boş olamaz:** `event_booth_id`, `sale_order_line_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `event_booth_id` | [`event_booth`](#event_booth) | `event_booth.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |

## event_type_booth

Etkinlik şablonunun stantları

> Odoo modeli `event.type.booth`, `event_booth` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `event_type_id` | integer |  | Etkinlik şablonu |
| `booth_category_id` | integer |  | Stant kategorisi |
| `price` | double precision |  | Fiyat [`event_booth_sale` modülü] |

**Boş olamaz:** `name`, `event_type_id`, `booth_category_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_type_id` | [`event_type`](#event_type) | `event_type.id` alanına eşit |
| `booth_category_id` | [`event_booth_category`](#event_booth_category) | `event_booth_category.id` alanına eşit |

## event_lead_rule

Katılımcılardan müşteri adayı oluşturma kuralları

> Odoo modeli `event.lead.rule`, `event_crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `lead_creation_basis` | varchar |  | Oluşturma (attendee: Katılımcı başına, order: Sipariş başına) |
| `lead_creation_trigger` | varchar |  | Zamanı (create: Kaydolunca, confirm: Onaylanınca, done: Katılınca) |
| `lead_type` | varchar |  | Tür (lead: Müşteri adayı, opportunity: Fırsat) |
| `lead_sales_team_id` | integer |  | Satış ekibi |
| `lead_user_id` | integer |  | Satış temsilcisi |
| `event_registration_filter` | text |  | Katılımcı süzgeci |
| `event_id` | integer |  | Etkinlik |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `lead_creation_basis`, `lead_creation_trigger`, `lead_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `lead_sales_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `lead_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_lead_rule_event_type_rel`](25-iliski-tablolari.md#event_lead_rule_event_type_rel) (`event_lead_rule_id`, `event_type_id` → [`event_type`](#event_type)); [`crm_tag_event_lead_rule_rel`](25-iliski-tablolari.md#crm_tag_event_lead_rule_rel) (`event_lead_rule_id`, `crm_tag_id` → [`crm_tag`](05-satis.md#crm_tag))

## event_lead_request

Toplu müşteri adayı oluşturma istekleri

> Odoo modeli `event.lead.request`, `event_crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `processed_registration_id` | integer |  | İşlenen son katılım kaydı |
| `event_id` | integer |  | Etkinlik |

**Boş olamaz:** `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_lead_request_event_lead_rule_rel`](25-iliski-tablolari.md#event_lead_request_event_lead_rule_rel) (`event_lead_request_id`, `event_lead_rule_id` → [`event_lead_rule`](#event_lead_rule))

## event_sponsor

Etkinlik sponsorları

> Odoo modeli `event.sponsor`, `website_event_exhibitor` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `partner_id` | integer |  | Cari kart |
| `show_on_ticket` | boolean |  | Bilette gösterilsin mi? |
| `event_id` | integer |  | Etkinlik |
| `sponsor_type_id` | integer |  | Sponsor düzeyi |
| `url` | varchar |  | Web adresi |
| `subtitle` | varchar |  | Alt başlık |
| `exhibitor_type` | varchar |  | Katılımcı firma türü. Değerler: `sponsor`, `exhibitor`, `online` |
| `email` | varchar |  | E-posta adresi |
| `phone` | varchar |  | Telefon |
| `hour_from` | double precision |  | Başlangıç saati (9,5 = 09.30) |
| `hour_to` | double precision |  | Bitiş saati (17,5 = 17.30) |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `website_description` | jsonb |  | Web sitesinde gösterilen açıklama [çevrilebilir] |

**Boş olamaz:** `partner_id`, `event_id`, `sponsor_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `sponsor_type_id` | [`event_sponsor_type`](#event_sponsor_type) | `event_sponsor_type.id` alanına eşit |

## event_sponsor_type

Sponsor düzeyleri

> Odoo modeli `event.sponsor.type`, `website_event_exhibitor` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `display_ribbon_style` | varchar |  | Şerit (no_ribbon: Yok, Gold: Altın, Silver: Gümüş, Bronze: Bronz) |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## website_event_menu

Etkinlik sayfası menüleri

> Odoo modeli `website.event.menu`, `website_event` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `menu_type` | varchar |  | Menünün türü. Değerler: `community`, `introduction`, `register`, `other`, `booth`, `exhibitor`, `track`, `track_proposal` |
| `menu_id` | integer |  | Menü |
| `event_id` | integer |  | Etkinlik |
| `view_id` | integer |  | Ekran görünümü |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |

**Boş olamaz:** `menu_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | `website_menu.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |

## event_track

Etkinlik programındaki konuşma ve oturumlar

> Odoo modeli `event.track`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Oturum başlığı [çevrilebilir] |
| `partner_id` | integer |  | Konuşmacının cari kartı |
| `date` | timestamp |  | Başlangıç zamanı (UTC) |
| `user_id` | integer |  | Sorumlu |
| `event_id` | integer |  | Etkinlik |
| `stage_id` | integer |  | Aşama |
| `partner_name` | varchar |  | Konuşmacının adı |
| `partner_email` | varchar |  | Konuşmacının e-postası |
| `partner_phone` | varchar |  | Konuşmacının telefonu |
| `partner_biography` | text |  | Konuşmacının özgeçmişi |
| `partner_function` | varchar |  | Konuşmacının görevi |
| `partner_company_name` | varchar |  | Konuşmacının şirketi |
| `date_end` | timestamp |  | Bitiş zamanı (UTC) |
| `duration` | double precision |  | Süre (saat) |
| `location_id` | integer |  | Salon |
| `kanban_state` | varchar |  | Durum (normal: Sürüyor, done: Sonraki aşamaya hazır, blocked: Engelli) |
| `kanban_state_label` | varchar |  | Durumun ekrandaki adı |
| `wishlisted_by_default` | boolean |  | Herkesin sık kullanılanlarında mı? |
| `website_cta` | boolean |  | Oturum sırasında düğme gösterilsin mi? |
| `website_cta_title` | varchar |  | Düğmenin yazısı |
| `website_cta_url` | varchar |  | Düğmenin açtığı adres |
| `website_cta_delay` | integer |  | Düğmenin çıkacağı dakika |
| `youtube_video_url` | varchar |  | YouTube adresi [`website_event_track_live` modülü] |
| `is_youtube_replay` | boolean |  | Canlı değil, kayıt mı? [`website_event_track_live` modülü] |
| `quiz_id` | integer |  | Oturumun sınavı [`website_event_track_quiz` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `priority` | varchar |  | Öncelik. Değerler: `0`, `1`, `2`, `3` |
| `contact_email` | varchar |  | İlgili kişinin e-postası |
| `contact_phone` | varchar |  | İlgili kişinin telefonu |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `event_id`, `stage_id`, `kanban_state`, `priority`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |
| `stage_id` | [`event_track_stage`](#event_track_stage) | `event_track_stage.id` alanına eşit |
| `location_id` | [`event_track_location`](#event_track_location) | `event_track_location.id` alanına eşit |
| `quiz_id` | [`event_quiz`](#event_quiz) | `event_quiz.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_track_event_track_tag_rel`](25-iliski-tablolari.md#event_track_event_track_tag_rel) (`event_track_id`, `event_track_tag_id` → [`event_track_tag`](#event_track_tag))

## event_track_stage

Oturum aşamaları

> Odoo modeli `event.track.stage`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_visible_in_agenda` | boolean |  | Programda görünsün mü? |
| `is_fully_accessible` | boolean |  | Sayfası açık mı? |
| `is_cancel` | boolean |  | İptal aşaması mı? |
| `legend_normal` | jsonb |  | Olağan durumun adı [çevrilebilir] |
| `legend_done` | jsonb |  | Hazır durumunun adı [çevrilebilir] |
| `legend_blocked` | jsonb |  | Engelli durumunun adı [çevrilebilir] |
| `mail_template_id` | integer |  | E-posta şablonu |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |

## event_track_location

Etkinlik salonları

> Odoo modeli `event.track.location`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## event_track_tag

Oturum etiketleri

> Odoo modeli `event.track.tag`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `category_id` | integer |  | Etiket kategorisi |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`event_track_tag_category`](#event_track_tag_category) | `event_track_tag_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`event_track_event_track_tag_rel`](25-iliski-tablolari.md#event_track_event_track_tag_rel) (`event_track_tag_id`, `event_track_id` → [`event_track`](#event_track))

## event_track_tag_category

Oturum etiketi kategorileri

> Odoo modeli `event.track.tag.category`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## event_track_visitor

Ziyaretçilerin oturum tercihleri

> Odoo modeli `event.track.visitor`, `website_event_track` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Ziyaretçinin cari kartı |
| `track_id` | integer |  | Oturum |
| `is_wishlisted` | boolean |  | Hatırlatma istedi mi? |
| `is_blacklisted` | boolean |  | Hatırlatmayı kapattı mı? |
| `quiz_completed` | boolean |  | Sınavı bitirdi mi? [`website_event_track_quiz` modülü] |
| `quiz_points` | integer |  | Sınav puanı [`website_event_track_quiz` modülü] |
| `visitor_id` | integer |  | Site ziyaretçisi |

**Boş olamaz:** `track_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `track_id` | [`event_track`](#event_track) | `event_track.id` alanına eşit |
| `visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | `website_visitor.id` alanına eşit |

## event_quiz

Oturum sınavları

> Odoo modeli `event.quiz`, `website_event_track_quiz` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `event_track_id` | integer |  | Oturum |
| `repeatable` | boolean |  | Sınırsız denenebilir mi? |
| `event_id` | integer |  | Etkinlik |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_track_id` | [`event_track`](#event_track) | `event_track.id` alanına eşit |
| `event_id` | [`event_event`](#event_event) | `event_event.id` alanına eşit |

## event_quiz_question

Oturum sınavı soruları

> Odoo modeli `event.quiz.question`, `website_event_track_quiz` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Soru [çevrilebilir] |
| `quiz_id` | integer |  | Sınav |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `quiz_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `quiz_id` | [`event_quiz`](#event_quiz) | `event_quiz.id` alanına eşit |

## event_quiz_answer

Oturum sınavı yanıt seçenekleri

> Odoo modeli `event.quiz.answer`, `website_event_track_quiz` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `question_id` | integer |  | Soru |
| `text_value` | jsonb |  | Yanıt [çevrilebilir] |
| `is_correct` | boolean |  | Doğru mu? |
| `awarded_points` | integer |  | Kazandırdığı puan |
| `comment` | jsonb |  | Seçilince gösterilen açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `question_id`, `text_value`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `question_id` | [`event_quiz_question`](#event_quiz_question) | `event_quiz_question.id` alanına eşit |
