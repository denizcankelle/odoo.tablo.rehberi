# Sistem ve Yetki Modülü

[← Ana sayfa](../README.md) · 42 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ir_model`](#ir_model) | Modeller: Odoo'nun kendi veri sözlüğü | 11 |
| [`ir_model_fields`](#ir_model_fields) | Model alanları | 28 |
| [`ir_model_fields_selection`](#ir_model_fields_selection) | Seçmeli alanların değerleri | 4 |
| [`ir_model_inherit`](#ir_model_inherit) | Modeller arası kalıtım | 3 |
| [`ir_model_constraint`](#ir_model_constraint) | Veritabanı kısıtları | 6 |
| [`ir_model_relation`](#ir_model_relation) | Çoktan çoğa ilişki tablolarının listesi | 3 |
| [`ir_model_data`](#ir_model_data) | Kayıtların dış kimlikleri (XML ID) | 5 |
| [`ir_access`](#ir_access) | Erişim yetkileri | 7 |
| [`ir_module_module`](#ir_module_module) | Modüller | 17 |
| [`ir_module_module_dependency`](#ir_module_module_dependency) | Modül bağımlılıkları | 2 |
| [`ir_module_module_exclusion`](#ir_module_module_exclusion) | Birbiriyle çakışan modüller | 2 |
| [`ir_module_category`](#ir_module_category) | Modül kategorileri | 6 |
| [`ir_sequence`](#ir_sequence) | Belge numara serileri | 11 |
| [`ir_sequence_date_range`](#ir_sequence_date_range) | Numara serilerinin tarih aralıkları | 4 |
| [`ir_attachment`](#ir_attachment) | Dosya ekleri, görseller ve belgeler | 18 |
| [`ir_config_parameter`](#ir_config_parameter) | Sistem parametreleri | 2 |
| [`ir_cron`](#ir_cron) | Zamanlanmış görevler | 11 |
| [`ir_cron_trigger`](#ir_cron_trigger) | Görevlerin ek çalışma zamanları | 2 |
| [`ir_cron_progress`](#ir_cron_progress) | Görevlerin ilerleme kayıtları | 5 |
| [`ir_default`](#ir_default) | Varsayılan değerler | 5 |
| [`ir_filters`](#ir_filters) | Kayıtlı aramalar | 7 |
| [`ir_logging`](#ir_logging) | Veritabanına yazılan sunucu günlüğü | 8 |
| [`ir_mail_server`](#ir_mail_server) | Giden e-posta sunucuları | 10 |
| [`ir_ui_menu`](#ir_ui_menu) | Menüler | 7 |
| [`ir_ui_view`](#ir_ui_view) | Ekran görünümleri | 20 |
| [`ir_ui_view_custom`](#ir_ui_view_custom) | Kullanıcının değiştirdiği pano görünümleri | 3 |
| [`ir_asset`](#ir_asset) | Ekran dosyaları (JavaScript, CSS) listesi | 9 |
| [`ir_actions`](#ir_actions) | İşlemlerin üst tablosu | 8 |
| [`ir_act_window`](#ir_act_window) | Ekran açan işlemler | 18 |
| [`ir_act_window_view`](#ir_act_window_view) | İşlemin kullandığı görünümler | 5 |
| [`ir_act_url`](#ir_act_url) | Web adresi açan işlemler | 10 |
| [`ir_act_client`](#ir_act_client) | Tarayıcıda çalışan işlemler | 12 |
| [`ir_act_server`](#ir_act_server) | Sunucu işlemleri (otomatik adımlar) | 25 |
| [`ir_act_report_xml`](#ir_act_report_xml) | Yazdırılan raporlar | 18 |
| [`report_paperformat`](#report_paperformat) | Kâğıt biçimleri | 14 |
| [`ir_exports`](#ir_exports) | Kayıtlı dışa aktarma listeleri | 2 |
| [`ir_exports_line`](#ir_exports_line) | Dışa aktarma listesinin alanları | 3 |
| [`base_automation`](#base_automation) | Otomasyon kuralları | 13 |
| [`auth_oauth_provider`](#auth_oauth_provider) | Dış kimlik sağlayıcılar (OAuth) | 9 |
| [`certificate_certificate`](#certificate_certificate) | Elektronik sertifikalar | 12 |
| [`certificate_key`](#certificate_key) | Şifreleme anahtarları | 6 |
| [`printer_printer`](#printer_printer) | Ağ yazıcıları | 3 |

## ir_model

Modeller: Odoo'nun kendi veri sözlüğü

> Odoo modeli `ir.model`, `base` modülüyle gelir.

> Tablo adı burada yazmaz; model adındaki noktalar alt çizgi olur. Birkaç modelde ad farklıdır: `ir.actions.act_window` modelinin tablosu `ir_act_window` gibi.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Modelin okunur adı [çevrilebilir] |
| `state` | varchar |  | Kaynağı (base: Odoo veya modül, manual: Kullanıcı tanımı) |
| `model` | varchar |  | Modelin teknik adı (ör. sale.order) |
| `order` | varchar |  | Varsayılan sıralama |
| `info` | text |  | Teknik açıklama |
| `abstract` | boolean |  | Soyut mu? Soyut modelin tablosu yoktur |
| `transient` | boolean |  | Geçici mi? Kayıtları kısa sürede silinir |
| `is_mail_thread` | boolean |  | Mesajlaşma kullanıyor mu? [`mail` modülü] |
| `is_mail_activity` | boolean |  | Aktivite kullanıyor mu? [`mail` modülü] |
| `website_form_access` | boolean |  | Web formunda kullanılabilir mi? [`website` modülü] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |

**Boş olamaz:** `name`, `model`, `order`

**Açıklanmayan diğer sütunlar:** `fold_name`, `is_mail_blacklist`, `website_form_default_field_id`, `website_form_label`, `website_form_key`

## ir_model_fields

Model alanları

> Odoo modeli `ir.model.fields`, `base` modülüyle gelir.

> Bir alanın gerçekten sütun olup olmadığını `store` söyler; One2many ve Many2many alanlarda `store` dolu olsa da tabloda sütun yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Alanın teknik adı |
| `state` | varchar |  | Kaynağı (base: Odoo veya modül, manual: Kullanıcı tanımı) |
| `model` | varchar |  | Modelin teknik adı |
| `relation` | varchar |  | Bağlandığı model |
| `relation_field` | varchar |  | Karşı modeldeki alanın adı |
| `relation_table` | varchar |  | Çoktan çoğa ilişki tablosu |
| `column1` | varchar |  | İlişki tablosunda bu modelin sütunu |
| `column2` | varchar |  | İlişki tablosunda karşı modelin sütunu |
| `field_description` | jsonb |  | Alanın ekrandaki adı [çevrilebilir] |
| `ttype` | varchar |  | Alan türü (char, many2one, monetary gibi) |
| `related` | varchar |  | Değerin alındığı yol |
| `required` | boolean |  | Zorunlu mu? |
| `readonly` | boolean |  | Salt okunur mu? |
| `translate` | varchar |  | Çevrilebilir mi? (standard: Tamamı, html_translate: HTML metinleri, xml_translate: XML metinleri) |
| `company_dependent` | boolean |  | Şirkete göre değişir mi? |
| `size` | integer |  | En çok karakter sayısı |
| `on_delete` | varchar |  | Karşı kayıt silinince (cascade: Bu da silinir, set null: Boşalır, restrict: Silinemez) |
| `store` | boolean |  | Veritabanında saklanır mı? |
| `copied` | boolean |  | Kopyalamada taşınır mı? |
| `compute` | text |  | Hesaplama kodu (kullanıcı tanımlı alanlarda) |
| `depends` | varchar |  | Hesabın bağlı olduğu alanlar |
| `currency_field` | varchar |  | Para birimi alanı |
| `tracking` | integer |  | Değişikliği izlensin mi? [`mail` modülü] |
| `model_id` | integer |  | Model kaydı |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `index` | varchar |  | İndeks veya sıra. Değerler: `btree`, `btree_not_null`, `trigram` |
| `domain` | varchar |  | Kayıt süzgeci (Odoo domain ifadesi) |
| `selectable` | boolean |  | Seçilebilir mi? |

**Boş olamaz:** `name`, `state`, `model`, `field_description`, `ttype`, `model_id`

**Açıklanmayan diğer sütunlar:** `relation_model_field`, `relation_field_id`, `related_field_id`, `group_expand`, `sanitize`, `sanitize_overridable`, `sanitize_tags`, `sanitize_attributes`, `sanitize_style`, `sanitize_form`, `strip_style`, `strip_classes`, `serialization_field_id`, `website_form_blacklisted`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `ir_model_fields_group_rel` (`field_id`, `group_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## ir_model_fields_selection

