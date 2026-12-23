# Kişi, Şirket ve Kullanıcı Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`res_partner`](#res_partner) | Kişi ve şirket kartları: müşteri, tedarikçi (cari kart) | 110 |
| [`res_partner_bank`](#res_partner_bank) | Banka hesapları | 23 |
| [`res_partner_category`](#res_partner_category) | Kişi etiketleri | 5 |
| [`res_partner_industry`](#res_partner_industry) | Sektörler | 3 |
| [`res_company`](#res_company) | Şirketler ve şirket ayarları | 193 |
| [`res_users`](#res_users) | Kullanıcılar | 30 |
| [`res_groups`](#res_groups) | Yetki grupları | 10 |
| [`res_groups_privilege`](#res_groups_privilege) | Yetki gruplarının ayrıcalık başlıkları | 5 |
| [`res_users_settings`](#res_users_settings) | Kullanıcı ekran tercihleri | 14 |
| [`res_users_log`](#res_users_log) | Kullanıcı girişleri | 1 |
| [`res_users_deletion`](#res_users_deletion) | Hesap silme istekleri | 3 |
| [`res_device_log`](#res_device_log) | Oturum açılan cihazlar | 9 |
| [`res_role`](#res_role) | Mesajlaşmada kullanılan roller | 2 |
| [`res_country`](#res_country) | Ülkeler | 11 |
| [`res_country_state`](#res_country_state) | İller ve eyaletler | 3 |
| [`res_country_group`](#res_country_group) | Ülke grupları | 2 |
| [`res_city`](#res_city) | Şehir ve ilçe listesi | 4 |
| [`res_currency`](#res_currency) | Para birimleri | 10 |
| [`res_currency_rate`](#res_currency_rate) | Günlük döviz kuru kayıtları | 4 |
| [`res_lang`](#res_lang) | Diller ve sayı/tarih biçimleri | 12 |
| [`decimal_precision`](#decimal_precision) | Ondalık hassasiyetleri | 2 |
| [`res_partner_grade`](#res_partner_grade) | İş ortaklığı ve üyelik düzeyleri | 9 |
| [`res_partner_activation`](#res_partner_activation) | İş ortağı etkinlik durumları | 3 |
| [`res_partner_tag`](#res_partner_tag) | Web sitesindeki referans etiketleri | 6 |
| [`clearing_label`](#clearing_label) | Banka takas numarasının ülkelere göre adı | 2 |
| [`l10n_tr_tax_office`](#l10n_tr_tax_office) | Türkiye vergi daireleri | 3 |

## res_partner

Kişi ve şirket kartları: müşteri, tedarikçi (cari kart)

> Odoo modeli `res.partner`, `base` modülüyle gelir.

> Müşteri, tedarikçi, çalışan iletişim kaydı ve şirketin kendisi aynı tablodadır. Müşteri veya tedarikçi olduğunu gösteren tek bir alan yoktur; `customer_rank` ve `supplier_rank` sıfırdan büyükse o yönde belge kesilmiştir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `type` | varchar |  | Adres türü (contact: İlgili kişi, invoice: Fatura adresi, delivery: Teslimat adresi, other: Diğer) |
| `user_id` | integer |  | Müşteri temsilcisi |
| `parent_id` | integer |  | Bağlı olduğu şirket veya üst kişi |
| `vat` | varchar |  | Vergi numarası veya T.C. kimlik numarası |
| `additional_identifiers` | jsonb |  | Diğer resmî numaralar |
| `employee` | boolean |  | Çalışan mı? |
| `partner_latitude` | numeric |  | Enlem |
| `partner_longitude` | numeric |  | Boylam |
| `is_company` | boolean |  | Şirket mi? false ise gerçek kişi |
| `partner_share` | boolean |  | Dış kişi mi? Şirket içi kullanıcısı olmayan kişilerde true |
| `commercial_company_name` | varchar |  | Ticari ana kişinin şirket adı |
| `website` | varchar |  | Web sitesi adresi |
| `ref` | varchar |  | Cari kod (serbest referans) |
| `lang` | varchar |  | Kişinin dili (ör. tr_TR) |
| `tz` | varchar |  | Saat dilimi (ör. Europe/Istanbul) |
| `street_name` | varchar |  | Sokak veya cadde adı [`base_address_extended` modülü] |
| `street_number` | varchar |  | Bina numarası [`base_address_extended` modülü] |
| `street_number2` | varchar |  | Kapı numarası [`base_address_extended` modülü] |
| `city_id` | integer |  | Şehir kaydı [`base_address_extended` modülü] |
| `date_localization` | date |  | Konumun güncellendiği tarih [`base_geolocalize` modülü] |
| `specific_property_product_pricelist` | jsonb |  | Kişiye özel fiyat listesi [şirkete göre, `product` modülü] |
| `credit_limit` | jsonb |  | Kredi limiti [şirkete göre, `account` modülü] |
| `property_account_payable_id` | jsonb |  | Borç (satıcılar) hesabı [şirkete göre, `account` modülü] |
| `property_account_receivable_id` | jsonb |  | Alacak (alıcılar) hesabı [şirkete göre, `account` modülü] |
| `property_account_position_id` | jsonb |  | Vergi ve hesap eşleme kuralı (mali konum) [şirkete göre, `account` modülü] |
| `property_payment_term_id` | jsonb |  | Müşteri ödeme koşulu [şirkete göre, `account` modülü] |
| `property_supplier_payment_term_id` | jsonb |  | Tedarikçi ödeme koşulu [şirkete göre, `account` modülü] |
| `trust` | jsonb |  | Ödeme güvenilirliği (good: İyi, normal: Normal, bad: Kötü) [şirkete göre, `account` modülü] |
| `ignore_abnormal_invoice_date` | jsonb |  | Olağan dışı fatura tarihi uyarısı kapalı mı? [şirkete göre, `account` modülü] |
| `ignore_abnormal_invoice_amount` | jsonb |  | Olağan dışı fatura tutarı uyarısı kapalı mı? [şirkete göre, `account` modülü] |
| `invoice_sending_method` | jsonb |  | Fatura gönderme yöntemi (manual: Elle, email: E-posta, snailmail: Posta, peppol: Peppol) [şirkete göre, `account` modülü] |
| `invoice_edi_format_store` | jsonb |  | Elektronik fatura biçimi [şirkete göre, `account` modülü] |
| `supplier_rank` | integer |  | Tedarikçi olarak kullanılma sayısı; sıfırsa tedarikçi değildir [`account` modülü] |
| `customer_rank` | integer |  | Müşteri olarak kullanılma sayısı; sıfırsa müşteri değildir [`account` modülü] |
| `autopost_bills` | varchar |  | Gelen faturalar kendiliğinden kaydedilsin mi? (always: Her zaman, ask: Sor, never: Asla) [`account` modülü] |
| `property_outbound_payment_method_line_id` | jsonb |  | Bu kişiye ödeme yaparken kullanılan yöntem [şirkete göre, `account` modülü] |
| `property_inbound_payment_method_line_id` | jsonb |  | Bu kişiden tahsilatta kullanılan yöntem [şirkete göre, `account` modülü] |
| `property_stock_customer` | jsonb |  | Müşteri stok konumu [şirkete göre, `stock` modülü] |
| `property_stock_supplier` | jsonb |  | Tedarikçi stok konumu [şirkete göre, `stock` modülü] |
| `picking_warn_msg` | text |  | Transferlerde gösterilecek uyarı [`stock` modülü] |
| `routing_scheme` | varchar |  | Elektronik belge adresinin türü [`account_edi_ubl_cii` modülü] |
| `routing_endpoint` | varchar |  | Elektronik belge adresi [`account_edi_ubl_cii` modülü] |
| `l10n_tr_tax_office_id` | integer |  | Vergi dairesi [`l10n_tr` modülü] |
| `property_purchase_currency_id` | jsonb |  | Tedarikçinin para birimi [şirkete göre, `purchase` modülü] |
| `purchase_warn_msg` | text |  | Satınalma siparişinde gösterilecek uyarı [`purchase` modülü] |
| `buyer_id` | integer |  | Satınalma sorumlusu [`purchase` modülü] |
| `purchase_incoterm_location` | varchar |  | Tedarikçinin teslim yeri [`purchase` modülü] |
| `purchase_incoterm_id` | integer |  | Tedarikçinin teslim şekli [`purchase` modülü] |
| `website_short_description` | jsonb |  | Web sitesindeki kısa açıklama [çevrilebilir, `website_partner` modülü] |
| `property_stock_subcontractor` | jsonb |  | Fason üreticinin stok konumu [şirkete göre, `mrp_subcontracting` modülü] |
| `sale_warn_msg` | text |  | Satış siparişinde gösterilecek uyarı [`sale` modülü] |
| `property_delivery_carrier_id` | jsonb |  | Varsayılan teslimat yöntemi [şirkete göre, `delivery` modülü] |
| `calendar_last_notif_ack` | timestamp |  | Takvim bildirimlerinin son görüldüğü zaman [`calendar` modülü] |
| `signup_type` | varchar |  | Kayıt bağlantısının türü [`auth_signup` modülü] |
| `suggest_days` | integer |  | Satınalma önerisinde bakılan gün sayısı [`purchase_stock` modülü] |
| `group_rfq` | varchar |  | Tekliflerin birleştirilme aralığı (default: Siparişe göre, day: Günlük, week: Haftalık, all: Her zaman) [`purchase_stock` modülü] |
| `should_be_geolocalized` | boolean |  | Haritadaki konumu yeniden bulunmalı mı? [`base_geolocalize` modülü] |
| `suggest_based_on` | varchar |  | Satınalma önerisinin dayandığı satış dönemi (ör. 30_days) [`purchase_stock` modülü] |
| `suggest_percent` | integer |  | Satınalma önerisine uygulanan yüzde [`purchase_stock` modülü] |
| `group_on` | varchar |  | Teklifin gönderileceği hafta günü (default: Beklenen tarih, 1: Pazartesi, 2: Salı, 3: Çarşamba, 4: Perşembe, 5: Cuma, 6: Cumartesi, 7: Pazar) [`purchase_stock` modülü] |
| `grade_id` | integer |  | İş ortaklığı düzeyi [`partnership` modülü] |
| `grade_sequence` | integer |  | İş ortaklığı düzeyinin sırası [`website_crm_partner_assign` modülü] |
| `partner_weight` | integer |  | Müşteri adayı dağıtımındaki ağırlığı; sıfırsa aday verilmez [`website_crm_partner_assign` modülü] |
| `activation` | integer |  | İş ortağının etkinlik durumu [`website_crm_partner_assign` modülü] |
| `date_partnership` | date |  | İş ortaklığının başladığı tarih [`website_crm_partner_assign` modülü] |
| `date_review` | date |  | Son değerlendirme tarihi [`website_crm_partner_assign` modülü] |
| `date_review_next` | date |  | Sonraki değerlendirme tarihi [`website_crm_partner_assign` modülü] |
| `assigned_partner_id` | integer |  | Müşteriye kurulumu yapan iş ortağı [`website_crm_partner_assign` modülü] |
| `implemented_partner_count` | integer |  | İş ortağının yayımlanan referans sayısı [`website_crm_partner_assign` modülü] |
| `pickup_location_data` | jsonb |  | Seçilen teslim noktasının bilgileri [`stock_delivery` modülü] |
| `pickup_delivery_method_id` | integer |  | Teslim noktasının bağlı olduğu teslimat yöntemi [`website_sale_stock` modülü] |
| `complete_name` | varchar |  | Üst kayıtlarla birlikte tam ad |
| `comment` | text |  | Not |
| `function` | varchar |  | Görevi |
| `street` | varchar |  | Adres |
| `street2` | varchar |  | Adres 2 |
| `zip` | varchar |  | Posta kodu |
| `city` | varchar |  | Şehir veya ilçe |
| `state_id` | integer |  | İl |
| `country_id` | integer |  | Ülke |
| `email` | varchar |  | E-posta adresi |
| `phone` | varchar |  | Telefon |
| `industry_id` | integer |  | Sektör |
| `commercial_partner_id` | integer |  | Ticari ana kişi; alt adreslerde bağlı şirketi gösterir |
| `barcode` | jsonb |  | Barkod [şirkete göre] |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi [`mail` modülü] |
| `phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon [`phone_validation` modülü] |
| `qr_code_method` | jsonb |  | QR kod yöntemi [şirkete göre, `account` modülü] |
| `invoice_template_pdf_report_id` | integer |  | Kullanılacak fatura çıktısı [`account` modülü] |
| `receipt_reminder_email` | jsonb |  | Teslimden önce hatırlatma e-postası gönderilsin mi? [şirkete göre, `purchase` modülü] |
| `reminder_date_before_receipt` | jsonb |  | Hatırlatmanın teslimden kaç gün önce gönderileceği [şirkete göre, `purchase` modülü] |
| `incoterm_id` | integer |  | Teslim şekli (Incoterm) [`sale` modülü] |
| `incoterm_location` | varchar |  | Teslim şeklinde geçen yer [`sale` modülü] |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? [`website_partner` modülü] |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir, `website_partner` modülü] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir, `website_partner` modülü] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir, `website_partner` modülü] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli [`website_partner` modülü] |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir, `website_partner` modülü] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website` modülü] |
| `properties` | jsonb |  | Kullanıcının tanımladığı ek alanların değerleri |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `message_bounce` | integer |  | Geri dönen e-posta sayısı [`mail` modülü] |
| `website_description` | jsonb |  | Web sitesinde gösterilen açıklama [çevrilebilir, `website_partner` modülü] |

**Boş olamaz:** `autopost_bills`, `group_rfq`, `group_on`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | `res_users.id` alanına eşit |
| `parent_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `city_id` | [`res_city`](#res_city) | `res_city.id` alanına eşit |
| `specific_property_product_pricelist` | [`product_pricelist`](08-urun.md#product_pricelist) | Şirkete göre jsonb içindeki değer `product_pricelist.id` alanına eşit |
| `property_account_payable_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_receivable_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Şirkete göre jsonb içindeki değer `account_fiscal_position.id` alanına eşit |
| `property_payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | Şirkete göre jsonb içindeki değer `account_payment_term.id` alanına eşit |
| `property_supplier_payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | Şirkete göre jsonb içindeki değer `account_payment_term.id` alanına eşit |
| `property_outbound_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Şirkete göre jsonb içindeki değer `account_payment_method_line.id` alanına eşit |
| `property_inbound_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Şirkete göre jsonb içindeki değer `account_payment_method_line.id` alanına eşit |
| `property_stock_customer` | [`stock_location`](09-stok.md#stock_location) | Şirkete göre jsonb içindeki değer `stock_location.id` alanına eşit |
| `property_stock_supplier` | [`stock_location`](09-stok.md#stock_location) | Şirkete göre jsonb içindeki değer `stock_location.id` alanına eşit |
| `l10n_tr_tax_office_id` | [`l10n_tr_tax_office`](#l10n_tr_tax_office) | `l10n_tr_tax_office.id` alanına eşit |
| `property_purchase_currency_id` | [`res_currency`](#res_currency) | Şirkete göre jsonb içindeki değer `res_currency.id` alanına eşit |
| `buyer_id` | [`res_users`](#res_users) | `res_users.id` alanına eşit |
| `purchase_incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | `account_incoterms.id` alanına eşit |
| `property_stock_subcontractor` | [`stock_location`](09-stok.md#stock_location) | Şirkete göre jsonb içindeki değer `stock_location.id` alanına eşit |
| `property_delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Şirkete göre jsonb içindeki değer `delivery_carrier.id` alanına eşit |
| `grade_id` | [`res_partner_grade`](#res_partner_grade) | `res_partner_grade.id` alanına eşit |
| `activation` | [`res_partner_activation`](#res_partner_activation) | `res_partner_activation.id` alanına eşit |
| `assigned_partner_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `pickup_delivery_method_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `state_id` | [`res_country_state`](#res_country_state) | `res_country_state.id` alanına eşit |
| `country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |
| `industry_id` | [`res_partner_industry`](#res_partner_industry) | `res_partner_industry.id` alanına eşit |
| `commercial_partner_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `invoice_template_pdf_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | `account_incoterms.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `company_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_partner_res_partner_category_rel`](25-iliski-tablolari.md#res_partner_res_partner_category_rel) (`partner_id`, `category_id` → [`res_partner_category`](#res_partner_category)); [`calendar_event_res_partner_rel`](25-iliski-tablolari.md#calendar_event_res_partner_rel) (`res_partner_id`, `calendar_event_id` → [`calendar_event`](20-takvim.md#calendar_event)); [`res_partner_res_partner_tag_rel`](25-iliski-tablolari.md#res_partner_res_partner_tag_rel) (`partner_id`, `tag_id` → [`res_partner_tag`](#res_partner_tag))

## res_partner_bank

Banka hesapları

> Odoo modeli `res.partner.bank`, `base` modülüyle gelir.

> Hem carilerin hem kendi şirketinizin hesapları buradadır. Kendi hesaplarınız `account_journal.bank_account_id` ile yevmiyeye bağlanır. Ayrı bir banka tablosu yoktur; banka adı ve SWIFT kodu bu tablodadır (19.0'da `res_bank` vardı).

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `account_number` | varchar |  | Hesap numarası veya IBAN |
| `sanitized_account_number` | varchar |  | Boşlukları ve işaretleri atılmış hesap numarası; aramada bunu kullanın |
| `holder_name` | varchar |  | Hesap sahibinin adı |
| `allow_out_payment` | boolean |  | Bu hesaba ödeme göndermeye izin var mı? |
| `bank_name` | varchar |  | Banka adı |
| `bank_bic` | varchar |  | SWIFT/BIC kodu |
| `clearing_number` | varchar |  | Takas numarası |
| `has_phishing_warnings` | boolean |  | Dolandırıcılık şüphesi var mı? [`account` modülü] |
| `include_reference` | boolean |  | QR koda ödeme açıklaması eklensin mi? [`account_qr_code_emv` modülü] |
| `proxy_type` | varchar |  | Hesap yerine kullanılan kimlik türü [`account_qr_code_emv` modülü] |
| `proxy_value` | varchar |  | Hesap yerine kullanılan kimlik değeri [`account_qr_code_emv` modülü] |
| `clearing_label_id` | integer |  | Takas numarasının o ülkedeki adı |
| `street` | varchar |  | Adres |
| `street2` | varchar |  | Adres 2 |
| `zip` | varchar |  | Posta kodu |
| `city` | varchar |  | Şehir veya ilçe |
| `state_id` | integer |  | İl |
| `country_id` | integer |  | Ülke |
| `note` | text |  | Not |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `partner_id`, `account_number`, `clearing_label_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `clearing_label_id` | [`clearing_label`](#clearing_label) | `clearing_label.id` alanına eşit |
| `state_id` | [`res_country_state`](#res_country_state) | `res_country_state.id` alanına eşit |
| `country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |

## res_partner_category

Kişi etiketleri

> Odoo modeli `res.partner.category`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`res_partner_category`](#res_partner_category) | `res_partner_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_partner_res_partner_category_rel`](25-iliski-tablolari.md#res_partner_res_partner_category_rel) (`category_id`, `partner_id` → [`res_partner`](#res_partner))

## res_partner_industry

Sektörler

> Odoo modeli `res.partner.industry`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `full_name` | jsonb |  | Tam ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

## res_company

Şirketler ve şirket ayarları

> Odoo modeli `res.company`, `base` modülüyle gelir.

> Şirketin adı, adresi ve vergi numarası `partner_id` ile bağlı cari kartta durur. Şubeler `parent_id` dolu olan şirketlerdir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Şirket adı |
| `partner_id` | integer |  | Şirketin kendi cari kartı (adres, vergi numarası) |
| `parent_id` | integer |  | Ana şirket; doluysa bu kayıt şubedir |
| `report_header` | jsonb |  | Belgelerin üstündeki slogan [çevrilebilir] |
| `report_footer` | jsonb |  | Belgelerin altındaki metin [çevrilebilir] |
| `company_details` | jsonb |  | Belgelerde yazan şirket bilgileri [çevrilebilir] |
| `uses_default_logo` | boolean |  | Varsayılan logo mu kullanılıyor? |
| `external_report_layout_id` | integer |  | Belge tasarımı |
| `report_tables_id` | varchar |  | Belgedeki tablo biçimi |
| `font` | varchar |  | Belge yazı tipi |
| `primary_color` | varchar |  | Belgede birinci renk |
| `secondary_color` | varchar |  | Belgede ikinci renk |
| `paperformat_id` | integer |  | Kâğıt biçimi |
| `nomenclature_id` | integer |  | Barkod kuralları [`barcodes` modülü] |
| `fiscalyear_last_day` | integer |  | Mali yılın son günü [`account` modülü] |
| `fiscalyear_last_month` | varchar |  | Mali yılın son ayı (1: Ocak, 12: Aralık) [`account` modülü] |
| `fiscalyear_lock_date` | date |  | Genel kilit tarihi; bu tarihe kadar kayıt değişmez [`account` modülü] |
| `tax_lock_date` | date |  | Vergi beyannamesi kilit tarihi [`account` modülü] |
| `sale_lock_date` | date |  | Satış yevmiyelerinin kilit tarihi [`account` modülü] |
| `purchase_lock_date` | date |  | Alış yevmiyelerinin kilit tarihi [`account` modülü] |
| `hard_lock_date` | date |  | Geri alınamayan kilit tarihi [`account` modülü] |
| `transfer_account_id` | integer |  | Bankalar arası transfer hesabı [`account` modülü] |
| `expects_chart_of_accounts` | boolean |  | Hesap planı kurulacak mı? [`account` modülü] |
| `bank_account_code_prefix` | varchar |  | Banka hesaplarının kod ön eki [`account` modülü] |
| `cash_account_code_prefix` | varchar |  | Kasa hesaplarının kod ön eki [`account` modülü] |
| `transfer_account_code_prefix` | varchar |  | Transfer hesaplarının kod ön eki [`account` modülü] |
| `default_cash_difference_income_account_id` | integer |  | Kasa fazlası hesabı [`account` modülü] |
| `default_cash_difference_expense_account_id` | integer |  | Kasa noksanı hesabı [`account` modülü] |
| `account_journal_suspense_account_id` | integer |  | Banka hareketleri için geçici hesap [`account` modülü] |
| `account_journal_early_pay_discount_gain_account_id` | integer |  | Erken ödeme iskontosu gelir hesabı [`account` modülü] |
| `account_journal_early_pay_discount_loss_account_id` | integer |  | Erken ödeme iskontosu gider hesabı [`account` modülü] |
| `account_sale_tax_id` | integer |  | Varsayılan satış vergisi [`account` modülü] |
| `account_purchase_tax_id` | integer |  | Varsayılan alış vergisi [`account` modülü] |
| `tax_calculation_rounding_method` | varchar |  | Vergi yuvarlaması (round_globally: Vergi toplamında, round_per_line: Satırda) [`account` modülü] |
| `tax_exigibility` | boolean |  | Tahsilat esaslı vergi kullanılıyor mu? [`account` modülü] |
| `currency_exchange_journal_id` | integer |  | Kur farkı yevmiyesi [`account` modülü] |
| `income_currency_exchange_account_id` | integer |  | Kur farkı gelir hesabı [`account` modülü] |
| `expense_currency_exchange_account_id` | integer |  | Kur farkı gider hesabı [`account` modülü] |
| `anglo_saxon_accounting` | boolean |  | Satılan malın maliyeti faturayla mı kaydedilsin? [`account` modülü] |
| `qr_code` | boolean |  | Belgede QR kod gösterilsin mi? [`account` modülü] |
| `link_qr_code` | boolean |  | Ödeme bağlantısının QR kodu gösterilsin mi? [`account` modülü] |
| `display_invoice_amount_total_words` | boolean |  | Faturada tutar yazıyla gösterilsin mi? [`account` modülü] |
| `display_invoice_tax_company_currency` | boolean |  | Vergiler şirket para biriminde gösterilsin mi? [`account` modülü] |
| `account_use_credit_limit` | boolean |  | Kredi limiti denetlensin mi? [`account` modülü] |
| `batch_payment_sequence_id` | integer |  | Toplu ödeme numara serisi [`account` modülü] |
| `vat_check_vies` | boolean |  | Vergi numarası AB VIES sisteminde sorgulansın mı? [`account` modülü] |
| `account_opening_move_id` | integer |  | Açılış fişi [`account` modülü] |
| `account_opening_date` | date |  | Açılış tarihi [`account` modülü] |
| `invoice_terms` | jsonb |  | Faturadaki varsayılan koşullar [çevrilebilir, `account` modülü] |
| `terms_type` | varchar |  | Koşulların biçimi (plain: Metin, html: Web sayfası) [`account` modülü] |
| `invoice_terms_html` | jsonb |  | Koşulların web sayfası içeriği [çevrilebilir, `account` modülü] |
| `account_default_pos_receivable_account_id` | integer |  | Satış noktası alacak hesabı [`account` modülü] |
| `expense_accrual_account_id` | integer |  | Gider tahakkuk hesabı [`account` modülü] |
| `revenue_accrual_account_id` | integer |  | Gelir tahakkuk hesabı [`account` modülü] |
| `automatic_entry_default_journal_id` | integer |  | Otomatik kayıtların yevmiyesi [`account` modülü] |
| `domestic_fiscal_position_id` | integer |  | Yurt içi mali konum [`account` modülü] |
| `account_fiscal_country_id` | integer |  | Vergi mükellefi olunan ülke [`account` modülü] |
| `vat_disabled` | boolean |  | KDV mükellefi değil mi? [`account` modülü] |
| `tax_cash_basis_journal_id` | integer |  | Tahsilat esaslı vergi yevmiyesi [`account` modülü] |
| `account_cash_basis_base_account_id` | integer |  | Tahsilat esaslı vergi matrah hesabı [`account` modülü] |
| `account_storno` | boolean |  | Ters kayıtlar eksi tutarla mı atılsın (storno)? [`account` modülü] |
| `quick_edit_mode_enabled` | boolean |  | Hızlı fatura girişi açık mı? [`account` modülü] |
| `quick_edit_mode` | varchar |  | Hızlı girişin geçerli olduğu belgeler. Değerler: `out_invoices`, `in_invoices`, `out_and_in_invoices` [`account` modülü] |
| `document_sequence_editable` | boolean |  | Belge numarası değiştirilebilir mi? [`account` modülü] |
| `set_to_review_documents` | boolean |  | Yeni belgeler incelemeye düşsün mü? [`account` modülü] |
| `account_discount_income_allocation_id` | integer |  | Satış iskontosunun ayrıldığı hesap [`account` modülü] |
| `account_discount_expense_allocation_id` | integer |  | Alış iskontosunun ayrıldığı hesap [`account` modülü] |
| `restrictive_audit_trail` | boolean |  | Kesinleşen kayıtların silinmesi engellensin mi? [`account` modülü] |
| `account_price_include` | varchar |  | Satış fiyatlarında varsayılan (tax_included: Vergi dahil, tax_excluded: Vergi hariç) [`account` modülü] |
| `price_difference_account_id` | integer |  | Fiyat farkı hesabı [`account` modülü] |
| `inventory_period` | varchar |  | Stok değerleme kaydının sıklığı (manual: Elle, daily: Günlük, monthly: Aylık) [`account` modülü] |
| `employee_properties_definition` | jsonb |  | Çalışan kartındaki ek alanların tanımı [`hr` modülü] |
| `contract_expiration_notice_period` | integer |  | Sözleşme bitişi kaç gün önce hatırlatılsın? [`hr` modülü] |
| `work_permit_expiration_notice_period` | integer |  | Çalışma izni bitişi kaç gün önce hatırlatılsın? [`hr` modülü] |
| `internal_transit_location_id` | integer |  | Şirketler ve depolar arası yoldaki mal konumu [`stock` modülü] |
| `stock_move_email_validation` | boolean |  | Teslimat onayında e-posta gönderilsin mi? [`stock` modülü] |
| `stock_mail_confirmation_template_id` | integer |  | Teslimat onayı e-posta şablonu [`stock` modülü] |
| `annual_inventory_month` | varchar |  | Yıllık sayımın ayı. Değerler: `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `10`, `11`, `12` [`stock` modülü] |
| `annual_inventory_day` | integer |  | Yıllık sayım günü [`stock` modülü] |
| `horizon_days` | integer |  | İkmal hesabında bakılan gün sayısı [`stock` modülü] |
| `account_check_printing_layout` | varchar |  | Çek baskı tasarımı [`account_check_printing` modülü] |
| `expense_journal_id` | integer |  | Masraf yevmiyesi [`hr_expense` modülü] |
| `project_time_mode_id` | integer |  | Proje süre birimi [`hr_timesheet` modülü] |
| `timesheet_encode_uom_id` | integer |  | Zaman çizelgesi giriş birimi [`hr_timesheet` modülü] |
| `internal_project_id` | integer |  | Şirket içi proje [`hr_timesheet` modülü] |
| `po_lock` | varchar |  | Onaylı satınalma siparişi (edit: Değiştirilebilir, lock: Kilitlenir) [`purchase` modülü] |
| `po_double_validation` | varchar |  | Satınalma onayı (one_step: Tek adım, two_step: İki adım) [`purchase` modülü] |
| `po_double_validation_amount` | numeric |  | İkinci onayın gerektiği tutar [`purchase` modülü] |
| `account_production_wip_account_id` | integer |  | Yarı mamul (üretimdeki iş) hesabı [`stock_account` modülü] |
| `account_production_wip_overhead_account_id` | integer |  | Yarı mamul genel gider hesabı [`stock_account` modülü] |
| `account_interco_clearing_journal_id` | integer |  | Şirketler arası mahsup yevmiyesi [`account_payment_interco` modülü] |
| `account_interco_payable_id` | integer |  | Şirketler arası borç hesabı [`account_payment_interco` modülü] |
| `account_interco_receivable_id` | integer |  | Şirketler arası alacak hesabı [`account_payment_interco` modülü] |
| `attendance_kiosk_mode` | varchar |  | Yoklama ekranının çalışma biçimi. Değerler: `barcode`, `barcode_manual`, `manual` [`hr_attendance` modülü] |
| `attendance_kiosk_use_pin` | boolean |  | Yoklamada PIN istensin mi? [`hr_attendance` modülü] |
| `auto_check_out` | boolean |  | Çıkış kendiliğinden yapılsın mı? [`hr_attendance` modülü] |
| `auto_check_out_mode` | varchar |  | Otomatik çıkış biçimi (tolerance: Toleransla, specific_time: Belirli saatte) [`hr_attendance` modülü] |
| `absence_management` | boolean |  | Devamsızlık izlensin mi? [`hr_attendance` modülü] |
| `attendance_validation` | varchar |  | Yoklama onayı. Değerler: `no_validation`, `manual_validation`, `tolerance_validation` [`hr_attendance` modülü] |
| `attendance_validation_tolerance` | double precision |  | Onaysız kabul edilen fark (saat) [`hr_attendance` modülü] |
| `subcontracting_location_id` | integer |  | Fason stok konumu [`mrp_subcontracting` modülü] |
| `days_to_purchase` | integer |  | Satınalmanın kaç gün önce onaylanacağı [`purchase_stock` modülü] |
| `portal_confirmation_sign` | boolean |  | Teklif çevrim içi imzayla onaylansın mı? [`sale` modülü] |
| `portal_confirmation_pay` | boolean |  | Teklif çevrim içi ödemeyle onaylansın mı? [`sale` modülü] |
| `quotation_validity_days` | integer |  | Teklifin geçerlilik süresi (gün) [`sale` modülü] |
| `sale_discount_product_id` | integer |  | İskonto için kullanılan ürün [`sale` modülü] |
| `downpayment_account_id` | integer |  | Avans hesabı [`sale` modülü] |
| `sale_invoice_policy` | varchar |  | Varsayılan faturalama esası (order: Sipariş miktarı, delivery: Teslim miktarı) [`sale` modülü] |
| `sale_automatic_invoice` | boolean |  | Fatura kendiliğinden kesilsin mi? [`sale` modülü] |
| `leave_timesheet_task_id` | integer |  | İzinlerin yazıldığı görev [`project_timesheet_holidays` modülü] |
| `return_validity_days` | integer |  | İade kabul süresi (gün) [`sale_stock` modülü] |
| `security_lead` | integer |  | Satışta emniyet süresi (gün) [`sale_stock` modülü] |
| `lc_journal_id` | integer |  | Ek maliyet yevmiyesi [`stock_landed_costs` modülü] |
| `alias_domain_id` | integer |  | Şirketin e-posta alan adı [`mail` modülü] |
| `external_code` | varchar |  | Bordro için dış sistem kodu [`hr_work_entry` modülü] |
| `social_facebook` | varchar |  | Facebook adresi [`social_media` modülü] |
| `social_instagram` | varchar |  | Instagram adresi [`social_media` modülü] |
| `social_linkedin` | varchar |  | LinkedIn adresi [`social_media` modülü] |
| `social_youtube` | varchar |  | YouTube adresi [`social_media` modülü] |
| `social_twitter` | varchar |  | X adresi [`social_media` modülü] |
| `social_github` | varchar |  | GitHub adresi [`social_media` modülü] |
| `social_tiktok` | varchar |  | TikTok adresi [`social_media` modülü] |
| `social_discord` | varchar |  | Discord adresi [`social_media` modülü] |
| `email_primary_color` | varchar |  | E-postalarda düğme yazısı rengi [`mail` modülü] |
| `email_secondary_color` | varchar |  | E-postalarda düğme rengi [`mail` modülü] |
| `lunch_minimum_threshold` | double precision |  | Yemek siparişinde izin verilen eksi bakiye [`lunch` modülü] |
| `lunch_notify_message` | jsonb |  | Yemek geldiğinde gönderilen mesaj [çevrilebilir, `lunch` modülü] |
| `iap_enrich_auto_done` | boolean |  | Şirket bilgileri otomatik tamamlandı mı? [`partner_autocomplete` modülü] |
| `snailmail_color` | boolean |  | Posta çıktıları renkli mi? [`snailmail` modülü] |
| `snailmail_cover` | boolean |  | Postaya kapak sayfası eklensin mi? [`snailmail` modülü] |
| `snailmail_duplex` | boolean |  | Posta çıktıları iki yüzlü mü? [`snailmail` modülü] |
| `pay_now_label` | jsonb |  | Hemen öde düğmesinin yazısı [çevrilebilir, `payment` modülü] |
| `pay_later_label` | jsonb |  | Sonra öde düğmesinin yazısı [çevrilebilir, `payment` modülü] |
| `sms_provider` | varchar |  | SMS sağlayıcısı (iap: Odoo, twilio: Twilio) [`sms_twilio` modülü] |
| `sms_twilio_account_sid` | varchar |  | Twilio hesap numarası [`sms_twilio` modülü] |
| `sms_twilio_auth_token` | varchar |  | Twilio anahtarı (gizli) [`sms_twilio` modülü] |
| `account_purchase_receipt_fiscal_position_id` | integer |  | Alış makbuzlarında kullanılan mali konum [`account` modülü] |
| `autopost_bills` | boolean |  | Düzenli gelen alış faturaları kendiliğinden kaydedilsin mi? [`account` modülü] |
| `hr_presence_control_login` | boolean |  | Çalışanın varlığı Odoo oturumundan anlaşılsın mı? [`hr` modülü] |
| `hr_presence_control_email` | boolean |  | Çalışanın varlığı gönderdiği e-postalardan anlaşılsın mı? [`hr` modülü] |
| `hr_presence_control_email_amount` | integer |  | Çalışanın burada sayılması için gereken e-posta sayısı [`hr` modülü] |
| `hr_presence_control_ip` | boolean |  | Çalışanın varlığı IP adresinden anlaşılsın mı? [`hr` modülü] |
| `hr_presence_control_ip_list` | varchar |  | İş yerine ait IP adresleri [`hr` modülü] |
| `hr_presence_control_attendance` | boolean |  | Çalışanın varlığı yoklamadan anlaşılsın mı? [`hr` modülü] |
| `hr_presence_last_compute_date` | timestamp |  | Varlık durumunun son hesaplandığı zaman [`hr_presence` modülü] |
| `stock_text_confirmation` | boolean |  | Teslimatta kısa mesaj gönderilsin mi? [`stock` modülü] |
| `stock_confirmation_type` | varchar |  | Teslimat mesajının türü (sms: SMS) [`stock` modülü] |
| `stock_sms_confirmation_template_id` | integer |  | Teslimat SMS şablonu [`stock_sms` modülü] |
| `has_received_warning_stock_sms` | boolean |  | SMS ücreti uyarısı gösterildi mi? [`stock_sms` modülü] |
| `account_check_printing_date_label` | boolean |  | Çekte tarih etiketi basılsın mı? [`account_check_printing` modülü] |
| `account_check_printing_multi_stub` | boolean |  | Çek koçanı birden çok sayfa olabilir mi? [`account_check_printing` modülü] |
| `account_check_printing_margin_top` | double precision |  | Çekin üst boşluğu [`account_check_printing` modülü] |
| `account_check_printing_margin_left` | double precision |  | Çekin sol boşluğu [`account_check_printing` modülü] |
| `account_check_printing_margin_right` | double precision |  | Çekin sağ boşluğu [`account_check_printing` modülü] |
| `job_properties_definition` | jsonb |  | İş pozisyonlarındaki ek alanların tanımı [`hr_recruitment` modülü] |
| `applicant_properties_definition` | jsonb |  | Başvurulardaki ek alanların tanımı [`hr_recruitment` modülü] |
| `withholding_tax_base_account_id` | integer |  | Stopaj matrahının izlendiği hesap [`l10n_account_withholding_tax` modülü] |
| `point_of_sale_use_ticket_qr_code` | boolean |  | Fişe fatura isteme QR kodu basılsın mı? [`point_of_sale` modülü] |
| `point_of_sale_ticket_unique_code` | boolean |  | Fişe tek kullanımlık kod yazılsın mı? [`point_of_sale` modülü] |
| `point_of_sale_ticket_portal_url_display_mode` | varchar |  | Fişte gösterim (qr_code: QR kod, url: Adres, qr_code_and_url: QR kod ve adres) [`point_of_sale` modülü] |
| `point_of_sale_update_stock_quantities` | varchar |  | Kasa satışında stok ne zaman düşer? (closing: Oturum kapanınca, real: Hemen) [`pos_stock` modülü] |
| `attendance_barcode_source` | varchar |  | Yaka kartını okuyan (scanner: Okuyucu, front: Ön kamera, back: Arka kamera) [`hr_attendance` modülü] |
| `attendance_kiosk_delay` | integer |  | Yoklama ekranında mesajın kaldığı süre (saniye) [`hr_attendance` modülü] |
| `attendance_kiosk_key` | varchar |  | Yoklama ekranının gizli adres anahtarı [`hr_attendance` modülü] |
| `attendance_from_systray` | boolean |  | Odoo menüsünden giriş çıkış yapılabilsin mi? [`hr_attendance` modülü] |
| `single_check_in` | boolean |  | Günde yalnızca giriş kaydı mı tutulur? [`hr_attendance` modülü] |
| `auto_check_out_tolerance` | double precision |  | Otomatik çıkıştan önce beklenen süre (saat) [`hr_attendance` modülü] |
| `auto_check_out_specific_time` | double precision |  | Otomatik çıkış saati [`hr_attendance` modülü] |
| `attendance_work_entry_type_id` | integer |  | Yoklama süresinin yazıldığı süre türü [`hr_attendance` modülü] |
| `attendance_device_tracking` | boolean |  | Cihaz ve konum kaydedilsin mi? [`hr_attendance` modülü] |
| `attendance_capture_check_in` | boolean |  | Girişte fotoğraf çekilsin mi? [`hr_attendance` modülü] |
| `attendance_break_management` | boolean |  | Çıkışta mola süresi sorulsun mu? [`hr_attendance` modülü] |
| `display_product_images_on_so` | boolean |  | Siparişte ürün görselleri gösterilsin mi? [`sale` modülü] |
| `sale_onboarding_payment_method` | varchar |  | Kurulumda seçilen ödeme yöntemi (digital_signature: Çevrim içi imza, paypal: PayPal, stripe: Stripe, other: Diğer sağlayıcı, manual: Elle) [`sale` modülü] |
| `show_sol_numbers` | boolean |  | Sipariş satırlarında numara gösterilsin mi? [`sale` modülü] |
| `partnership_label` | jsonb |  | İş ortaklarına verilen ad (üye, bayi gibi) [çevrilebilir, `partnership` modülü] |
| `allow_spontaneous_returns` | boolean |  | Müşteri portaldan iade açabilsin mi? [`sale_stock` modülü] |
| `free_order_label` | jsonb |  | Bedelsiz siparişte düğmenin yazısı [çevrilebilir, `website_sale` modülü] |
| `dropship_subcontractor_pick_type_id` | integer |  | Fasoncuya doğrudan sevkiyat işlem türü [`mrp_subcontracting_dropshipping` modülü] |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `currency_id` | integer |  | Para birimi |
| `email` | varchar |  | E-posta adresi |
| `phone` | varchar |  | Telefon |
| `resource_calendar_id` | integer |  | Çalışma takvimi [`resource` modülü] |
| `tz` | varchar |  | Saat dilimi [`resource` modülü] |
| `chart_template` | varchar |  | Kullanılan hesap planı şablonu [`account` modülü] |
| `incoterm_id` | integer |  | Teslim şekli (Incoterm) [`account` modülü] |
| `picking_policy` | varchar |  | Sevkiyat biçimi (direct: Hazır oldukça, one: Hepsi bir arada) [`stock` modülü] |
| `attendance_based` | boolean |  | Yoklamaya göre mi hesaplanır? [`hr_attendance` modülü] |
| `prepayment_percent` | double precision |  | Ön ödeme oranı (0,5 = yüzde 50) [`sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `name`, `partner_id`, `fiscalyear_last_day`, `fiscalyear_last_month`, `account_price_include`, `inventory_period`, `horizon_days`, `sale_invoice_policy`, `security_lead`, `point_of_sale_ticket_portal_url_display_mode`, `currency_id`, `picking_policy`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `parent_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |
| `external_report_layout_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `paperformat_id` | [`report_paperformat`](24-sistem.md#report_paperformat) | `report_paperformat.id` alanına eşit |
| `nomenclature_id` | [`barcode_nomenclature`](08-urun.md#barcode_nomenclature) | `barcode_nomenclature.id` alanına eşit |
| `transfer_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `default_cash_difference_income_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `default_cash_difference_expense_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_journal_suspense_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_journal_early_pay_discount_gain_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_journal_early_pay_discount_loss_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_sale_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `account_purchase_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `currency_exchange_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `income_currency_exchange_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `expense_currency_exchange_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `batch_payment_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `account_opening_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `account_default_pos_receivable_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `expense_accrual_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `revenue_accrual_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `automatic_entry_default_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `domestic_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `account_fiscal_country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |
| `tax_cash_basis_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `account_cash_basis_base_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_discount_income_allocation_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_discount_expense_allocation_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `price_difference_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `internal_transit_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `stock_mail_confirmation_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `expense_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `project_time_mode_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `timesheet_encode_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `internal_project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `account_production_wip_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_production_wip_overhead_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_interco_clearing_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `account_interco_payable_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_interco_receivable_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `subcontracting_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |
| `sale_discount_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `downpayment_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `leave_timesheet_task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `lc_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `alias_domain_id` | [`mail_alias_domain`](21-mesajlasma.md#mail_alias_domain) | `mail_alias_domain.id` alanına eşit |
| `account_purchase_receipt_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `stock_sms_confirmation_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `withholding_tax_base_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `attendance_work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `dropship_subcontractor_pick_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `currency_id` | [`res_currency`](#res_currency) | `res_currency.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `incoterm_id` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | `account_incoterms.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_company_users_rel`](25-iliski-tablolari.md#res_company_users_rel) (`cid`, `user_id` → [`res_users`](#res_users)); [`account_payment_method_line_res_company_rel`](25-iliski-tablolari.md#account_payment_method_line_res_company_rel) (`res_company_id`, `account_payment_method_line_id` → [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line))

## res_users

Kullanıcılar

> Odoo modeli `res.users`, `base` modülüyle gelir.

> Kullanıcının adı ve e-postası `partner_id` ile bağlı cari karttadır. Tabloda parola özeti (`password`) ve iki aşamalı doğrulama anahtarı da bulunur; bunları sorgulamayın, dışa aktarmayın.

> Odoo bu modelde `res.partner` alanlarını da gösterir, ama onlar bu tabloda değil, `partner_id` ile bağlı `res_partner` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kullanıcının cari kartı (ad, e-posta) |
| `login` | varchar |  | Giriş adı |
| `company_id` | integer |  | Varsayılan şirket |
| `signature` | text |  | E-posta imzası |
| `action_id` | integer |  | Girişte açılan ekran |
| `share` | boolean |  | Portal veya dış kullanıcı mı? false ise şirket çalışanı |
| `out_of_office_from` | timestamp |  | Ofis dışında olduğu dönemin başlangıcı [`mail` modülü] |
| `out_of_office_to` | timestamp |  | Ofis dışında olduğu dönemin bitişi [`mail` modülü] |
| `out_of_office_message` | text |  | Ofis dışı mesajı [`mail` modülü] |
| `manual_im_status` | varchar |  | Elle seçilen çevrim içi durumu (away: Uzakta, busy: Meşgul, offline: Çevrim dışı) [`mail` modülü] |
| `primary_calendar_id` | integer |  | Ana takvim [`calendar` modülü] |
| `odoobot_state` | varchar |  | OdooBot tanıtımının adımı. Değerler: `not_initialized`, `onboarding_emoji`, `onboarding_attachement`, `onboarding_command`, `onboarding_ping`, `onboarding_canned`, `idle`, `disabled` [`mail_bot` modülü] |
| `sale_team_id` | integer |  | Üyesi olduğu satış ekibi [`sales_team` modülü] |
| `oauth_provider_id` | integer |  | Dış kimlik sağlayıcı [`auth_oauth` modülü] |
| `oauth_uid` | varchar |  | Dış kimlik sağlayıcıdaki kullanıcı numarası [`auth_oauth` modülü] |
| `property_warehouse_id` | jsonb |  | Varsayılan depo [şirkete göre, `sale_stock` modülü] |
| `totp_last_counter` | integer |  | İki aşamalı doğrulamada kullanılan son kodun sayacı [`auth_totp` modülü] |
| `tour_enabled` | boolean |  | Tanıtım turları gösterilsin mi? [`web_tour` modülü] |
| `microsoft_calendar_rtoken` | varchar |  | Microsoft yenileme anahtarı (gizli) [`microsoft_account` modülü] |
| `microsoft_calendar_token` | varchar |  | Microsoft erişim anahtarı (gizli) [`microsoft_account` modülü] |
| `microsoft_calendar_token_validity` | timestamp |  | Microsoft anahtarının bitiş zamanı [`microsoft_account` modülü] |
| `karma` | integer |  | Kullanıcının topladığı puan (oyunlaştırma) [`gamification` modülü] |
| `rank_id` | integer |  | Puanına göre rütbesi [`gamification` modülü] |
| `next_rank_id` | integer |  | Sonraki rütbesi [`gamification` modülü] |
| `last_lunch_location_id` | integer |  | Son yemek siparişinin teslim yeri [`lunch` modülü] |
| `odoobot_failed` | boolean |  | OdooBot tanıtımında yanlış yanıt verdi mi? [`mail_bot` modülü] |
| `oauth_access_token` | varchar |  | Dış kimlik sağlayıcı anahtarı (gizli) [`auth_oauth` modülü] |
| `notification_type` | varchar |  | Bildirim yöntemi (email: E-posta, inbox: Odoo gelen kutusu) [`mail` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website` modülü] |

**Boş olamaz:** `partner_id`, `login`, `company_id`, `notification_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](#res_partner) | `res_partner.id` alanına eşit |
| `company_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |
| `action_id` | [`ir_actions`](24-sistem.md#ir_actions) | `ir_actions.id` alanına eşit |
| `primary_calendar_id` | [`calendar_calendar`](20-takvim.md#calendar_calendar) | `calendar_calendar.id` alanına eşit |
| `sale_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `oauth_provider_id` | [`auth_oauth_provider`](24-sistem.md#auth_oauth_provider) | `auth_oauth_provider.id` alanına eşit |
| `property_warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Şirkete göre jsonb içindeki değer `stock_warehouse.id` alanına eşit |
| `rank_id` | [`gamification_karma_rank`](30-oyunlastirma.md#gamification_karma_rank) | `gamification_karma_rank.id` alanına eşit |
| `next_rank_id` | [`gamification_karma_rank`](30-oyunlastirma.md#gamification_karma_rank) | `gamification_karma_rank.id` alanına eşit |
| `last_lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | `lunch_location.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_company_users_rel`](25-iliski-tablolari.md#res_company_users_rel) (`user_id`, `cid` → [`res_company`](#res_company)); [`res_groups_users_rel`](25-iliski-tablolari.md#res_groups_users_rel) (`uid`, `gid` → [`res_groups`](#res_groups)); [`res_role_res_users_rel`](25-iliski-tablolari.md#res_role_res_users_rel) (`res_users_id`, `res_role_id` → [`res_role`](#res_role)); [`lunch_product_favorite_user_rel`](25-iliski-tablolari.md#lunch_product_favorite_user_rel) (`user_id`, `product_id` → [`lunch_product`](31-yemek.md#lunch_product)); [`digest_digest_res_users_rel`](25-iliski-tablolari.md#digest_digest_res_users_rel) (`res_users_id`, `digest_digest_id` → [`digest_digest`](21-mesajlasma.md#digest_digest)); [`im_livechat_channel_im_user`](25-iliski-tablolari.md#im_livechat_channel_im_user) (`user_id`, `channel_id` → [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel)); [`project_favorite_user_rel`](25-iliski-tablolari.md#project_favorite_user_rel) (`user_id`, `project_id` → [`project_project`](13-proje.md#project_project)); [`project_role_res_users_rel`](25-iliski-tablolari.md#project_role_res_users_rel) (`res_users_id`, `project_role_id` → [`project_role`](13-proje.md#project_role))

## res_groups

Yetki grupları

> Odoo modeli `res.groups`, `base` modülüyle gelir.

> Kullanıcıların grupları `res_groups_users_rel` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `comment` | jsonb |  | Açıklama [çevrilebilir] |
| `api_key_duration` | double precision |  | API anahtarının en uzun süresi (gün) |
| `privilege_id` | integer |  | Bağlı olduğu ayrıcalık başlığı |
| `share` | boolean |  | Dış kullanıcılar için mi? |
| `lock_timeout` | integer |  | Oturumun kapanma süresi [`auth_timeout` modülü] |
| `lock_timeout_inactivity` | integer |  | İşlem yapılmayınca kapanma süresi [`auth_timeout` modülü] |
| `lock_timeout_mfa` | boolean |  | Oturum dolunca iki aşamalı doğrulama istensin mi? [`auth_timeout` modülü] |
| `lock_timeout_inactivity_mfa` | boolean |  | Hareketsizlikten sonra iki aşamalı doğrulama istensin mi? [`auth_timeout` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `privilege_id` | [`res_groups_privilege`](#res_groups_privilege) | `res_groups_privilege.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`ir_ui_menu_group_rel`](25-iliski-tablolari.md#ir_ui_menu_group_rel) (`gid`, `menu_id` → [`ir_ui_menu`](24-sistem.md#ir_ui_menu)); [`ir_ui_view_group_rel`](25-iliski-tablolari.md#ir_ui_view_group_rel) (`group_id`, `view_id` → [`ir_ui_view`](24-sistem.md#ir_ui_view)); [`res_groups_users_rel`](25-iliski-tablolari.md#res_groups_users_rel) (`gid`, `uid` → [`res_users`](#res_users)); [`res_groups_implied_rel`](25-iliski-tablolari.md#res_groups_implied_rel) (`gid`, `hid` → [`res_groups`](#res_groups))

## res_groups_privilege

Yetki gruplarının ayrıcalık başlıkları

> Odoo modeli `res.groups.privilege`, `base` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `placeholder` | jsonb |  | Grup seçilmediğinde görünen metin [çevrilebilir] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `category_id` | integer |  | Kategori |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`ir_module_category`](24-sistem.md#ir_module_category) | `ir_module_category.id` alanına eşit |

## res_users_settings

Kullanıcı ekran tercihleri

> Odoo modeli `res.users.settings`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `channel_notifications` | varchar |  | Kanal bildirimleri. Değerler: `all`, `no_notif` [`mail` modülü] |
| `calendar_show_activities` | boolean |  | Aktiviteler takvimde gösterilsin mi? [`calendar` modülü] |
| `google_account_email` | varchar |  | Google hesabı [`google_calendar` modülü] |
| `google_calendar_rtoken` | varchar |  | Google yenileme anahtarı (gizli) [`google_calendar` modülü] |
| `google_calendar_token` | varchar |  | Google erişim anahtarı (gizli) [`google_calendar` modülü] |
| `google_calendar_token_validity` | timestamp |  | Google anahtarının bitiş zamanı [`google_calendar` modülü] |
| `google_calendar_sync_token` | varchar |  | Google eşitlemesinin kaldığı yer [`google_calendar` modülü] |
| `google_synchronization_stopped` | boolean |  | Google eşitlemesi durduruldu mu? [`google_calendar` modülü] |
| `microsoft_account_email` | varchar |  | Microsoft hesabı [`microsoft_calendar` modülü] |
| `microsoft_calendar_sync_token` | varchar |  | Microsoft eşitlemesinin kaldığı yer [`microsoft_calendar` modülü] |
| `microsoft_synchronization_stopped` | boolean |  | Outlook eşitlemesi durduruldu mu? [`microsoft_calendar` modülü] |
| `microsoft_last_sync_date` | timestamp |  | Son Outlook eşitlemesi [`microsoft_calendar` modülü] |
| `livechat_username` | varchar |  | Canlı destekte görünen ad [`im_livechat` modülü] |

**Boş olamaz:** `user_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | `res_users.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_lang_res_users_settings_rel`](25-iliski-tablolari.md#res_lang_res_users_settings_rel) (`res_users_settings_id`, `res_lang_id` → [`res_lang`](#res_lang)); [`im_livechat_expertise_res_users_settings_rel`](25-iliski-tablolari.md#im_livechat_expertise_res_users_settings_rel) (`res_users_settings_id`, `im_livechat_expertise_id` → [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise))

## res_users_log

Kullanıcı girişleri

> Odoo modeli `res.users.log`, `base` modülüyle gelir.

> Giriş zamanı `create_date`, kullanıcı `create_uid` alanındadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ip` | varchar |  | IP adresi [`hr_presence` modülü] |

## res_users_deletion

Hesap silme istekleri

> Odoo modeli `res.users.deletion`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `state` | varchar |  | Durum (todo: Bekliyor, done: Silindi, fail: Silinemedi) |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `user_id_int` | integer |  | Kullanıcının numarası; kullanıcı silinse de kalır |

**Boş olamaz:** `state`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](#res_users) | `res_users.id` alanına eşit |

## res_device_log

Oturum açılan cihazlar

> Odoo modeli `res.device.log`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcının numarası |
| `session_identifier` | varchar |  | Oturum kimliği |
| `user_agent` | varchar |  | Tarayıcı bilgisi |
| `country` | varchar |  | Ülke |
| `first_activity` | timestamp |  | İlk işlem zamanı |
| `last_activity` | timestamp |  | Son işlem zamanı |
| `revoked` | boolean |  | Oturum kapatıldı mı? |
| `ip_address` | varchar |  | IP adresi |
| `city` | varchar |  | Şehir veya ilçe |

**Boş olamaz:** `user_id`, `session_identifier`, `user_agent`, `first_activity`, `last_activity`, `ip_address`

## res_role

Mesajlaşmada kullanılan roller

> Odoo modeli `res.role`, `mail` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`res_role_res_users_rel`](25-iliski-tablolari.md#res_role_res_users_rel) (`res_role_id`, `res_users_id` → [`res_users`](#res_users))

## res_country

Ülkeler

> Odoo modeli `res.country`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar | 2 | İki harfli ülke kodu (Türkiye: TR) |
| `address_format` | text |  | Adresin yazım kalıbı |
| `phone_code` | integer |  | Telefon ülke kodu (Türkiye: 90) |
| `name_position` | varchar |  | Adın adresteki yeri (before: Adresten önce, after: Sonra) |
| `vat_label` | jsonb |  | Vergi numarasının o ülkedeki adı [çevrilebilir] |
| `state_required` | boolean |  | İl zorunlu mu? |
| `zip_applicability` | varchar |  | Posta kodu gerekli mi? (required: Zorunlu, optional: İsteğe bağlı, not_applicable: Kullanılmaz) |
| `enforce_cities` | boolean |  | Şehir listeden mi seçilsin? [`base_address_extended` modülü] |
| `address_view_id` | integer |  | Adres girişinde kullanılan görünüm |
| `currency_id` | integer |  | Para birimi |

**Boş olamaz:** `name`, `code`, `zip_applicability`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `address_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `currency_id` | [`res_currency`](#res_currency) | `res_currency.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_country_res_country_group_rel`](25-iliski-tablolari.md#res_country_res_country_group_rel) (`res_country_id`, `res_country_group_id` → [`res_country_group`](#res_country_group))

## res_country_state

İller ve eyaletler

> Odoo modeli `res.country.state`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | İl veya eyalet kodu |
| `country_id` | integer |  | Ülke |

**Boş olamaz:** `name`, `code`, `country_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |

## res_country_group

Ülke grupları

> Odoo modeli `res.country.group`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Kod |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`res_country_res_country_group_rel`](25-iliski-tablolari.md#res_country_res_country_group_rel) (`res_country_group_id`, `res_country_id` → [`res_country`](#res_country)); [`res_country_group_pricelist_rel`](25-iliski-tablolari.md#res_country_group_pricelist_rel) (`res_country_group_id`, `pricelist_id` → [`product_pricelist`](08-urun.md#product_pricelist)); [`res_country_group_res_country_state_rel`](25-iliski-tablolari.md#res_country_group_res_country_state_rel) (`res_country_group_id`, `res_country_state_id` → [`res_country_state`](#res_country_state))

## res_city

Şehir ve ilçe listesi

> Odoo modeli `res.city`, `base_address_extended` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `zipcode` | varchar |  | Posta kodu |
| `country_id` | integer |  | Ülke |
| `state_id` | integer |  | İl |

**Boş olamaz:** `name`, `country_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |
| `state_id` | [`res_country_state`](#res_country_state) | `res_country_state.id` alanına eşit |

## res_currency

Para birimleri

> Odoo modeli `res.currency`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar | 3 | ISO kodu (ör. TRY) |
| `iso_numeric` | integer |  | Sayısal ISO kodu (TRY: 949) |
| `symbol` | varchar |  | Simge |
| `decimal_places` | integer |  | Ondalık basamak sayısı |
| `currency_unit_label` | jsonb |  | Ana birimin adı [çevrilebilir] |
| `currency_subunit_label` | jsonb |  | Alt birimin adı [çevrilebilir] |
| `full_name` | varchar |  | Tam ad |
| `rounding` | numeric |  | Yuvarlama hassasiyeti (ör. 0,01) |
| `position` | varchar |  | Konum (before: Önce, after: Sonra) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `symbol`

## res_currency_rate

Günlük döviz kuru kayıtları

> Odoo modeli `res.currency.rate`, `base` modülüyle gelir.

> `rate`, 1 birim şirket para biriminin karşılığıdır. Şirket para birimi TRY ise 1 USD = 40 TL için `rate` 0,025'tir; TL karşılığı için `1 / rate` alın. Her gün için satır olmayabilir: istenen tarihten önceki en yeni satır geçerlidir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | date |  | Kurun geçerli olduğu tarih |
| `rate` | numeric |  | Teknik kur: 1 birim ana paranın bu dövizdeki karşılığı |
| `company_id` | integer |  | Şirket; boşsa bütün şirketler |
| `currency_id` | integer |  | Para birimi |

**Boş olamaz:** `name`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |
| `currency_id` | [`res_currency`](#res_currency) | `res_currency.id` alanına eşit |

## res_lang

Diller ve sayı/tarih biçimleri

> Odoo modeli `res.lang`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Dil kodu (Türkçe: tr_TR). Çevrilebilir alanlarda anahtar olarak kullanılır |
| `week_start` | varchar |  | Haftanın ilk günü (1: Pazartesi, 7: Pazar) |
| `iso_code` | varchar |  | Çeviri dosyalarındaki dil kodu |
| `url_code` | varchar |  | Web adresinde kullanılan dil kodu |
| `direction` | varchar |  | Yazı yönü (ltr: Soldan sağa, rtl: Sağdan sola) |
| `date_format` | varchar |  | Tarih biçimi |
| `time_format` | varchar |  | Saat biçimi. Değerler: `%H:%M:%S`, `%I:%M:%S %p` |
| `grouping` | varchar |  | Basamak gruplaması. Değerler: `[3,0]`, `[3,2,0]` |
| `decimal_point` | varchar |  | Ondalık ayırıcı |
| `thousands_sep` | varchar |  | Binlik ayırıcı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `code`, `week_start`, `url_code`, `direction`, `date_format`, `time_format`, `grouping`, `decimal_point`

## decimal_precision

Ondalık hassasiyetleri

> Odoo modeli `decimal.precision`, `base` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kullanım yeri (ör. Product Price) |
| `digits` | integer |  | Ondalık basamak sayısı |

**Boş olamaz:** `name`, `digits`

## res_partner_grade

İş ortaklığı ve üyelik düzeyleri

> Odoo modeli `res.partner.grade`, `partnership` modülüyle gelir.

> 18.0'daki `membership` modülünün yerini 19.0'da `partnership` modülü aldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Düzey adı [çevrilebilir] |
| `default_pricelist_id` | integer |  | Düzeyin fiyat listesi |
| `partner_weight` | integer |  | Müşteri adayı dağıtımındaki ağırlık [`website_crm_partner_assign` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_partnership` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_partnership` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_partnership` modülü] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `default_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `company_id` | [`res_company`](#res_company) | `res_company.id` alanına eşit |

## res_partner_activation

İş ortağı etkinlik durumları

> Odoo modeli `res.partner.activation`, `website_crm_partner_assign` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

## res_partner_tag

Web sitesindeki referans etiketleri

> Odoo modeli `res.partner.tag`, `website_customer` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `classname` | varchar |  | Etiketin renk sınıfı |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `classname`

**Çoktan çoğa ilişki tabloları:** [`res_partner_res_partner_tag_rel`](25-iliski-tablolari.md#res_partner_res_partner_tag_rel) (`tag_id`, `partner_id` → [`res_partner`](#res_partner))

## clearing_label

Banka takas numarasının ülkelere göre adı

> Odoo modeli `clearing.label`, `base` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Numaranın adı |
| `country_id` | integer |  | Ülke |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](#res_country) | `res_country.id` alanına eşit |

## l10n_tr_tax_office

Türkiye vergi daireleri

> Odoo modeli `l10n_tr.tax.office`, `l10n_tr` modülüyle gelir.

> Yalnızca `l10n_tr` modülü kuruluysa bulunur.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Vergi dairesinin adı [çevrilebilir] |
| `code` | integer |  | Vergi dairesinin kodu |
| `state_id` | integer |  | İl |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `state_id` | [`res_country_state`](#res_country_state) | `res_country_state.id` alanına eşit |
