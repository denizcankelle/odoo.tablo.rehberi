# Web Sitesi ve Mağaza Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`website`](#website) | Web siteleri ve mağaza ayarları | 73 |
| [`website_page`](#website_page) | Site sayfaları | 20 |
| [`website_controller_page`](#website_controller_page) | Model kayıtlarını listeleyen sayfalar | 10 |
| [`website_menu`](#website_menu) | Site menüleri | 12 |
| [`website_rewrite`](#website_rewrite) | Adres yönlendirmeleri | 8 |
| [`website_route`](#website_route) | Sitedeki bütün adres kalıpları | 1 |
| [`website_snippet_filter`](#website_snippet_filter) | Sitedeki hareketli blokların kayıt süzgeçleri | 11 |
| [`website_visitor`](#website_visitor) | Site ziyaretçileri | 8 |
| [`website_track`](#website_track) | Ziyaret edilen sayfalar | 8 |
| [`website_checkout_step`](#website_checkout_step) | Ödeme sayfası adımları | 10 |
| [`website_sale_extra_field`](#website_sale_extra_field) | Ürün sayfasında gösterilen ek alanlar | 3 |
| [`withdrawal_request`](#withdrawal_request) | Cayma istekleri | 7 |
| [`product_public_category`](#product_public_category) | Mağaza kategorileri | 16 |
| [`product_attribute_category`](#product_attribute_category) | Ürün karşılaştırmadaki özellik grupları | 2 |
| [`product_image`](#product_image) | Ek ürün görselleri | 7 |
| [`product_ribbon`](#product_ribbon) | Ürün şeritleri (yeni, indirimde gibi) | 8 |
| [`product_feed`](#product_feed) | Alışveriş sitelerine verilen ürün listeleri | 8 |
| [`product_wishlist`](#product_wishlist) | Müşterilerin istek listeleri | 6 |
| [`product_stock_notification_rel`](#product_stock_notification_rel) | Stoğa gelince haber ver kayıtları | 3 |

## website

Web siteleri ve mağaza ayarları

> Odoo modeli `website`, `base` modülüyle gelir.

> 20.0'da tablo `base` ile gelir; web sitesi modülü kurulu olmasa da bulunur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Site adı |
| `user_id` | integer |  | Giriş yapmamış ziyaretçinin kullanıcı kaydı |
| `domain` | varchar |  | Alan adı |
| `company_id` | integer |  | Şirket |
| `default_lang_id` | integer |  | Varsayılan dil [`website` modülü] |
| `auto_redirect_lang` | boolean |  | Ziyaretçinin diline yönlendirilsin mi? [`website` modülü] |
| `cookies_bar` | boolean |  | Çerez uyarısı gösterilsin mi? [`website` modülü] |
| `homepage_url` | varchar |  | Ana sayfa adresi [`website` modülü] |
| `google_analytics_key` | varchar |  | Google Analytics kimliği [`website` modülü] |
| `custom_code_head` | text |  | Sayfa başına eklenen kod [`website` modülü] |
| `custom_code_footer` | text |  | Sayfa sonuna eklenen kod [`website` modülü] |
| `robots_txt` | text |  | robots.txt içeriği [`website` modülü] |
| `theme_id` | integer |  | Tema modülü [`website` modülü] |
| `auth_signup_uninvited` | varchar |  | Müşteri hesabı (b2b: Davetle, b2c: Serbest kayıt) [`website` modülü] |
| `specific_user_account` | boolean |  | Hesaplar siteye özel mi? [`website` modülü] |
| `warehouse_id` | integer |  | Satışın yapılacağı depo [`website_sale_stock` modülü] |
| `salesperson_id` | integer |  | Mağaza siparişlerinin satış temsilcisi [`website_sale` modülü] |
| `salesteam_id` | integer |  | Mağaza siparişlerinin satış ekibi [`website_sale` modülü] |
| `show_line_subtotals_tax_selection` | varchar |  | Mağaza fiyatları (tax_excluded: Vergi hariç, tax_included: Vergi dahil) [`website_sale` modülü] |
| `account_on_checkout` | varchar |  | Alışverişte hesap (optional: İsteğe bağlı, disabled: Kapalı, mandatory: Zorunlu) [`website_sale` modülü] |
| `cart_abandoned_delay` | double precision |  | Sepetin terk edilmiş sayılacağı süre (saat) [`website_sale` modülü] |
| `send_abandoned_cart_followup` | boolean |  | Terk edilen sepet e-postası gönderilsin mi? [`website_sale` modülü] |
| `ecommerce_access` | varchar |  | Mağazaya erişim (everyone: Herkes, logged_in: Giriş yapanlar) [`website_sale` modülü] |
| `prevent_sale` | boolean |  | Sepete ekle düğmesi gizlensin mi? [`website_sale` modülü] |
| `shop_ppg` | integer |  | Mağaza sayfasındaki ürün sayısı [`website_sale` modülü] |
| `shop_ppr` | integer |  | Mağazadaki sütun sayısı [`website_sale` modülü] |
| `shop_default_sort` | varchar |  | Mağazadaki varsayılan sıralama. Değerler: `website_sequence asc`, `publish_date desc`, `name asc`, `list_price asc`, `list_price desc` [`website_sale` modülü] |
| `confirmation_email_template_id` | integer |  | Sipariş onayı e-posta şablonu [`website_sale` modülü] |
| `newsletter_id` | integer |  | Bülten listesi [`website_sale_mass_mailing` modülü] |
| `crm_default_team_id` | integer |  | İletişim formunun satış ekibi [`website_crm` modülü] |
| `crm_default_user_id` | integer |  | İletişim formunun satış temsilcisi [`website_crm` modülü] |
| `domain_punycode` | varchar |  | Türkçe karakterli alan adının teknik karşılığı |
| `cookie_policy_id` | integer |  | Çerez politikası sayfası [`website` modülü] |
| `configurator_done` | boolean |  | Kurulum sihirbazı bitti mi? [`website` modülü] |
| `block_third_party_domains` | boolean |  | Dış sitelerin kodları onaya kadar engellensin mi? [`website` modülü] |
| `custom_blocked_third_party_domains` | text |  | Engellenen dış alan adlarının listesi [`website` modülü] |
| `has_social_default_image` | boolean |  | Varsayılan paylaşım görseli var mı? [`website` modülü] |
| `google_search_console` | varchar |  | Google Search Console doğrulama kodu [`website` modülü] |
| `google_maps_api_key` | varchar |  | Google Haritalar anahtarı [`website` modülü] |
| `google_places_api_key` | varchar |  | Adres tamamlama anahtarı [`website_address_autocomplete` modülü] |
| `plausible_shared_key` | varchar |  | Plausible paylaşım anahtarı [`website` modülü] |
| `plausible_site` | varchar |  | Plausible'daki site adı [`website` modülü] |
| `cdn_activated` | boolean |  | İçerik dağıtım ağı (CDN) kullanılsın mı? [`website` modülü] |
| `cdn_url` | varchar |  | CDN adresi [`website` modülü] |
| `cdn_filters` | text |  | CDN'e gönderilecek adres kalıpları [`website` modülü] |
| `llms_txt` | text |  | Yapay zekâ robotları için llms.txt içeriği [`website` modülü] |
| `header_search_type` | varchar |  | Üst menü aramasının kapsamı [`website` modülü] |
| `header_search_order_by` | varchar |  | Üst menü aramasının sıralaması [`website` modülü] |
| `header_search_limit` | integer |  | Üst menü aramasında gösterilen öneri sayısı [`website` modülü] |
| `karma_profile_min` | integer |  | Başkasının profilini görmek için gereken puan [`website_profile` modülü] |
| `events_app_name` | varchar |  | Etkinlik uygulamasının adı [`website_event_track` modülü] |
| `forum_count` | integer |  | Forum sayısı [`website_forum` modülü] |
| `website_slide_google_app_key` | varchar |  | E-öğrenmede Google belge anahtarı [`website_slides` modülü] |
| `cart_recovery_mail_template_id` | integer |  | Terk edilen sepet e-posta şablonu [`website_sale` modülü] |
| `contact_us_link_url` | jsonb |  | Satışa kapalı ürünlerde iletişim adresi [çevrilebilir, `website_sale` modülü] |
| `send_abandoned_cart_email_activation_time` | timestamp |  | Terk edilen sepet e-postasının açıldığı zaman [`website_sale` modülü] |
| `send_order_rating_emails` | boolean |  | Siparişten sonra puan istensin mi? [`website_sale` modülü] |
| `rating_email_delay` | integer |  | Puan e-postasının kaç gün sonra gideceği [`website_sale` modülü] |
| `rating_email_template_id` | integer |  | Puan isteme e-posta şablonu [`website_sale` modülü] |
| `shop_page_container` | varchar |  | Mağaza sayfası genişliği (regular: Normal, fluid: Tam) [`website_sale` modülü] |
| `shop_gap` | varchar |  | Mağazada ürünler arası boşluk [`website_sale` modülü] |
| `product_page_container` | varchar |  | Ürün sayfası genişliği (unset: Seçilmedi, regular: Normal, fluid: Tam) [`website_sale` modülü] |
| `product_page_cols_order` | varchar |  | Ürün sayfasında sütun sırası (regular: Normal, inverse: Ters) [`website_sale` modülü] |
| `product_page_image_layout` | varchar |  | Ürün görselleri (carousel: Kaydırmalı, grid: Izgara) [`website_sale` modülü] |
| `product_page_image_width` | varchar |  | Ürün görseli genişliği (none: Gizli, 33_pc: Yüzde 33, 50_pc: Yüzde 50, 66_pc: Yüzde 66, 100_pc: Yüzde 100) [`website_sale` modülü] |
| `product_page_grid_columns` | integer |  | Ürün sayfasında görsel sütunu sayısı [`website_sale` modülü] |
| `prevent_sale_for` | varchar |  | Sepete ekleme kapalı ürünler (zero_price: Fiyatı sıfır olanlar, specific_categories: Seçilen kategoriler) [`website_sale` modülü] |
| `show_product_reference_price` | boolean |  | Birim fiyat gösterilsin mi? [`website_sale` modülü] |
| `show_category_title` | boolean |  | Kategori adı gösterilsin mi? [`website_sale` modülü] |
| `show_category_description` | boolean |  | Kategori açıklaması gösterilsin mi? [`website_sale` modülü] |
| `channel_id` | integer |  | Mesajlaşma kanalı [`website_livechat` modülü] |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) [`website_sale` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `user_id`, `company_id`, `default_lang_id`, `show_line_subtotals_tax_selection`, `ecommerce_access`, `shop_default_sort`, `header_search_type`, `header_search_order_by`, `product_page_image_layout`, `product_page_image_width`

**Açıklanmayan diğer sütunlar:** `shop_opt_products_design_classes`, `product_page_image_spacing`, `product_page_image_roundness`, `product_page_image_ratio`, `product_page_image_ratio_mobile`, `wishlist_opt_products_design_classes`, `wishlist_grid_columns`, `wishlist_mobile_columns`, `wishlist_gap`, `align_category_content`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `default_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `theme_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | `ir_module_module.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `salesperson_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `salesteam_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `confirmation_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `newsletter_id` | [`mailing_list`](23-anket-bulten.md#mailing_list) | `mailing_list.id` alanına eşit |
| `crm_default_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `crm_default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `cookie_policy_id` | [`website_page`](#website_page) | `website_page.id` alanına eşit |
| `cart_recovery_mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `rating_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | `im_livechat_channel.id` alanına eşit |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`website_lang_rel`](25-iliski-tablolari.md#website_lang_rel) (`website_id`, `lang_id` → [`res_lang`](01-kisi-sirket-kullanici.md#res_lang)); [`product_public_category_website_rel`](25-iliski-tablolari.md#product_public_category_website_rel) (`website_id`, `product_public_category_id` → [`product_public_category`](#product_public_category)); [`uom_uom_website_rel`](25-iliski-tablolari.md#uom_uom_website_rel) (`website_id`, `uom_uom_id` → [`uom_uom`](08-urun.md#uom_uom)); [`website_extra_step_category_rel`](25-iliski-tablolari.md#website_extra_step_category_rel) (`website_id`, `product_public_category_id` → [`product_public_category`](#product_public_category))

## website_page

Site sayfaları

> Odoo modeli `website.page`, `website` modülüyle gelir.

> Odoo bu modelde `ir.ui.view` alanlarını da gösterir, ama onlar bu tabloda değil, `view_id` ile bağlı `ir_ui_view` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `url` | jsonb |  | Sayfa adresi [çevrilebilir] |
| `view_id` | integer |  | Sayfanın görünümü (içerik `ir_ui_view` tablosunda) |
| `website_indexed` | boolean |  | Arama motorlarına açık mı? |
| `header_overlay` | boolean |  | Başlık içeriğin üstüne binsin mi? |
| `header_color` | varchar |  | Başlığın arka plan rengi |
| `header_text_color` | varchar |  | Başlığın yazı rengi |
| `breadcrumb_overlay` | boolean |  | Gezinme yolu içeriğin üstüne binsin mi? |
| `breadcrumb_color` | varchar |  | Gezinme yolunun arka plan rengi |
| `breadcrumb_text_color` | varchar |  | Gezinme yolunun yazı rengi |
| `is_new_page_template` | boolean |  | Yeni sayfa açarken şablon olarak sunulsun mu? |
| `theme_template_id` | integer |  | Temadaki kaynağı |
| `header_visible` | boolean |  | Sayfa başlığı gösterilsin mi? |
| `footer_visible` | boolean |  | Sayfa altlığı gösterilsin mi? |
| `breadcrumb_visible` | boolean |  | Gezinme yolu gösterilsin mi? |
| `parent_id` | integer |  | Üst kayıt |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |

**Boş olamaz:** `url`, `view_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `parent_id` | [`website_page`](#website_page) | `website_page.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## website_controller_page

Model kayıtlarını listeleyen sayfalar

> Odoo modeli `website.controller.page`, `website` modülüyle gelir.

> Odoo bu modelde `ir.ui.view` alanlarını da gösterir, ama onlar bu tabloda değil, `view_id` ile bağlı `ir_ui_view` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `name_slugified` | varchar |  | Sayfa adresi |
| `record_domain` | varchar |  | Gösterilecek kayıtların süzgeci |
| `default_layout` | varchar |  | Görünüm (grid: Kart, list: Liste) |
| `record_view_id` | integer |  | Kayıt sayfasının görünümü |
| `view_id` | integer |  | Ekran görünümü |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |

**Boş olamaz:** `name`, `view_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `record_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## website_menu

Site menüleri

> Odoo modeli `website.menu`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `manual_url` | varchar |  | Elle girilen adres |
| `new_window` | boolean |  | Yeni pencerede açılsın mı? |
| `mega_menu_content` | jsonb |  | Geniş menünün içeriği [çevrilebilir] |
| `page_id` | integer |  | Site sayfası |
| `controller_page_id` | integer |  | Bağlı model sayfası |
| `mega_menu_classes` | varchar |  | Geniş menünün CSS sınıfları |
| `theme_template_id` | integer |  | Temadaki kaynağı |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `sequence` | integer |  | Sıra |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `page_id` | [`website_page`](#website_page) | `website_page.id` alanına eşit |
| `controller_page_id` | [`website_controller_page`](#website_controller_page) | `website_controller_page.id` alanına eşit |
| `parent_id` | [`website_menu`](#website_menu) | `website_menu.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_groups_website_menu_rel`](25-iliski-tablolari.md#res_groups_website_menu_rel) (`website_menu_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## website_rewrite

Adres yönlendirmeleri

> Odoo modeli `website.rewrite`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `url_from` | varchar |  | Eski adres |
| `url_to` | varchar |  | Yeni adres |
| `redirect_type` | varchar |  | İşlem (301: Kalıcı yönlendirme, 302: Geçici yönlendirme, 308: Yeniden yazma, 404: Bulunamadı) |
| `route_id` | integer |  | Stok rotası |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `url_from`, `redirect_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `route_id` | [`website_route`](#website_route) | `website_route.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## website_route

Sitedeki bütün adres kalıpları

> Odoo modeli `website.route`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `path` | varchar |  | Adres |

## website_snippet_filter

Sitedeki hareketli blokların kayıt süzgeçleri

> Odoo modeli `website.snippet.filter`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `action_server_id` | integer |  | Kayıtları getiren sunucu işlemi |
| `field_names` | varchar |  | Gösterilen alanlar |
| `filter_id` | integer |  | Kayıtlı süzgeç |
| `product_cross_selling` | boolean |  | Çapraz satış için mi? [`website_sale` modülü] |
| `limit` | integer |  | En çok kayıt sayısı |
| `help` | jsonb |  | Yardım metni [çevrilebilir] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |

**Boş olamaz:** `name`, `field_names`, `limit`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `action_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | `ir_act_server.id` alanına eşit |
| `filter_id` | [`ir_filters`](24-sistem.md#ir_filters) | `ir_filters.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## website_visitor

Site ziyaretçileri

> Odoo modeli `website.visitor`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Cari kart |
| `access_token` | varchar |  | Ziyaretçiyi tanıyan anahtar; giriş yapanlarda cari kart numarası |
| `visit_count` | integer |  | Ziyaret sayısı |
| `last_connection_datetime` | timestamp |  | Son bağlantı zamanı |
| `country_id` | integer |  | Ülke |
| `lang_id` | integer |  | Dil |
| `timezone` | varchar |  | Saat dilimi |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |

**Boş olamaz:** `access_token`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`crm_lead_website_visitor_rel`](25-iliski-tablolari.md#crm_lead_website_visitor_rel) (`website_visitor_id`, `crm_lead_id` → [`crm_lead`](06-crm.md#crm_lead))

## website_track

Ziyaret edilen sayfalar

> Odoo modeli `website.track`, `website` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Bakılan ürün [`website_sale` modülü] |
| `visit_datetime` | timestamp |  | Ziyaret zamanı |
| `url` | text |  | Adres |
| `page_id` | integer |  | Site sayfası |
| `blog_post_id` | integer |  | Okunan blog yazısı [`website_blog` modülü] |
| `slide_channel_id` | integer |  | Bakılan kurs [`website_slides` modülü] |
| `visitor_id` | integer |  | Site ziyaretçisi |
| `event_id` | integer |  | Etkinlik [`website_event` modülü] |

**Boş olamaz:** `visit_datetime`, `visitor_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `page_id` | [`website_page`](#website_page) | `website_page.id` alanına eşit |
| `blog_post_id` | [`blog_post`](27-blog-forum.md#blog_post) | `blog_post.id` alanına eşit |
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `visitor_id` | [`website_visitor`](#website_visitor) | `website_visitor.id` alanına eşit |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |

## website_checkout_step

Ödeme sayfası adımları

> Odoo modeli `website.checkout.step`, `website_sale` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `step_href` | varchar |  | Adımın adresi |
| `main_button_label` | jsonb |  | İleri düğmesinin yazısı [çevrilebilir] |
| `back_button_label` | jsonb |  | Geri düğmesinin yazısı [çevrilebilir] |
| `show_in_breadcrumb` | boolean |  | Adım çubuğunda gösterilsin mi? |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `step_href`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## website_sale_extra_field

Ürün sayfasında gösterilen ek alanlar

> Odoo modeli `website.sale.extra.field`, `website_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `field_id` | integer |  | Alan tanımı |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `field_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## withdrawal_request

Cayma istekleri

> Odoo modeli `withdrawal.request`, `website_sale` modülüyle gelir.

> 20.0'da geldi.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_id` | integer |  | Satış siparişi |
| `order_reference` | varchar |  | Sipariş numarası (müşterinin yazdığı) |
| `recipient_emails` | varchar |  | İsteğin iletildiği adresler |
| `log_message` | text |  | İşlem mesajı |
| `email` | varchar |  | E-posta adresi |
| `project_id` | integer |  | Proje [`website_sale_project` modülü] |
| `task_id` | integer |  | Görev [`website_sale_project` modülü] |

**Boş olamaz:** `order_id`, `email`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |

## product_public_category

Mağaza kategorileri

> Odoo modeli `product.public.category`, `website_sale` modülüyle gelir.

> Ürünün muhasebe kategorisinden (`product_category`) ayrıdır; bir ürün birden çok mağaza kategorisinde olabilir (`product_public_category_product_template_rel`).

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `not_in_shop` | boolean |  | Mağazada gizli mi? |
| `website_footer` | jsonb |  | Kategori sayfasının alt yazısı [çevrilebilir] |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |
| `website_description` | jsonb |  | Web sitesinde gösterilen açıklama [çevrilebilir] |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`product_public_category`](#product_public_category) | `product_public_category.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_public_category_product_template_rel`](25-iliski-tablolari.md#product_public_category_product_template_rel) (`product_public_category_id`, `product_template_id` → [`product_template`](08-urun.md#product_template))

## product_attribute_category

Ürün karşılaştırmadaki özellik grupları

> Odoo modeli `product.attribute.category`, `website_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## product_image

Ek ürün görselleri

> Odoo modeli `product.image`, `website_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `type` | varchar |  | Tür (primary: Ana, secondary: İkinci) |
| `video_url` | varchar |  | Video adresi |
| `has_attribute_value` | boolean |  | Belirli varyantlara mı ait? |
| `can_image_1024_be_zoomed` | boolean |  | Görsel yakınlaştırılabilir mi? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_image_attribute_value_rel`](25-iliski-tablolari.md#product_image_attribute_value_rel) (`product_image_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## product_ribbon

Ürün şeritleri (yeni, indirimde gibi)

> Odoo modeli `product.ribbon`, `website_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb | 20 | Şerit yazısı [çevrilebilir] |
| `bg_color` | varchar |  | Arka plan rengi |
| `text_color` | varchar |  | Yazı rengi |
| `style` | varchar |  | Biçim (ribbon: Şerit, tag: Rozet) |
| `assign` | varchar |  | Atanma (manual: Elle, sale: İndirimdeyse, new: Yeniyse, out_of_stock: Stokta yoksa) |
| `new_period` | integer |  | Yeni sayılacağı gün sayısı |
| `position` | varchar |  | Konum (left: Sol, right: Sağ) |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `bg_color`, `text_color`, `style`, `assign`, `position`

## product_feed

Alışveriş sitelerine verilen ürün listeleri

> Odoo modeli `product.feed`, `website_sale` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `target` | varchar |  | Hedef (gmc: Google Merchant Center) |
| `cache_expiry` | timestamp |  | Listenin yenileneceği zaman |
| `pricelist_id` | integer |  | Fiyat listesi |
| `lang_id` | integer |  | Dil |
| `last_notification_date` | date |  | Son bildirim zamanı |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `name`, `target`, `cache_expiry`, `lang_id`, `website_id`, `access_token`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_feed_product_public_category_rel`](25-iliski-tablolari.md#product_feed_product_public_category_rel) (`product_feed_id`, `product_public_category_id` → [`product_public_category`](#product_public_category))

## product_wishlist

Müşterilerin istek listeleri

> Odoo modeli `product.wishlist`, `website_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `price` | numeric |  | Eklendiği andaki fiyat |
| `pricelist_id` | integer |  | Fiyat listesi |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `product_id`, `website_id`, `active`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |

## product_stock_notification_rel

Stoğa gelince haber ver kayıtları

> Odoo modeli `product.stock.notification`, `website_sale` modülüyle gelir. Tablo adı model adından farklıdır.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |

**Boş olamaz:** `product_id`, `partner_id`, `website_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `website_id` | [`website`](#website) | `website.id` alanına eşit |