Seçmeli alanların değerleri

> Odoo modeli `ir.model.fields.selection`, `base` modülüyle gelir.

> Bir alandaki kodların anlamını buradan bulabilirsiniz.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ekranda görünen ad [çevrilebilir] |
| `value` | varchar |  | Tabloda duran kod |
| `field_id` | integer |  | Alan tanımı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `value`, `field_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## ir_model_inherit

Modeller arası kalıtım

> Odoo modeli `ir.model.inherit`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `model_id` | integer |  | Model |
| `parent_id` | integer |  | Miras alınan model |
| `parent_field_id` | integer |  | Bağlantı alanı |

**Boş olamaz:** `model_id`, `parent_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `parent_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `parent_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## ir_model_constraint

Veritabanı kısıtları

> Odoo modeli `ir.model.constraint`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kısıt adı |
| `type` | varchar | 1 | Tür (f: Yabancı anahtar, u: Diğer kısıt, i: İndeks) |
| `definition` | varchar |  | Kısıt tanımı |
| `module` | integer |  | Modül |
| `model` | integer |  | Model |
| `message` | jsonb |  | Mesaj [çevrilebilir] |

**Boş olamaz:** `name`, `type`, `module`, `model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `module` | [`ir_module_module`](#ir_module_module) | `ir_module_module.id` alanına eşit |
| `model` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

## ir_model_relation

Çoktan çoğa ilişki tablolarının listesi

> Odoo modeli `ir.model.relation`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | İlişki tablosunun adı |
| `model` | integer |  | Modelin teknik adı (ör. sale.order) |
| `module` | integer |  | Modül |

**Boş olamaz:** `name`, `model`, `module`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `module` | [`ir_module_module`](#ir_module_module) | `ir_module_module.id` alanına eşit |

## ir_model_data

Kayıtların dış kimlikleri (XML ID)

> Odoo modeli `ir.model.data`, `base` modülüyle gelir.

> `module 

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Dış kimliğin adı |
| `module` | varchar |  | Modül adı |
| `model` | varchar |  | Kaydın modeli |
| `res_id` | integer |  | Kaydın numarası |
| `noupdate` | boolean |  | Modül güncellenince korunur mu? |

