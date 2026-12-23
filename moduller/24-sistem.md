# Sistem ve Yetki Modülü

[← Ana sayfa](../README.md) · 69 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ir_model`](#ir_model) | Modeller: Odoo'nun kendi veri sözlüğü | 16 |
| [`ir_model_fields`](#ir_model_fields) | Model alanları | 42 |
| [`ir_model_fields_selection`](#ir_model_fields_selection) | Seçmeli alanların değerleri | 4 |
| [`ir_model_inherit`](#ir_model_inherit) | Modeller arası kalıtım | 3 |
| [`ir_model_constraint`](#ir_model_constraint) | Veritabanı kısıtları | 6 |
| [`ir_model_relation`](#ir_model_relation) | Çoktan çoğa ilişki tablolarının listesi | 3 |
| [`ir_model_data`](#ir_model_data) | Kayıtların dış kimlikleri (XML ID) | 5 |
| [`ir_access`](#ir_access) | Erişim yetkileri | 7 |
| [`ir_module_module`](#ir_module_module) | Modüller | 25 |
| [`ir_module_module_dependency`](#ir_module_module_dependency) | Modül bağımlılıkları | 3 |
| [`ir_module_module_exclusion`](#ir_module_module_exclusion) | Birbiriyle çakışan modüller | 2 |
| [`ir_module_category`](#ir_module_category) | Modül kategorileri | 6 |
| [`ir_sequence`](#ir_sequence) | Belge numara serileri | 11 |
| [`ir_sequence_date_range`](#ir_sequence_date_range) | Numara serilerinin tarih aralıkları | 4 |
| [`ir_attachment`](#ir_attachment) | Dosya ekleri, görseller ve belgeler | 19 |
| [`ir_config_parameter`](#ir_config_parameter) | Sistem parametreleri | 2 |
| [`ir_cron`](#ir_cron) | Zamanlanmış görevler | 11 |
| [`ir_cron_trigger`](#ir_cron_trigger) | Görevlerin ek çalışma zamanları | 2 |
| [`ir_cron_progress`](#ir_cron_progress) | Görevlerin ilerleme kayıtları | 5 |
| [`ir_default`](#ir_default) | Varsayılan değerler | 5 |
| [`ir_filters`](#ir_filters) | Kayıtlı aramalar | 10 |
| [`ir_logging`](#ir_logging) | Veritabanına yazılan sunucu günlüğü | 8 |
| [`ir_mail_server`](#ir_mail_server) | Giden e-posta sunucuları | 22 |
| [`ir_ui_menu`](#ir_ui_menu) | Menüler | 7 |
| [`ir_ui_view`](#ir_ui_view) | Ekran görünümleri | 26 |
| [`ir_ui_view_custom`](#ir_ui_view_custom) | Kullanıcının değiştirdiği pano görünümleri | 3 |
| [`ir_asset`](#ir_asset) | Ekran dosyaları (JavaScript, CSS) listesi | 10 |
| [`ir_actions`](#ir_actions) | İşlemlerin üst tablosu | 8 |
| [`ir_act_window`](#ir_act_window) | Ekran açan işlemler | 21 |
| [`ir_act_window_view`](#ir_act_window_view) | İşlemin kullandığı görünümler | 5 |
| [`ir_act_url`](#ir_act_url) | Web adresi açan işlemler | 10 |
| [`ir_act_client`](#ir_act_client) | Tarayıcıda çalışan işlemler | 13 |
| [`ir_act_server`](#ir_act_server) | Sunucu işlemleri (otomatik adımlar) | 50 |
| [`ir_act_report_xml`](#ir_act_report_xml) | Yazdırılan raporlar | 19 |
| [`report_paperformat`](#report_paperformat) | Kâğıt biçimleri | 15 |
| [`ir_exports`](#ir_exports) | Kayıtlı dışa aktarma listeleri | 2 |
| [`ir_exports_line`](#ir_exports_line) | Dışa aktarma listesinin alanları | 3 |
| [`base_automation`](#base_automation) | Otomasyon kuralları | 18 |
| [`auth_oauth_provider`](#auth_oauth_provider) | Dış kimlik sağlayıcılar (OAuth) | 11 |
| [`certificate_certificate`](#certificate_certificate) | Elektronik sertifikalar | 13 |
| [`certificate_key`](#certificate_key) | Şifreleme anahtarları | 6 |
| [`printer_printer`](#printer_printer) | Ağ yazıcıları | 3 |
| [`ir_actions_server_history`](#ir_actions_server_history) | Sunucu işlemlerindeki kodun önceki sürümleri | 2 |
| [`ir_actions_todo`](#ir_actions_todo) | Kurulumda bir kez çalışan adımlar | 4 |
| [`ir_embedded_actions`](#ir_embedded_actions) | Ekranların üstüne eklenen gömülü işlemler | 11 |
| [`properties_base_definition`](#properties_base_definition) | Model bazında tanımlanan ek alanlar | 2 |
| [`report_layout`](#report_layout) | Belge tasarımı seçenekleri | 5 |
| [`ir_profile`](#ir_profile) | Başarım ölçümü kayıtları | 11 |
| [`ir_profile_query`](#ir_profile_query) | Ölçümde bulunan tekil SQL sorguları | 5 |
| [`res_users_settings_embedded_action`](#res_users_settings_embedded_action) | Kullanıcının gömülü işlem tercihleri | 7 |
| [`res_company_ldap`](#res_company_ldap) | LDAP ile giriş ayarları | 11 |
| [`auth_passkey_key`](#auth_passkey_key) | Geçiş anahtarları (parolasız giriş) | 3 |
| [`base_geo_provider`](#base_geo_provider) | Adresten konum bulma hizmetleri | 2 |
| [`base_import_mapping`](#base_import_mapping) | Dosyadan aktarmada hatırlanan sütun eşlemeleri | 3 |
| [`onboarding_onboarding`](#onboarding_onboarding) | Kurulum panelleri | 5 |
| [`onboarding_onboarding_step`](#onboarding_onboarding_step) | Kurulum panelinin adımları | 10 |
| [`onboarding_progress`](#onboarding_progress) | Kurulum panellerinin ilerlemesi | 4 |
| [`onboarding_progress_step`](#onboarding_progress_step) | Kurulum adımlarının ilerlemesi | 3 |
| [`web_tour_tour`](#web_tour_tour) | Tanıtım turları | 6 |
| [`web_tour_tour_step`](#web_tour_tour_step) | Tanıtım turunun adımları | 6 |
| [`portal_entry`](#portal_entry) | Müşteri portalındaki kutular | 8 |
| [`data_recycle_model`](#data_recycle_model) | Eski kayıtları temizleme kuralları | 14 |
| [`data_recycle_record`](#data_recycle_record) | Temizlenmeyi bekleyen kayıtlar | 6 |
| [`privacy_log`](#privacy_log) | Kişisel veri arama ve silme kayıtları | 7 |
| [`iap_account`](#iap_account) | Odoo'nun ücretli hizmet hesapları | 8 |
| [`iap_service`](#iap_service) | Odoo'nun ücretli hizmetleri | 6 |
| [`iap_service_pack`](#iap_service_pack) | Ücretli hizmetlerin kredi paketleri | 5 |
| [`res_users_apikeys`](#res_users_apikeys) | API anahtarları | 6 |
| [`auth_totp_device`](#auth_totp_device) | İki aşamalı doğrulamada güvenilen cihazlar | 6 |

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
| `fold_name` | varchar |  | Kanban sütununun kapalı gösterileceğini belirleyen alan |
| `is_mail_blacklist` | boolean |  | E-posta engel listesi denetleniyor mu? [`mail` modülü] |
| `website_form_default_field_id` | integer |  | Web formundaki tanımsız bilgilerin yazıldığı alan [`website` modülü] |
| `website_form_label` | jsonb |  | Web formunda işlemin adı [çevrilebilir, `website` modülü] |
| `website_form_key` | varchar |  | Web formunda modeli tanıtan kısa ad [`website` modülü] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |

**Boş olamaz:** `name`, `model`, `order`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_form_default_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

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
| `relation_field_id` | integer |  | Karşı modeldeki alanın kaydı |
| `related_field_id` | integer |  | Değerin alındığı alanın kaydı |
| `relation_model_field` | varchar |  | Çoklu model bağlantılarında model adını tutan alan |
| `group_expand` | boolean |  | Kanban gruplamasında boş gruplar da gösterilsin mi? |
| `sanitize` | boolean |  | HTML içeriği zararlı kodlardan temizlensin mi? |
| `sanitize_overridable` | boolean |  | Temizleme yetkili kullanıcılarca aşılabilir mi? |
| `sanitize_tags` | boolean |  | HTML etiketleri temizlensin mi? |
| `sanitize_attributes` | boolean |  | HTML öznitelikleri temizlensin mi? |
| `sanitize_style` | boolean |  | Biçim (style) kodları temizlensin mi? |
| `sanitize_form` | boolean |  | Form etiketleri temizlensin mi? |
| `strip_style` | boolean |  | Biçim kodları tümden atılsın mı? |
| `strip_classes` | boolean |  | CSS sınıfları tümden atılsın mı? |
| `serialization_field_id` | integer |  | Değerin içinde saklandığı ortak alan (seyrek alanlarda) [`base_sparse_field` modülü] |
| `website_form_blacklisted` | boolean |  | Web formlarında kullanımı yasak mı? [`website` modülü] |
| `model_id` | integer |  | Model kaydı |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `index` | varchar |  | İndeks veya sıra. Değerler: `btree`, `btree_not_null`, `trigram` |
| `domain` | varchar |  | Kayıt süzgeci (Odoo domain ifadesi) |
| `selectable` | boolean |  | Seçilebilir mi? |

**Boş olamaz:** `name`, `state`, `model`, `field_description`, `ttype`, `model_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `relation_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `related_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `serialization_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_model_fields_group_rel`](25-iliski-tablolari.md#ir_model_fields_group_rel) (`field_id`, `group_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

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

> Tam dış kimlik, `module` ve `name` değerlerinin noktayla birleşmiş hâlidir (ör. `base.main_company`).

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
| `maintainer` | varchar |  | Bakımını yapan |
| `contributors` | text |  | Katkıda bulunanlar |
| `published_version` | varchar |  | Depoda yayımlanan sürüm |
| `test_data` | boolean |  | Deneme verisi yüklü mü? |
| `menus_by_module` | text |  | Modülün menüleri |
| `reports_by_module` | text |  | Modülün raporları |
| `views_by_module` | text |  | Modülün görünümleri |
| `iap_paid_service` | boolean |  | Ücretli çevrim içi hizmet kullanıyor mu? |
| `category_id` | integer |  | Kategori |
| `summary` | jsonb |  | Özet [çevrilebilir] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `url` | varchar |  | Web adresi |
| `icon` | varchar |  | Simge |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`ir_module_category`](#ir_module_category) | `ir_module_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`module_country`](25-iliski-tablolari.md#module_country) (`module_id`, `country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country))

## ir_module_module_dependency

Modül bağımlılıkları

> Odoo modeli `ir.module.module.dependency`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Gereken modülün adı |
| `module_id` | integer |  | Modül |
| `auto_install_required` | boolean |  | Kendiliğinden kurulum için gerekli mi? |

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
| `theme_template_id` | integer |  | Temadaki kaynağı [`website` modülü] |
| `description` | text |  | Açıklama |
| `key` | varchar |  | Anahtar [`website` modülü] |
| `company_id` | integer |  | Şirket |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `type`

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
| `action_id` | integer |  | Aramanın kaydedildiği ekran |
| `embedded_action_id` | integer |  | Aramanın kaydedildiği gömülü işlem |
| `embedded_parent_res_id` | integer |  | Gömülü işlemin üst kaydı |
| `domain` | text |  | Kayıt süzgeci (Odoo domain ifadesi) |
| `context` | text |  | Ekran açılırken verilen bağlam değerleri |
| `is_default` | boolean |  | Varsayılan mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `model_id`, `sort`, `domain`, `context`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `action_id` | [`ir_actions`](#ir_actions) | `ir_actions.id` alanına eşit |
| `embedded_action_id` | [`ir_embedded_actions`](#ir_embedded_actions) | `ir_embedded_actions.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_filters_res_users_rel`](25-iliski-tablolari.md#ir_filters_res_users_rel) (`ir_filters_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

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
| `smtp_pass` | varchar |  | Parola (sorgulamayın) |
| `smtp_ssl_certificate` | bytea |  | İstemci sertifikası |
| `smtp_ssl_private_key` | bytea |  | Özel anahtar (sorgulamayın) |
| `smtp_debug` | boolean |  | Bağlantı ayrıntıları günlüğe yazılsın mı? |
| `owner_limit_time` | timestamp |  | Kişisel sunucuda gönderim sayacının başladığı an [`mail` modülü] |
| `owner_limit_count` | integer |  | Kişisel sunucuda son dakikada gönderilen e-posta sayısı [`mail` modülü] |
| `google_gmail_refresh_token` | varchar |  | Gmail yenileme anahtarı (gizli) [`google_gmail` modülü] |
| `google_gmail_access_token` | varchar |  | Gmail erişim anahtarı (gizli) [`google_gmail` modülü] |
| `google_gmail_access_token_expiration` | integer |  | Gmail anahtarının bitişi (Unix zamanı) [`google_gmail` modülü] |
| `microsoft_outlook_refresh_token` | varchar |  | Outlook yenileme anahtarı (gizli) [`microsoft_outlook` modülü] |
| `microsoft_outlook_access_token` | varchar |  | Outlook erişim anahtarı (gizli) [`microsoft_outlook` modülü] |
| `microsoft_outlook_access_token_expiration` | integer |  | Outlook anahtarının bitişi (Unix zamanı) [`microsoft_outlook` modülü] |
| `owner_user_id` | integer |  | Sahibi olan kullanıcı [`mail` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `smtp_authentication`, `smtp_encryption`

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
| `arch_updated` | boolean |  | Ekrandan değiştirildi mi? |
| `arch_prev` | text |  | Son değişiklikten önceki içerik |
| `customize_show` | boolean |  | Site düzenleyicide açılıp kapanabilir mi? [`portal` modülü] |
| `track` | boolean |  | Sayfa ziyaretleri kaydedilsin mi? [`website` modülü] |
| `visibility_password` | varchar |  | Sayfa parolası; parola özeti tutar, dışa aktarmayın [`website` modülü] |
| `theme_template_id` | integer |  | Temadaki kaynağı [`website` modülü] |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `inherit_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_ui_view_group_rel`](25-iliski-tablolari.md#ir_ui_view_group_rel) (`view_id`, `group_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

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
| `theme_template_id` | integer |  | Temadaki kaynağı [`website` modülü] |
| `target` | varchar |  | Hedef |
| `key` | varchar |  | Anahtar [`website` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `bundle`, `path`, `sequence`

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
| `mobile_view_mode` | varchar |  | Telefonda ilk açılan ekran türü |
| `filter` | boolean |  | Süzgeç olarak mı kullanılır? |
| `cache` | boolean |  | Veriler tarayıcıda önbelleğe alınsın mı? |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `search_view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_act_window_group_rel`](25-iliski-tablolari.md#ir_act_window_group_rel) (`act_id`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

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
| `params_store` | text |  | Ek parametreler |
| `path` | varchar |  | Yol |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `explanation` | text |  | Kaydın ne işe yaradığını anlatan metin |
| `binding_model_id` | integer |  | İşlemin menüsünde göründüğü model |
| `binding_type` | varchar |  | Hangi menüde görünür (action: İşlem, report: Yazdır) |
| `binding_view_types` | varchar |  | Bağlantının göründüğü ekran türleri |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `context` | varchar |  | Ekran açılırken verilen bağlam değerleri |

**Boş olamaz:** `name`, `type`, `tag`, `binding_type`, `context`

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
| `activity_user_id` | integer |  | Açılacak aktivitenin sorumlusu [`mail` modülü] |
| `activity_summary` | varchar |  | Açılacak aktivitenin özeti [`mail` modülü] |
| `activity_note` | text |  | Açılacak aktivitenin notu [`mail` modülü] |
| `activity_date_deadline_range` | integer |  | Aktivitenin kaç birim sonra biteceği [`mail` modülü] |
| `activity_date_deadline_range_type` | varchar |  | Aktivite süresinin birimi (days: Gün, weeks: Hafta, months: Ay) [`mail` modülü] |
| `activity_user_type` | varchar |  | Aktivite sorumlusunun seçimi (specific: Belirli kullanıcı, role: Belirli rol, generic: Kayıttaki alandan) [`mail` modülü] |
| `activity_user_field_name` | varchar |  | Sorumlunun alındığı alan [`mail` modülü] |
| `activity_role_id` | integer |  | Aktiviteden sorumlu rol [`mail` modülü] |
| `automated_name` | varchar |  | Sistemin verdiği ad |
| `link_field_id` | integer |  | Yeni kaydın bağlanacağı alan |
| `update_field_id` | integer |  | Güncellenecek alan |
| `update_property` | varchar |  | Güncellenecek ek alan (özellik) |
| `update_related_model_id` | integer |  | Güncellenen alanın bağlı olduğu model |
| `update_m2m_operation` | varchar |  | Çoklu bağlantıda işlem (add: Ekle, remove: Çıkar, set: Bununla değiştir, clear: Boşalt) |
| `update_boolean_value` | varchar |  | Mantıksal alana yazılacak değer (true: Evet, false: Hayır) |
| `html_value` | text |  | HTML alana yazılacak değer |
| `resource_ref` | varchar |  | Bağlantı alanına yazılacak kayıt (model,numara) |
| `selection_value` | integer |  | Seçmeli alana yazılacak değer |
| `property_selection` | varchar |  | Seçmeli ek alana yazılacak değer |
| `followers_type` | varchar |  | Eklenecek izleyiciler (specific: Belirli kişiler, generic: Kayıttaki alandan) [`mail` modülü] |
| `followers_partner_field_name` | varchar |  | İzleyicilerin alındığı alan [`mail` modülü] |
| `mail_post_autofollow` | boolean |  | Alıcılar kaydın izleyicisi olsun mu? [`mail` modülü] |
| `log_note_note` | jsonb |  | Yazılacak iç not [çevrilebilir, `mail` modülü] |
| `website_path` | varchar |  | İşlemi çağıran web adresi [`website` modülü] |
| `website_published` | boolean |  | Web sitesinden çağrılabilir mi? [`website` modülü] |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `crud_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `base_automation_id` | [`base_automation`](#base_automation) | `base_automation.id` alanına eşit |
| `activity_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `activity_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | `res_role.id` alanına eşit |
| `link_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `update_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `update_related_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `selection_value` | [`ir_model_fields_selection`](#ir_model_fields_selection) | `ir_model_fields_selection.id` alanına eşit |
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `parent_id` | [`ir_act_server`](#ir_act_server) | `ir_act_server.id` alanına eşit |
| `sequence_id` | [`ir_sequence`](#ir_sequence) | `ir_sequence.id` alanına eşit |
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `activity_plan_id` | [`mail_activity_plan`](21-mesajlasma.md#mail_activity_plan) | `mail_activity_plan.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_act_server_group_rel`](25-iliski-tablolari.md#ir_act_server_group_rel) (`act_id`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`ir_act_server_webhook_field_rel`](25-iliski-tablolari.md#ir_act_server_webhook_field_rel) (`server_id`, `field_id` → [`ir_model_fields`](#ir_model_fields)); [`ir_act_server_res_partner_rel`](25-iliski-tablolari.md#ir_act_server_res_partner_rel) (`ir_act_server_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`ir_act_server_mail_message_subtype_rel`](25-iliski-tablolari.md#ir_act_server_mail_message_subtype_rel) (`ir_act_server_id`, `mail_message_subtype_id` → [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype))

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
| `save_as_attachment` | boolean |  | Çıktı ek olarak saklansın mı? |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `paperformat_id` | [`report_paperformat`](#report_paperformat) | `report_paperformat.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_groups_report_rel`](25-iliski-tablolari.md#res_groups_report_rel) (`uid`, `gid` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`ir_act_report_xml_printer_printer_rel`](25-iliski-tablolari.md#ir_act_report_xml_printer_printer_rel) (`ir_act_report_xml_id`, `printer_printer_id` → [`printer_printer`](#printer_printer))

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
| `css_margins` | boolean |  | Boşluklar CSS'ten mi alınsın? |
| `default` | boolean |  | Varsayılan mı? |

**Boş olamaz:** `name`, `dpi`

## ir_exports

Kayıtlı dışa aktarma listeleri

> Odoo modeli `ir.exports`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `resource` | varchar |  | Modelin adı |

**Çoktan çoğa ilişki tabloları:** [`ir_exports_res_lang_rel`](25-iliski-tablolari.md#ir_exports_res_lang_rel) (`ir_exports_id`, `res_lang_id` → [`res_lang`](01-kisi-sirket-kullanici.md#res_lang))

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
| `record_getter` | varchar |  | Web bildiriminde kaydı bulan kod |
| `log_webhook_calls` | boolean |  | Gelen çağrılar günlüğe yazılsın mı? |
| `trg_selection_field_id` | integer |  | Tetikleyen seçim değeri |
| `trg_field_ref` | integer |  | Tetikleyen bağlı kaydın numarası |
| `trg_date_calendar_id` | integer |  | Süre hesabında kullanılan çalışma takvimi |
| `description` | text |  | Açıklama |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `model_id`, `trigger`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `trg_date_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `trg_selection_field_id` | [`ir_model_fields_selection`](#ir_model_fields_selection) | `ir_model_fields_selection.id` alanına eşit |
| `trg_date_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`base_automation_onchange_fields_rel`](25-iliski-tablolari.md#base_automation_onchange_fields_rel) (`base_automation_id`, `ir_model_fields_id` → [`ir_model_fields`](#ir_model_fields)); [`base_automation_ir_model_fields_rel`](25-iliski-tablolari.md#base_automation_ir_model_fields_rel) (`base_automation_id`, `ir_model_fields_id` → [`ir_model_fields`](#ir_model_fields))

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
| `data_endpoint` | varchar |  | Ek bilgi adresi |
| `css_class` | varchar |  | Düğmenin CSS sınıfı |
| `icon` | varchar |  | Simge |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `auth_endpoint`, `validation_endpoint`, `body`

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
| `pkcs12_password` | varchar |  | Sertifika parolası (sorgulamayın) |
| `private_key_id` | integer |  | Özel anahtar |
| `loading_error` | text |  | Dosya okunurken oluşan hata |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `company_id`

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

**Çoktan çoğa ilişki tabloları:** [`ir_act_report_xml_printer_printer_rel`](25-iliski-tablolari.md#ir_act_report_xml_printer_printer_rel) (`printer_printer_id`, `ir_act_report_xml_id` → [`ir_act_report_xml`](#ir_act_report_xml))

## ir_actions_server_history

Sunucu işlemlerindeki kodun önceki sürümleri

> Odoo modeli `ir.actions.server.history`, `base` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `code` | text |  | Kodun o andaki hâli |
| `action_id` | integer |  | Sunucu işlemi |

**Boş olamaz:** `action_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `action_id` | [`ir_act_server`](#ir_act_server) | `ir_act_server.id` alanına eşit |

## ir_actions_todo

Kurulumda bir kez çalışan adımlar

> Odoo modeli `ir.actions.todo`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `state` | varchar |  | Durum (open: Yapılacak, done: Yapıldı) |
| `action_id` | integer |  | Açılan işlem |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `state`, `action_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `action_id` | [`ir_actions`](#ir_actions) | `ir_actions.id` alanına eşit |

## ir_embedded_actions

Ekranların üstüne eklenen gömülü işlemler

> Odoo modeli `ir.embedded.actions`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Düğmenin adı [çevrilebilir] |
| `user_id` | integer |  | Ekleyen kullanıcı; boşsa herkes görür |
| `parent_action_id` | integer |  | Eklendiği ekran |
| `parent_res_id` | integer |  | Eklendiği üst kayıt |
| `parent_res_model` | varchar |  | Üst kaydın modeli |
| `action_id` | integer |  | Açılan işlem |
| `python_method` | varchar |  | Çalıştırılan yöntem |
| `default_view_mode` | varchar |  | Açılan ekran türü |
| `domain` | varchar |  | Kayıt süzgeci (Odoo domain ifadesi) |
| `context` | varchar |  | Ekran açılırken verilen bağlam değerleri |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `parent_action_id`, `parent_res_model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `parent_action_id` | [`ir_act_window`](#ir_act_window) | `ir_act_window.id` alanına eşit |
| `action_id` | [`ir_actions`](#ir_actions) | `ir_actions.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_embedded_actions_res_groups_rel`](25-iliski-tablolari.md#ir_embedded_actions_res_groups_rel) (`ir_embedded_actions_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## properties_base_definition

Model bazında tanımlanan ek alanlar

> Odoo modeli `properties.base.definition`, `base` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `properties_field_id` | integer |  | Ek alanların tutulduğu alan |
| `properties_definition` | jsonb |  | Ek alanların tanımı |

**Boş olamaz:** `properties_field_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `properties_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## report_layout

Belge tasarımı seçenekleri

> Odoo modeli `report.layout`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `view_id` | integer |  | Tasarımın görünümü |
| `image` | varchar |  | Önizleme görseli |
| `pdf` | varchar |  | Önizleme PDF'i |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `view_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `view_id` | [`ir_ui_view`](#ir_ui_view) | `ir_ui_view.id` alanına eşit |

## ir_profile

Başarım ölçümü kayıtları

> Odoo modeli `ir.profile`, `base` modülüyle gelir.

> Yalnızca ölçüm açıldığında dolar.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `session` | varchar |  | Ölçüm oturumu |
| `duration` | numeric |  | Süre (saniye) |
| `cpu_duration` | numeric |  | İşlemci süresi (saniye) |
| `init_stack_trace` | text |  | Başlangıçtaki çağrı izi |
| `sql` | text |  | Ölçülen SQL sorguları |
| `sql_count` | integer |  | Sorgu sayısı |
| `traces_async` | text |  | Aralıklı alınan çağrı izleri |
| `others` | text |  | Diğer ölçümler |
| `qweb` | text |  | Şablon ölçümleri |
| `entry_count` | integer |  | Ölçüm sayısı |

## ir_profile_query

Ölçümde bulunan tekil SQL sorguları

> Odoo modeli `ir.profile.query`, `base` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `profile_id` | integer |  | Ölçüm kaydı |
| `time` | double precision |  | Süre |
| `query` | text |  | Sorgu kalıbı |
| `full_query` | text |  | Sorgunun tamamı |
| `plan` | text |  | Sorgu planı |

**Boş olamaz:** `profile_id`, `full_query`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `profile_id` | [`ir_profile`](#ir_profile) | `ir_profile.id` alanına eşit |

## res_users_settings_embedded_action

Kullanıcının gömülü işlem tercihleri

> Odoo modeli `res.users.settings.embedded.action`, `web` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_setting_id` | integer |  | Kullanıcı ayarı |
| `action_id` | integer |  | Ekran işlemi |
| `embedded_actions_order` | varchar |  | Düğmelerin sırası |
| `embedded_actions_visibility` | varchar |  | Görünen düğmeler |
| `embedded_visibility` | boolean |  | Üst çubuk açık mı? |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `res_id` | integer |  | Bağlı kaydın numarası; tablosunu model alanı söyler |

**Boş olamaz:** `user_setting_id`, `action_id`, `res_model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_setting_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | `res_users_settings.id` alanına eşit |
| `action_id` | [`ir_act_window`](#ir_act_window) | `ir_act_window.id` alanına eşit |

## res_company_ldap

LDAP ile giriş ayarları

> Odoo modeli `res.company.ldap`, `auth_ldap` modülüyle gelir.

> Parola içerir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `company` | integer |  | Şirket |
| `ldap_server` | varchar |  | Sunucu adresi |
| `ldap_server_port` | integer |  | Bağlantı noktası |
| `ldap_binddn` | varchar |  | Bağlanan kullanıcı |
| `ldap_password` | varchar |  | Parola (sorgulamayın) |
| `ldap_filter` | varchar |  | Kullanıcı süzgeci |
| `ldap_base` | varchar |  | Arama kökü |
| `user` | integer |  | Yeni kullanıcı için örnek alınan kullanıcı |
| `create_user` | boolean |  | İlk girişte kullanıcı açılsın mı? |
| `ldap_tls` | boolean |  | TLS kullanılsın mı? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `company`, `ldap_server`, `ldap_server_port`, `ldap_filter`, `ldap_base`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `user` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## auth_passkey_key

Geçiş anahtarları (parolasız giriş)

> Odoo modeli `auth.passkey.key`, `auth_passkey` modülüyle gelir.

> Kullanıcı `create_uid` alanındadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Anahtarın adı |
| `credential_identifier` | varchar |  | Anahtar kimliği |
| `sign_count` | integer |  | Kullanım sayacı |

**Boş olamaz:** `name`, `credential_identifier`

## base_geo_provider

Adresten konum bulma hizmetleri

> Odoo modeli `base.geo_provider`, `base_geolocalize` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `tech_name` | varchar |  | Teknik ad |

## base_import_mapping

Dosyadan aktarmada hatırlanan sütun eşlemeleri

> Odoo modeli `base_import.mapping`, `base_import` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_model` | varchar |  | Aktarılan model |
| `column_name` | varchar |  | Dosyadaki sütun başlığı |
| `field_name` | varchar |  | Eşlenen Odoo alanı |

## onboarding_onboarding

Kurulum panelleri

> Odoo modeli `onboarding.onboarding`, `onboarding` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `route_name` | varchar |  | Panelin adresteki adı |
| `text_completed` | varchar |  | Bitince gösterilen mesaj |
| `panel_close_action_name` | varchar |  | Kapatma işleminin adı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `route_name`

**Çoktan çoğa ilişki tabloları:** [`onboarding_onboarding_onboarding_onboarding_step_rel`](25-iliski-tablolari.md#onboarding_onboarding_onboarding_onboarding_step_rel) (`onboarding_onboarding_id`, `onboarding_onboarding_step_id` → [`onboarding_onboarding_step`](#onboarding_onboarding_step))

## onboarding_onboarding_step

Kurulum panelinin adımları

> Odoo modeli `onboarding.onboarding.step`, `onboarding` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `title` | jsonb |  | Adım başlığı [çevrilebilir] |
| `button_text` | jsonb |  | Düğme yazısı [çevrilebilir] |
| `done_icon` | varchar |  | Bitince gösterilen simge |
| `done_text` | jsonb |  | Bitince gösterilen yazı [çevrilebilir] |
| `step_image_filename` | varchar |  | Görsel dosyasının adı |
| `step_image_alt` | jsonb |  | Görselin açıklaması [çevrilebilir] |
| `panel_step_open_action_name` | varchar |  | Düğmenin çalıştırdığı işlem |
| `is_per_company` | boolean |  | Her şirket için ayrı mı? |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `button_text`

**Çoktan çoğa ilişki tabloları:** [`onboarding_onboarding_onboarding_onboarding_step_rel`](25-iliski-tablolari.md#onboarding_onboarding_onboarding_onboarding_step_rel) (`onboarding_onboarding_step_id`, `onboarding_onboarding_id` → [`onboarding_onboarding`](#onboarding_onboarding))

## onboarding_progress

Kurulum panellerinin ilerlemesi

> Odoo modeli `onboarding.progress`, `onboarding` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `onboarding_state` | varchar |  | Durum (not_done: Bitmedi, just_done: Yeni bitti, done: Bitti) |
| `is_onboarding_closed` | boolean |  | Panel kapatıldı mı? |
| `onboarding_id` | integer |  | Kurulum paneli |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `onboarding_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `onboarding_id` | [`onboarding_onboarding`](#onboarding_onboarding) | `onboarding_onboarding.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`onboarding_progress_onboarding_progress_step_rel`](25-iliski-tablolari.md#onboarding_progress_onboarding_progress_step_rel) (`onboarding_progress_id`, `onboarding_progress_step_id` → [`onboarding_progress_step`](#onboarding_progress_step))

## onboarding_progress_step

Kurulum adımlarının ilerlemesi

> Odoo modeli `onboarding.progress.step`, `onboarding` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `step_state` | varchar |  | Adımın durumu |
| `step_id` | integer |  | Kurulum adımı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `step_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `step_id` | [`onboarding_onboarding_step`](#onboarding_onboarding_step) | `onboarding_onboarding_step.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`onboarding_progress_onboarding_progress_step_rel`](25-iliski-tablolari.md#onboarding_progress_onboarding_progress_step_rel) (`onboarding_progress_step_id`, `onboarding_progress_id` → [`onboarding_progress`](#onboarding_progress))

## web_tour_tour

Tanıtım turları

> Odoo modeli `web_tour.tour`, `web_tour` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Turun adı |
| `rainbow_man_message` | jsonb |  | Bitiş mesajı [çevrilebilir] |
| `custom` | boolean |  | Kullanıcı tanımlı mı? |
| `url` | varchar |  | Başladığı adres |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`res_users_web_tour_tour_rel`](25-iliski-tablolari.md#res_users_web_tour_tour_rel) (`web_tour_tour_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## web_tour_tour_step

Tanıtım turunun adımları

> Odoo modeli `web_tour.tour.step`, `web_tour` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `trigger` | varchar |  | Gösterilen ekran öğesi (CSS seçicisi) |
| `content` | varchar |  | Balon metni |
| `tooltip_position` | varchar |  | Balonun yeri (bottom: Alt, top: Üst, right: Sağ, left: Sol) |
| `tour_id` | integer |  | Tur |
| `run` | varchar |  | Adımda yapılan işlem |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `trigger`, `tour_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tour_id` | [`web_tour_tour`](#web_tour_tour) | `web_tour_tour.id` alanına eşit |

## portal_entry

Müşteri portalındaki kutular

> Odoo modeli `portal.entry`, `portal` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Kutunun başlığı [çevrilebilir] |
| `url` | varchar |  | Açılan adres |
| `category` | varchar |  | Bölümü |
| `placeholder_count` | varchar |  | Sayının alındığı değer |
| `show_in_portal` | boolean |  | Portalda gösterilsin mi? |
| `is_config_card` | boolean |  | Ayar kutusu mu? |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## data_recycle_model

Eski kayıtları temizleme kuralları

> Odoo modeli `data_recycle.model`, `data_recycle` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kural adı |
| `res_model_id` | integer |  | Temizlenen model |
| `res_model_name` | varchar |  | Modelin adı |
| `domain` | varchar |  | Temizlenecek kayıtların süzgeci |
| `recycle_mode` | varchar |  | Çalışma (manual: Onayla, automatic: Kendiliğinden) |
| `recycle_action` | varchar |  | İşlem (archive: Arşivle, unlink: Sil) |
| `time_field_id` | integer |  | Yaşın hesaplandığı tarih alanı |
| `time_field_delta` | integer |  | Kaç birim eskiyse temizleneceği |
| `time_field_delta_unit` | varchar |  | Sürenin birimi (days: Gün, weeks: Hafta, months: Ay, years: Yıl) |
| `include_archived` | boolean |  | Arşivdekiler de alınsın mı? |
| `notify_frequency` | integer |  | Bildirim aralığı |
| `notify_frequency_period` | varchar |  | Bildirim aralığının birimi (days: Gün, weeks: Hafta, months: Ay) |
| `last_notification` | timestamp |  | Son bildirim zamanı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `res_model_id`, `recycle_mode`, `recycle_action`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `time_field_id` | [`ir_model_fields`](#ir_model_fields) | `ir_model_fields.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`data_recycle_model_res_users_rel`](25-iliski-tablolari.md#data_recycle_model_res_users_rel) (`data_recycle_model_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## data_recycle_record

Temizlenmeyi bekleyen kayıtlar

> Odoo modeli `data_recycle.record`, `data_recycle` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `recycle_model_id` | integer |  | Kural |
| `res_model_name` | varchar |  | Kaydın modeli |
| `res_id` | integer |  | Kaydın numarası |
| `res_model_id` | integer |  | Bağlı kaydın modeli |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `recycle_model_id` | [`data_recycle_model`](#data_recycle_model) | `data_recycle_model.id` alanına eşit |
| `res_model_id` | [`ir_model`](#ir_model) | `ir_model.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## privacy_log

Kişisel veri arama ve silme kayıtları

> Odoo modeli `privacy.log`, `privacy_lookup` modülüyle gelir.

> KVKK ve GDPR isteklerinde yapılan işlemlerin izidir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `date` | timestamp |  | İşlem zamanı |
| `user_id` | integer |  | İşlemi yapan |
| `anonymized_name` | varchar |  | Aranan kişinin gizlenmiş adı |
| `anonymized_email` | varchar |  | Aranan kişinin gizlenmiş e-postası |
| `execution_details` | text |  | Yapılan işlemler |
| `records_description` | text |  | Bulunan kayıtlar |
| `additional_note` | text |  | Ek not |

**Boş olamaz:** `date`, `user_id`, `anonymized_name`, `anonymized_email`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## iap_account

Odoo'nun ücretli hizmet hesapları

> Odoo modeli `iap.account`, `iap` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `state` | varchar |  | Durum (banned: Engelli, registered: Kayıtlı, unregistered: Kayıtsız) |
| `service_id` | integer |  | Hizmet |
| `service_locked` | boolean |  | Hizmet değiştirilemez mi? |
| `account_token` | varchar | 43 | Hesap anahtarı (gizli) |
| `balance_amount` | double precision |  | Kalan kredi |
| `warning_threshold` | double precision |  | Uyarı verilecek kredi sınırı |
| `sender_name` | varchar |  | SMS gönderici adı [`sms` modülü] |

**Boş olamaz:** `service_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `service_id` | [`iap_service`](#iap_service) | `iap_service.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`iap_account_res_company_rel`](25-iliski-tablolari.md#iap_account_res_company_rel) (`iap_account_id`, `res_company_id` → [`res_company`](01-kisi-sirket-kullanici.md#res_company)); [`iap_account_res_users_rel`](25-iliski-tablolari.md#iap_account_res_users_rel) (`iap_account_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## iap_service

Odoo'nun ücretli hizmetleri

> Odoo modeli `iap.service`, `iap` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `technical_name` | varchar |  | Teknik ad |
| `unit_name` | jsonb |  | Kredinin birimi [çevrilebilir] |
| `integer_balance` | boolean |  | Kredi tam sayı mı? |
| `price_description` | jsonb |  | Fiyat açıklaması [çevrilebilir] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |

**Boş olamaz:** `name`, `technical_name`, `unit_name`, `integer_balance`, `description`

## iap_service_pack

Ücretli hizmetlerin kredi paketleri

> Odoo modeli `iap.service.pack`, `iap` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `credit` | double precision |  | Kredi miktarı |
| `service_id` | integer |  | Hizmet |
| `iap_service_pack_identifier` | integer |  | Paketin numarası |
| `price` | double precision |  | Fiyat |

**Boş olamaz:** `name`, `credit`, `service_id`, `iap_service_pack_identifier`, `price`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `service_id` | [`iap_service`](#iap_service) | `iap_service.id` alanına eşit |

## res_users_apikeys

API anahtarları

> Odoo modeli `res.users.apikeys`, `base` modülüyle gelir.

> Odoo bu tabloyu ayrı bir SQL komutuyla açar; `create_uid`, `write_uid` ve `write_date` sütunları yoktur. Anahtar özetleri içerir, dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kullanıcının verdiği ad |
| `user_id` | integer |  | Kullanıcı |
| `scope` | varchar |  | Anahtarın geçerli olduğu kapsam; boşsa hepsi |
| `expiration_date` | timestamp |  | Geçerlilik bitişi |
| `index` | varchar | 8 | Anahtarın ilk karakterleri; aramayı hızlandırır |
| `key` | varchar |  | Anahtarın özeti (sorgulamayın) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## auth_totp_device

İki aşamalı doğrulamada güvenilen cihazlar

> Odoo modeli `auth_totp.device`, `auth_totp` modülüyle gelir.

> Odoo bu tabloyu ayrı bir SQL komutuyla açar; `create_uid`, `write_uid` ve `write_date` sütunları yoktur. Anahtar özetleri içerir, dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kullanıcının verdiği ad |
| `user_id` | integer |  | Kullanıcı |
| `scope` | varchar |  | Anahtarın geçerli olduğu kapsam; boşsa hepsi |
| `expiration_date` | timestamp |  | Geçerlilik bitişi |
| `index` | varchar | 8 | Anahtarın ilk karakterleri; aramayı hızlandırır |
| `key` | varchar |  | Anahtarın özeti (sorgulamayın) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