**Boş olamaz:** `name`, `module`, `model`

## ir_access

Erişim yetkileri

> Odoo modeli `ir.access`, `base` modülüyle gelir.

> 20.0'da geldi; 19.0'daki `ir_model_access` ve `ir_rule` tablolarının yerini aldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `model_id` | integer |  | Model |
| `group_id` | integer |  | Yetki grubu; boşsa kısıtlama herkes için geçerlidir |
| `operation` | varchar |  | İzin verilen işlemler: c ekleme, r okuma, u değiştirme, d silme harflerinden oluşur |
| `domain` | varchar |  | Yetkinin geçerli olduğu kayıtların süzgeci |
| `note` | text |  | Not |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `model_id`, `operation`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## ir_module_module

Modüller

> Odoo modeli `ir.module.module`, `base` modülüyle gelir.

> Hangi tabloların bulunduğunu kurulu modüller belirler: `state = 'installed'`.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Modülün teknik adı |
| `state` | varchar |  | Durum (installed: Kurulu, uninstalled: Kurulu değil, uninstallable: Kurulamaz, to upgrade: Güncellenecek, to remove: Kaldırılacak, to install: Kurulacak) |
| `shortdesc` | jsonb |  | Modülün okunur adı [çevrilebilir] |
| `latest_version` | varchar |  | Kurulu sürüm |
| `author` | varchar |  | Yazan |
| `auto_install` | boolean |  | Kendiliğinden mi kurulur? |
| `application` | boolean |  | Uygulama mı? |
| `license` | varchar |  | Lisans. Değerler: `GPL-2`, `GPL-2 or any later version`, `GPL-3`, `GPL-3 or any later version`, `AGPL-3`, `LGPL-3`, `Other OSI approved licence`, `OEEL-1`, `OPL-1`, `Other proprietary` |
| `to_buy` | boolean |  | Enterprise modülü mü? |
| `website` | varchar |  | Web sitesi |
| `demo` | boolean |  | Örnek veri yüklü mü? |
| `category_id` | integer |  | Kategori |
| `summary` | jsonb |  | Özet [çevrilebilir] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `url` | varchar |  | Web adresi |
| `icon` | varchar |  | Simge |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**Açıklanmayan diğer sütunlar:** `maintainer`, `contributors`, `test_data`, `menus_by_module`, `reports_by_module`, `views_by_module`, `iap_paid_service`, `published_version`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`ir_module_category`](#ir_module_category) | `ir_module_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `module_country` (`module_id`, `country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country))

## ir_module_module_dependency

Modül bağımlılıkları

> Odoo modeli `ir.module.module.dependency`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Gereken modülün adı |
| `module_id` | integer |  | Modül |

**Açıklanmayan diğer sütunlar:** `auto_install_required`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `module_id` | [`ir_module_module`](#ir_module_module) | `ir_module_module.id` alanına eşit |

## ir_module_module_exclusion

Birbiriyle çakışan modüller

> Odoo modeli `ir.module.module.exclusion`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `module_id` | integer |  | Modül |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `module_id` | [`ir_module_module`](#ir_module_module) | `ir_module_module.id` alanına eşit |

## ir_module_category

Modül kategorileri

> Odoo modeli `ir.module.category`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `visible` | boolean |  | Görünür mü? |
| `exclusive` | boolean |  | Yalnızca biri mi kurulabilir? |
| `parent_id` | integer |  | Üst kayıt |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`ir_module_category`](#ir_module_category) | `ir_module_category.id` alanına eşit |

## ir_sequence

Belge numara serileri

> Odoo modeli `ir.sequence`, `base` modülüyle gelir.

> Fatura numaraları buradan değil, son belgenin numarasından türetilir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Serinin kodu (ör. sale.order) |
| `implementation` | varchar |  | Yöntem (standard: Hızlı, boşluk olabilir, no_gap: Boşluksuz) |
| `prefix` | varchar |  | Ön ek |
| `suffix` | varchar |  | Son ek |
| `number_next` | integer |  | Sonraki numara; standart yöntemde gerçek sayaç PostgreSQL dizisindedir (`ir_sequence_` + numara) |
| `number_increment` | integer |  | Artış |
| `padding` | integer |  | Sıfırla tamamlanan uzunluk |
| `use_date_range` | boolean |  | Tarih aralığına göre ayrı sayaç var mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `implementation`, `number_next`, `number_increment`, `padding`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## ir_sequence_date_range

Numara serilerinin tarih aralıkları

> Odoo modeli `ir.sequence.date_range`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `number_next` | integer |  | Sonraki numara |
| `sequence_id` | integer |  | Numara serisi |
| `date_from` | date |  | Başlangıç tarihi |
| `date_to` | date |  | Bitiş tarihi |

**Boş olamaz:** `number_next`, `sequence_id`, `date_from`, `date_to`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sequence_id` | [`ir_sequence`](#ir_sequence) | `ir_sequence.id` alanına eşit |

## ir_attachment

Dosya ekleri, görseller ve belgeler

> Odoo modeli `ir.attachment`, `base` modülüyle gelir.

> Dosyanın kendisi çoğunlukla sunucu diskindedir (filestore); yolu `store_fname` alanındadır. `image_1920` gibi görsel alanları da sütun değildir, buraya `res_field` ile yazılır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Dosya adı |
| `type` | varchar |  | Tür (binary: Dosya, url: Bağlantı, cloud_storage: Bulut deposu) |
| `res_model` | varchar |  | Bağlı kaydın modeli |
| `res_id` | integer |  | Bağlı kaydın numarası |
| `res_field` | varchar |  | Dosyanın ait olduğu alan; normal eklerde boş |
| `url` | varchar | 1024 | Bağlantı adresi |
| `public` | boolean |  | Herkese açık mı? |
| `db_datas` | bytea |  | Dosya içeriği; yalnızca veritabanında saklanıyorsa dolu |
| `store_fname` | varchar |  | Diskteki dosya yolu |
| `file_size` | integer |  | Boyut (bayt) |
| `checksum` | varchar | 40 | SHA-1 özeti |
| `mimetype` | varchar |  | Dosya türü |
| `index_content` | text |  | Aranabilir metin içeriği |
| `description` | text |  | Açıklama |
| `key` | varchar |  | Anahtar [`website` modülü] |
| `company_id` | integer |  | Şirket |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `type`

**Açıklanmayan diğer sütunlar:** `theme_template_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## ir_config_parameter

Sistem parametreleri

> Odoo modeli `ir.config_parameter`, `base` modülüyle gelir.

> Gizli anahtarlar içerebilir; tamamını dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `key` | varchar |  | Parametre adı |
| `value` | text |  | Değer |

**Boş olamaz:** `key`

## ir_cron

Zamanlanmış görevler

> Odoo modeli `ir.cron`, `base` modülüyle gelir.

> Odoo bu modelde `ir.actions.server` alanlarını da gösterir, ama onlar bu tabloda değil, `ir_actions_server_id` ile bağlı `ir_act_server` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Görevi çalıştıran kullanıcı |
| `ir_actions_server_id` | integer |  | Çalışan sunucu işlemi |
| `cron_name` | varchar |  | Görev adı |
| `interval_number` | integer |  | Çalışma aralığı |
| `interval_type` | varchar |  | Aralığın birimi (minutes: Dakika, hours: Saat, days: Gün, weeks: Hafta, months: Ay) |
| `nextcall` | timestamp |  | Sonraki çalışma zamanı (UTC) |
| `lastcall` | timestamp |  | Son çalışma zamanı (UTC) |
| `priority` | integer |  | Öncelik; küçük olan önce çalışır |
| `failure_count` | integer |  | Art arda hata sayısı |
| `first_failure_date` | timestamp |  | İlk hatanın zamanı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `user_id`, `ir_actions_server_id`, `interval_number`, `interval_type`, `nextcall`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `ir_actions_server_id` | [`ir_act_server`](#ir_act_server) | `ir_act_server.id` alanına eşit |

## ir_cron_trigger

Görevlerin ek çalışma zamanları

> Odoo modeli `ir.cron.trigger`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `call_at` | timestamp |  | Çalışma zamanı |
| `cron_id` | integer |  | Zamanlanmış görev |

**Boş olamaz:** `call_at`, `cron_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cron_id` | [`ir_cron`](#ir_cron) | `ir_cron.id` alanına eşit |

## ir_cron_progress

Görevlerin ilerleme kayıtları

> Odoo modeli `ir.cron.progress`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `remaining` | integer |  | Kalan kayıt sayısı |
| `done` | integer |  | İşlenen kayıt sayısı |
| `timed_out_counter` | integer |  | Zaman aşımı sayısı |
| `deactivate` | boolean |  | Görev kapatılsın mı? |
| `cron_id` | integer |  | Zamanlanmış görev |

**Boş olamaz:** `cron_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cron_id` | [`ir_cron`](#ir_cron) | `ir_cron.id` alanına eşit |

## ir_default

Varsayılan değerler

> Odoo modeli `ir.default`, `base` modülüyle gelir.

> Şirkete bağlı alanlarda (`company_dependent`) kaydın kendi değeri yoksa buradaki değer geçerlidir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı; boşsa herkes |
| `field_id` | integer |  | Alan |
| `company_id` | integer |  | Şirket; boşsa hepsi |
| `condition` | varchar |  | Koşul |
| `json_value` | varchar |  | Değer (JSON metni) |

**Boş olamaz:** `field_id`, `json_value`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## ir_filters

Kayıtlı aramalar

> Odoo modeli `ir.filters`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `model_id` | varchar |  | Modelin adı |
| `sort` | varchar |  | Sıralama |
| `domain` | text |  | Kayıt süzgeci (Odoo domain ifadesi) |
| `context` | text |  | Ekran açılırken verilen bağlam değerleri |
| `is_default` | boolean |  | Varsayılan mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `model_id`, `sort`, `domain`, `context`

**Açıklanmayan diğer sütunlar:** `action_id`, `embedded_action_id`, `embedded_parent_res_id`

**Çoktan çoğa ilişki tabloları:** `ir_filters_res_users_rel` (`ir_filters_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## ir_logging

Veritabanına yazılan sunucu günlüğü

> Odoo modeli `ir.logging`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Günlüğün adı |
| `type` | varchar |  | Kaynak (client: Tarayıcı, server: Sunucu) |
| `dbname` | varchar |  | Veritabanı adı |
| `level` | varchar |  | Düzey |
| `path` | varchar |  | Dosya yolu |
| `func` | varchar |  | İşlev |
| `line` | varchar |  | Satır |
| `message` | text |  | Mesaj |

**Boş olamaz:** `name`, `type`, `path`, `func`, `line`, `message`

## ir_mail_server

Giden e-posta sunucuları

> Odoo modeli `ir.mail_server`, `base` modülüyle gelir.

> Parola ve özel anahtar içerir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `smtp_host` | varchar |  | Sunucu adresi |
| `smtp_port` | integer |  | Bağlantı noktası |
| `smtp_user` | varchar |  | Kullanıcı adı |
| `smtp_authentication` | varchar |  | Kimlik doğrulama (login: Kullanıcı adı, certificate: Sertifika, cli: Komut satırı, gmail: Gmail, outlook: Outlook) |
| `smtp_encryption` | varchar |  | Şifreleme. Değerler: `none`, `starttls_strict`, `starttls`, `ssl_strict`, `ssl` |
| `from_filter` | varchar |  | Bu sunucuyu kullanan gönderenler |
| `owner_user_id` | integer |  | Sahibi olan kullanıcı [`mail` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `smtp_authentication`, `smtp_encryption`

**Açıklanmayan diğer sütunlar:** `smtp_pass`, `smtp_ssl_certificate`, `smtp_ssl_private_key`, `smtp_debug`, `owner_limit_time`, `owner_limit_count`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## ir_ui_menu

Menüler

> Odoo modeli `ir.ui.menu`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Menü adı [çevrilebilir] |
| `action` | varchar |  | Açılan işlem (model,numara) |
| `web_icon` | varchar |  | Simge |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`ir_ui_menu`](#ir_ui_menu) | `ir_ui_menu.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_ui_menu_group_rel`](25-iliski-tablolari.md#ir_ui_menu_group_rel) (`menu_id`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## ir_ui_view

Ekran görünümleri

> Odoo modeli `ir.ui.view`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Görünüm adı |
| `type` | varchar |  | Görünüm türü. Değerler: `list`, `form`, `graph`, `pivot`, `calendar`, `kanban`, `search`, `card`, `qweb`, `hierarchy`, `activity` |
| `model` | varchar |  | Modelin adı |
| `key` | varchar |  | Teknik anahtar |
| `arch_db` | jsonb |  | Görünümün XML içeriği [çevrilebilir] |
| `arch_fs` | varchar |  | Kaynak dosya |
| `inherit_id` | integer |  | Değiştirdiği görünüm |
| `mode` | varchar |  | Biçim (primary: Ana görünüm, extension: Ek) |
| `priority` | integer |  | Öncelik; küçük olan önce |
| `visibility` | varchar |  | Sayfayı görenler (public: Herkes, connected: Giriş yapanlar, restricted_group: Yetki grubu, password: Parolayı bilenler) [`website` modülü] |
| `notes` | text |  | Notlar |
| `technical_usage` | varchar |  | Teknik kullanım türü. Değerler: `mail_post_source`, `mass_mailing` |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? [`website` modülü] |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir, `website` modülü] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir, `website` modülü] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir, `website` modülü] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli [`website` modülü] |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir, `website` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `mode`, `priority`, `visibility`

**Açıklanmayan diğer sütunlar:** `arch_updated`, `arch_prev`, `customize_show`, `track`, `visibility_password`, `theme_template_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `inherit_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `ir_ui_view_group_rel` (`view_id`, `group_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## ir_ui_view_custom

Kullanıcının değiştirdiği pano görünümleri

> Odoo modeli `ir.ui.view.custom`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `ref_id` | integer |  | Özgün görünüm |
| `arch` | text |  | İçerik |

**Boş olamaz:** `user_id`, `ref_id`, `arch`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `ref_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |

## ir_asset

Ekran dosyaları (JavaScript, CSS) listesi

> Odoo modeli `ir.asset`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `bundle` | varchar |  | Paket adı |
| `directive` | varchar |  | İşlem (append: Sona ekle, prepend: Başa ekle, remove: Çıkar, replace: Değiştir gibi) |
| `path` | varchar |  | Dosya yolu |
| `target` | varchar |  | Hedef |
| `key` | varchar |  | Anahtar [`website` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `bundle`, `path`, `sequence`

**Açıklanmayan diğer sütunlar:** `theme_template_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## ir_actions

İşlemlerin üst tablosu

> Odoo modeli `ir.actions.actions`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

> `ir_act_window`, `ir_act_server`, `ir_act_url`, `ir_act_client` ve `ir_act_report_xml` tabloları PostgreSQL tablo kalıtımıyla bu tablodan türer. `ir_actions` sorgulanınca hepsinin ortak sütunları gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | İşlem adı [çevrilebilir] |
| `type` | varchar |  | İşlemin model adı |
| `path` | varchar |  | Web adresinde görünen ad |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |

**Boş olamaz:** `name`, `type`, `binding_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

## ir_act_window

Ekran açan işlemler

> Odoo modeli `ir.actions.act_window`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `type` | varchar |  | İşlemin model adı |
| `res_model` | varchar |  | Açılan model |
| `domain` | varchar |  | Kayıt süzgeci |
| `view_mode` | varchar |  | Ekran türleri (ör. list,form) |
| `target` | varchar |  | Açılış yeri (current: Aynı pencere, new: Üst pencere, fullscreen: Tam ekran, main: Ana ekran) |
| `res_id` | integer |  | Doğrudan açılan kayıt |
| `search_view_id` | integer |  | Arama görünümü |
| `usage` | varchar |  | Kullanım yeri |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `view_id` | integer |  | Ekran görünümü |
| `context` | varchar |  | Ekran açılırken verilen bağlam değerleri |
| `limit` | integer |  | En çok kayıt sayısı |

**Boş olamaz:** `name`, `type`, `res_model`, `view_mode`, `binding_type`, `context`

**Açıklanmayan diğer sütunlar:** `mobile_view_mode`, `filter`, `cache`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `search_view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `ir_act_window_group_rel` (`act_id`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## ir_act_window_view

İşlemin kullandığı görünümler

> Odoo modeli `ir.actions.act_window.view`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `act_window_id` | integer |  | Ekran işlemi |
| `view_mode` | varchar |  | Ekran türü. Değerler: `list`, `form`, `graph`, `pivot`, `calendar`, `kanban`, `hierarchy`, `activity` |
| `view_id` | integer |  | Ekran görünümü |
| `multi` | boolean |  | Yalnızca liste ekranında mı görünür? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `view_mode`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `act_window_id` | [`ir_act_window`](#ir_act_window) | `ir_act_window.id` alanına eşit |
| `view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |

## ir_act_url

Web adresi açan işlemler

> Odoo modeli `ir.actions.act_url`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `type` | varchar |  | İşlemin model adı |
| `target` | varchar |  | Açılış yeri (new: Yeni pencere, self: Aynı pencere, download: İndirme) |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `url` | text |  | Web adresi |

**Boş olamaz:** `name`, `type`, `target`, `binding_type`, `url`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

## ir_act_client

Tarayıcıda çalışan işlemler

> Odoo modeli `ir.actions.client`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `type` | varchar |  | İşlemin model adı |
| `tag` | varchar |  | İşlemin teknik adı |
| `target` | varchar |  | Açılış yeri (current: Aynı pencere, new: Üst pencere, fullscreen: Tam ekran, main: Ana ekran) |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `context` | varchar |  | Ekran açılırken verilen bağlam değerleri |

**Boş olamaz:** `name`, `type`, `tag`, `binding_type`, `context`

**Açıklanmayan diğer sütunlar:** `params_store`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

## ir_act_server

Sunucu işlemleri (otomatik adımlar)

> Odoo modeli `ir.actions.server`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | text |  | Python kodu |
| `state` | varchar |  | Yaptığı iş (object_write: Kayıt güncelleme, object_create: Kayıt açma, object_copy: Kayıt kopyalama, code: Python kodu, webhook: Web bildirimi, multi: Birden çok işlem, next_activity: Aktivite açma, mail_post: Mesaj gönderme, log_note: Not yazma, followers: İzleyici ekleme, remove_followers: İzleyici çıkarma, sms: SMS gönderme) |
| `type` | varchar |  | İşlemin model adı |
| `usage` | varchar |  | Kullanım (ir_actions_server: Sunucu işlemi, ir_cron: Zamanlanmış görev, base_automation: Otomasyon kuralı) |
| `model_id` | integer |  | Üzerinde çalıştığı model |
| `crud_model_id` | integer |  | Açılacak kaydın modeli |
| `update_path` | varchar |  | Güncellenecek alan |
| `value` | text |  | Yazılacak değer |
| `evaluation_type` | varchar |  | Değerin türü (value: Sabit, sequence: Numara serisi, equation: Hesaplama) |
| `base_automation_id` | integer |  | Bağlı otomasyon kuralı [`base_automation` modülü] |
| `webhook_url` | varchar |  | Web bildirimi adresi |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `parent_id` | integer |  | Üst kayıt |
| `sequence_id` | integer |  | Numara serisi |
| `template_id` | integer |  | E-posta şablonu [`mail` modülü] |
| `sms_template_id` | integer |  | SMS şablonu [`sms` modülü] |
| `activity_type_id` | integer |  | Aktivite türü [`mail` modülü] |
| `sequence` | integer |  | Sıra |
| `activity_plan_id` | integer |  | Aktivite planı [`mail` modülü] |

**Boş olamaz:** `name`, `state`, `type`, `usage`, `model_id`, `binding_type`

**Açıklanmayan diğer sütunlar:** `automated_name`, `link_field_id`, `update_field_id`, `update_property`, `update_related_model_id`, `update_m2m_operation`, `update_boolean_value`, `html_value`, `resource_ref`, `selection_value`, `property_selection`, `followers_type`, `followers_partner_field_name`, `mail_post_autofollow`, `log_note_note`, `activity_user_id`, `activity_summary`, `activity_note`, `activity_date_deadline_range`, `activity_date_deadline_range_type`, `activity_user_type`, `activity_user_field_name`, `activity_role_id`, `website_path`, `website_published`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `crud_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `base_automation_id` | [`base_automation`](#base_automation) | `base_automation.id` alanına eşit |
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `parent_id` | [`ir_act_server`](#ir_act_server) | `ir_act_server.id` alanına eşit |
| `sequence_id` | [`ir_sequence`](#ir_sequence) | `ir_sequence.id` alanına eşit |
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `activity_plan_id` | [`mail_activity_plan`](21-mesajlasma.md#mail_activity_plan) | `mail_activity_plan.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_act_server_group_rel`](25-iliski-tablolari.md#ir_act_server_group_rel) (`act_id`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); `ir_act_server_webhook_field_rel` (`server_id`, `field_id` → [`ir_model_fields`](#ir_model_fields)); `ir_act_server_res_partner_rel` (`ir_act_server_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); `ir_act_server_mail_message_subtype_rel` (`ir_act_server_id`, `mail_message_subtype_id` → [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype))

## ir_act_report_xml

Yazdırılan raporlar

> Odoo modeli `ir.actions.report`, `base` modülüyle gelir. Tablo adı model adından farklıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `type` | varchar |  | İşlemin model adı |
| `report_name` | varchar |  | Şablonun teknik adı |
| `report_type` | varchar |  | Biçim. Değerler: `qweb-html`, `qweb-pdf`, `qweb-text`, `qweb-pdf-wkhtmltopdf`, `qweb-pdf-paper-muncher` |
| `model` | varchar |  | Modelin adı |
| `print_report_name` | jsonb |  | Dosya adı ifadesi [çevrilebilir] |
| `attachment` | varchar |  | Ek olarak saklanırken kullanılan ad |
| `attachment_use` | boolean |  | Saklanan kopya kullanılsın mı? |
| `is_invoice_report` | boolean |  | Fatura çıktısı mı? [`account` modülü] |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `multi` | boolean |  | Yalnızca liste ekranında mı görünür? |
| `paperformat_id` | integer |  | Kâğıt biçimi |
| `domain` | varchar |  | Kayıt süzgeci (Odoo domain ifadesi) |

**Boş olamaz:** `name`, `type`, `report_name`, `report_type`, `model`, `binding_type`

**Açıklanmayan diğer sütunlar:** `save_as_attachment`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `paperformat_id` | [`report_paperformat`](#report_paperformat) | `report_paperformat.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `res_groups_report_rel` (`uid`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); `ir_act_report_xml_printer_printer_rel` (`ir_act_report_xml_id`, `printer_printer_id` → [`printer_printer`](#printer_printer))

## report_paperformat

Kâğıt biçimleri

> Odoo modeli `report.paperformat`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `format` | varchar |  | Kâğıt boyutu |
| `margin_top` | double precision |  | Üst boşluk (mm) |
| `margin_bottom` | double precision |  | Alt boşluk (mm) |
| `margin_left` | double precision |  | Sol boşluk (mm) |
| `margin_right` | double precision |  | Sağ boşluk (mm) |
| `page_height` | integer |  | Sayfa yüksekliği (mm) |
| `page_width` | integer |  | Sayfa genişliği (mm) |
| `orientation` | varchar |  | Yön (Portrait: Dikey, Landscape: Yatay) |
| `header_line` | boolean |  | Başlık çizgisi olsun mu? |
| `header_spacing` | integer |  | Başlık boşluğu (mm) |
| `dpi` | integer |  | Çözünürlük |
| `disable_shrinking` | boolean |  | Küçültme kapalı mı? |
| `default` | boolean |  | Varsayılan mı? |

**Boş olamaz:** `name`, `dpi`

**Açıklanmayan diğer sütunlar:** `css_margins`

## ir_exports

Kayıtlı dışa aktarma listeleri

> Odoo modeli `ir.exports`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `resource` | varchar |  | Modelin adı |

**Çoktan çoğa ilişki tabloları:** `ir_exports_res_lang_rel` (`ir_exports_id`, `res_lang_id` → [`res_lang`](01-kisi-sirket-kullanici.md#res_lang))

## ir_exports_line

Dışa aktarma listesinin alanları

> Odoo modeli `ir.exports.line`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Alan adı |
| `export_id` | integer |  | Liste |
| `sequence` | integer |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `export_id` | [`ir_exports`](#ir_exports) | `ir_exports.id` alanına eşit |

## base_automation

Otomasyon kuralları

> Odoo modeli `base.automation`, `base_automation` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Kural adı [çevrilebilir] |
| `model_id` | integer |  | İzlenen model |
| `trigger` | varchar |  | Tetikleyen olay (on_create_or_write: Kaydedilince, on_create: Oluşunca, on_write: Değişince, on_unlink: Silinince, on_time: Tarihe göre, on_time_created: Oluştuktan sonra, on_time_updated: Değiştikten sonra, on_change: Ekranda değişince, on_webhook: Web bildirimiyle, on_stage_set: Aşama seçilince, on_user_set: Kullanıcı seçilince, on_tag_set: Etiket eklenince, on_state_set: Durum seçilince, on_priority_set: Öncelik seçilince, on_archive: Arşivlenince, on_unarchive: Arşivden çıkınca, on_message_received: Mesaj gelince, on_message_sent: Mesaj gidince) |
| `trg_date_id` | integer |  | Esas alınan tarih alanı |
| `trg_date_range` | integer |  | Süre |
| `trg_date_range_type` | varchar |  | Sürenin birimi (minutes: Dakika, hour: Saat, day: Gün, month: Ay) |
| `trg_date_range_mode` | varchar |  | Süre yönü (after: Sonra, before: Önce) |
| `filter_pre_domain` | varchar |  | Değişiklikten önceki süzgeç |
| `filter_domain` | varchar |  | Uygulama süzgeci |
| `last_run` | timestamp |  | Son çalışma zamanı |
| `webhook_uuid` | varchar |  | Web bildirimi kimliği |
| `description` | text |  | Açıklama |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `model_id`, `trigger`

**Açıklanmayan diğer sütunlar:** `record_getter`, `log_webhook_calls`, `trg_selection_field_id`, `trg_field_ref`, `trg_date_calendar_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `trg_date_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `base_automation_onchange_fields_rel` (`base_automation_id`, `ir_model_fields_id` → [`ir_model_fields`](#ir_model_fields)); `base_automation_ir_model_fields_rel` (`base_automation_id`, `ir_model_fields_id` → [`ir_model_fields`](#ir_model_fields))

## auth_oauth_provider

Dış kimlik sağlayıcılar (OAuth)

> Odoo modeli `auth.oauth.provider`, `auth_oauth` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `client_id` | varchar |  | İstemci kimliği |
| `auth_endpoint` | varchar |  | Giriş adresi |
| `validation_endpoint` | varchar |  | Doğrulama adresi |
| `enabled` | boolean |  | Açık mı? |
| `body` | jsonb |  | Giriş düğmesinin yazısı [çevrilebilir] |
| `scope` | varchar |  | İstenen bilgiler |
| `icon` | varchar |  | Simge |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `auth_endpoint`, `validation_endpoint`, `body`

**Açıklanmayan diğer sütunlar:** `data_endpoint`, `css_class`

## certificate_certificate

Elektronik sertifikalar

> Odoo modeli `certificate.certificate`, `certificate` modülüyle gelir.

> Parola ve özel anahtar bağlantısı içerir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `subject_common_name` | varchar |  | Sertifika sahibinin adı |
| `serial_number` | varchar |  | Seri numarası |
| `date_start` | timestamp |  | Geçerlilik başlangıcı |
| `date_end` | timestamp |  | Geçerlilik bitişi |
| `content_format` | varchar |  | Dosya biçimi. Değerler: `der`, `pem`, `pkcs12` |
| `public_key_id` | integer |  | Açık anahtar |
| `scope` | varchar |  | Kullanım (general: Genel, ca: Sertifika makamı) |
| `private_key_id` | integer |  | Özel anahtar |
| `loading_error` | text |  | Dosya okunurken oluşan hata |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `company_id`

**Açıklanmayan diğer sütunlar:** `pkcs12_password`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `public_key_id` | [`certificate_key`](#certificate_key) | `certificate_key.id` alanına eşit |
| `private_key_id` | [`certificate_key`](#certificate_key) | `certificate_key.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## certificate_key

Şifreleme anahtarları

> Odoo modeli `certificate.key`, `certificate` modülüyle gelir.

> Özel anahtar içerebilir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `public` | boolean |  | Açık anahtar mı? |
| `password` | varchar |  | Parola (rapora almayın) |
| `loading_error` | text |  | Dosya okunurken oluşan hata |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## printer_printer

Ağ yazıcıları

> Odoo modeli `printer.printer`, `printer` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `type` | varchar |  | Tür (zpl: Etiket, epos: Fiş) |
| `ip_address` | varchar |  | IP adresi |

**Boş olamaz:** `name`, `type`

**Çoktan çoğa ilişki tabloları:** `ir_act_report_xml_printer_printer_rel` (`printer_printer_id`, `ir_act_report_xml_id` → [`ir_act_report_xml`](#ir_act_report_xml))
