# Ürün, Fiyat ve Birim Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`product_template`](#product_template) | Ürün şablonları (ürün kartı) | 94 |
| [`product_product`](#product_product) | Ürün varyantları (hareket gören ürün) | 17 |
| [`product_category`](#product_category) | Ürün kategorileri | 19 |
| [`product_attribute`](#product_attribute) | Ürün özellikleri (renk, beden gibi) | 10 |
| [`product_attribute_value`](#product_attribute_value) | Özellik değerleri (kırmızı, XL gibi) | 8 |
| [`product_attribute_custom_value`](#product_attribute_custom_value) | Siparişte müşterinin yazdığı özel değerler | 6 |
| [`product_template_attribute_line`](#product_template_attribute_line) | Üründe kullanılan özellikler | 5 |
| [`product_template_attribute_value`](#product_template_attribute_value) | Üründe kullanılan özellik değerleri ve ek fiyatları | 9 |
| [`product_pricelist`](#product_pricelist) | Fiyat listeleri | 9 |
| [`product_pricelist_item`](#product_pricelist_item) | Fiyat listesi kuralları | 20 |
| [`product_supplierinfo`](#product_supplierinfo) | Tedarikçi fiyatları | 16 |
| [`product_uom`](#product_uom) | Ürünün diğer birimleri ve barkodları | 4 |
| [`product_combo`](#product_combo) | Kombo seçenek grupları | 6 |
| [`product_combo_item`](#product_combo_item) | Kombo grubundaki ürünler | 4 |
| [`product_document`](#product_document) | Ürün belgeleri | 4 |
| [`product_tag`](#product_tag) | Ürün etiketleri | 6 |
| [`product_base_unit`](#product_base_unit) | Birim fiyat gösterimindeki birimler | 1 |
| [`product_value`](#product_value) | Ürün maliyet değişiklikleri | 14 |
| [`uom_uom`](#uom_uom) | Ölçü birimleri | 10 |
| [`barcode_nomenclature`](#barcode_nomenclature) | Barkod kural kümeleri | 4 |
| [`barcode_rule`](#barcode_rule) | Barkod kuralları | 10 |

## product_template

Ürün şablonları (ürün kartı)

> Odoo modeli `product.template`, `product` modülüyle gelir.

> Ad, kategori, satış fiyatı ve birim buradadır. Stok, sipariş ve fatura satırları şablona değil varyanta (`product_product`) bağlanır. Varyantı olmayan ürünün de bir varyant satırı vardır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ürün adı [çevrilebilir] |
| `default_code` | varchar |  | Stok kodu; şablonun tek varyantı varsa doludur |
| `type` | varchar |  | Tür (consu: Mal, service: Hizmet, combo: Kombo) |
| `description` | jsonb |  | İç not [çevrilebilir] |
| `description_purchase` | jsonb |  | Satınalma açıklaması [çevrilebilir] |
| `description_sale` | jsonb |  | Satış açıklaması [çevrilebilir] |
| `service_tracking` | varchar |  | Sipariş onaylanınca açılacak kayıt. Değerler: `no`, `event`, `partnership`, `subcontract`, `repair`, `event_booth`, `task_global_project`, `task_in_project`, `project_only`, `course` |
| `is_storable` | boolean |  | Stok takibi yapılıyor mu? Malların stok tutulup tutulmadığını bu alan söyler |
| `categ_id` | integer |  | Ürün kategorisi |
| `list_price` | double precision |  | Satış fiyatı (varyant ek fiyatları hariç) |
| `volume` | numeric |  | Hacim |
| `weight` | numeric |  | Ağırlık |
| `sale_ok` | boolean |  | Satılabilir mi? |
| `purchase_ok` | boolean |  | Satın alınabilir mi? |
| `uom_id` | integer |  | Ürünün ana ölçü birimi; stok bu birimde tutulur |
| `company_id` | integer |  | Şirket; boşsa bütün şirketler |
| `has_configurable_attributes` | boolean |  | Seçilebilir özelliği var mı? |
| `product_properties` | jsonb |  | Ek alanların değerleri |
| `property_account_income_id` | jsonb |  | Gelir hesabı; boşsa kategorininki [şirkete göre, `account` modülü] |
| `property_account_expense_id` | jsonb |  | Gider hesabı; boşsa kategorininki [şirkete göre, `account` modülü] |
| `property_stock_production` | jsonb |  | Üretim konumu [şirkete göre, `stock` modülü] |
| `property_stock_inventory` | jsonb |  | Sayım farkı konumu [şirkete göre, `stock` modülü] |
| `responsible_id` | jsonb |  | Sorumlu kullanıcı [şirkete göre, `stock` modülü] |
| `tracking` | varchar |  | İzleme (lot: Lotla, serial: Seri numarasıyla); boşsa izlenmez [`stock` modülü] |
| `lot_sequence_id` | integer |  | Lot veya seri numara serisi [`stock` modülü] |
| `description_picking` | jsonb |  | Transferde yazan açıklama [çevrilebilir, `stock` modülü] |
| `description_pickingout` | jsonb |  | Sevkiyatta yazan açıklama [çevrilebilir, `stock` modülü] |
| `description_pickingin` | jsonb |  | Teslim almada yazan açıklama [çevrilebilir, `stock` modülü] |
| `can_be_expensed` | boolean |  | Masraf olarak girilebilir mi? [`hr_expense` modülü] |
| `available_in_pos` | boolean |  | Kasada satılır mı? [`point_of_sale` modülü] |
| `to_weight` | boolean |  | Kasada tartılır mı? [`point_of_sale` modülü] |
| `public_description` | jsonb |  | Kasada gösterilen açıklama [çevrilebilir, `point_of_sale` modülü] |
| `use_expiration_date` | boolean |  | Son kullanma tarihi izlensin mi? [`product_expiry` modülü] |
| `expiration_time` | integer |  | Teslim almadan son kullanma tarihine kadar gün sayısı [`product_expiry` modülü] |
| `use_time` | integer |  | Son kullanmadan kaç gün önce tavsiye edilen tüketim tarihi [`product_expiry` modülü] |
| `removal_time` | integer |  | Son kullanmadan kaç gün önce stoktan çıkarılacağı [`product_expiry` modülü] |
| `alert_time` | integer |  | Son kullanmadan kaç gün önce uyarılacağı [`product_expiry` modülü] |
| `purchase_method` | varchar |  | Alış faturasının denetimi (purchase: Sipariş miktarı, receive: Gelen miktar) [`purchase` modülü] |
| `purchase_line_warn_msg` | text |  | Satınalma satırında uyarı [`purchase` modülü] |
| `lot_valuated` | boolean |  | Maliyet lot bazında mı? [`stock_account` modülü] |
| `service_type` | varchar |  | Hizmetin teslim miktarı (manual: Elle, milestones: Proje aşaması, timesheet: Zaman çizelgesi) [`sale` modülü] |
| `sale_line_warn_msg` | text |  | Satış satırında uyarı [`sale` modülü] |
| `reinvoice_policy` | varchar |  | Masrafın müşteriye yansıtılması (no: Hayır, cost: Maliyetine, sales_price: Satış fiyatına) [`sale` modülü] |
| `sale_delay` | jsonb |  | Müşteriye teslim süresi (gün) [şirkete göre, `sale` modülü] |
| `landed_cost_ok` | boolean |  | Ek maliyet kalemi mi? [`stock_landed_costs` modülü] |
| `description_ecommerce` | jsonb |  | E-ticaret açıklaması [çevrilebilir, `website_sale` modülü] |
| `website_sequence` | integer |  | Mağazadaki sırası [`website_sale` modülü] |
| `website_ribbon_id` | integer |  | Mağazadaki şerit [`website_sale` modülü] |
| `compare_list_price` | numeric |  | Üstü çizili gösterilen fiyat [`website_sale` modülü] |
| `allow_out_of_stock_order` | boolean |  | Stokta yokken satılsın mı? [`website_sale` modülü] |
| `available_threshold` | double precision |  | Kalan miktarın gösterildiği sınır [`website_sale` modülü] |
| `show_availability` | boolean |  | Kalan miktar gösterilsin mi? [`website_sale` modülü] |
| `out_of_stock_message` | jsonb |  | Stokta yok mesajı [çevrilebilir, `website_sale` modülü] |
| `publish_date` | timestamp |  | Yayımlanma zamanı [`website_sale` modülü] |
| `project_template_id` | jsonb |  | Proje şablonu [şirkete göre, `sale_project` modülü] |
| `task_template_id` | jsonb |  | Görev şablonu [şirkete göre, `sale_project` modülü] |
| `split_method_landed_cost` | varchar |  | Ek maliyetin dağıtım yöntemi [`stock_landed_costs` modülü] |
| `invoice_policy` | varchar |  | Faturalama esası (order: Sipariş miktarı, delivery: Teslim miktarı) [`sale` modülü] |
| `pos_sequence` | integer |  | Kasadaki sırası [`point_of_sale` modülü] |
| `email_template_id` | integer |  | Faturayla birlikte gönderilen ürün e-postası [`product_email_template` modülü] |
| `grade_id` | integer |  | Satın alana verilen iş ortaklığı düzeyi [`partnership` modülü] |
| `self_order_available` | boolean |  | Müşterinin kendi siparişinde görünsün mü? [`pos_self_order` modülü] |
| `product_add_mode` | varchar |  | Siparişte varyant seçimi (configurator: Tek tek, matrix: Tablo üzerinden) [`sale_product_matrix` modülü] |
| `suggest_optional_products` | boolean |  | İsteğe bağlı ürünler kendiliğinden önerilsin mi? [`website_sale` modülü] |
| `suggest_accessory_products` | boolean |  | Aksesuarlar kendiliğinden önerilsin mi? [`website_sale` modülü] |
| `suggest_alternative_products` | boolean |  | Benzer ürünler kendiliğinden önerilsin mi? [`website_sale` modülü] |
| `suggested_products_last_update` | timestamp |  | Önerilerin son hesaplandığı zaman [`website_sale` modülü] |
| `website_size_x` | integer |  | Mağazada kapladığı genişlik [`website_sale` modülü] |
| `website_size_y` | integer |  | Mağazada kapladığı yükseklik [`website_sale` modülü] |
| `minimum_quantity` | integer |  | Mağazada en az sipariş miktarı [`website_sale` modülü] |
| `variants_default_code` | varchar |  | Varyantların stok kodları (arama için) [`website_sale` modülü] |
| `service_upsell_threshold` | double precision |  | Ek satış uyarısının verildiği tüketim oranı [`sale_timesheet` modülü] |
| `barcode` | varchar |  | Barkod |
| `can_image_1024_be_zoomed` | boolean |  | Görsel yakınlaştırılabilir mi? |
| `is_favorite` | boolean |  | Sık kullanılan mı? |
| `base_unit_count` | numeric |  | Birim fiyat gösterimi için ürünün içerdiği miktar |
| `base_unit_id` | integer |  | Birim fiyat gösteriminde kullanılan birim |
| `l10n_tr_default_sales_return_account_id` | jsonb |  | Türkiye için satıştan iade hesabı [şirkete göre, `l10n_tr` modülü] |
| `project_id` | jsonb |  | Proje [şirkete göre, `sale_project` modülü] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_sale` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_sale` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_sale` modülü] |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? [`website_sale` modülü] |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir, `website_sale` modülü] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir, `website_sale` modülü] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir, `website_sale` modülü] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli [`website_sale` modülü] |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir, `website_sale` modülü] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `rating_last_value` | double precision |  | Son alınan puan [`website_sale` modülü] |
| `website_description` | jsonb |  | Web sitesinde gösterilen açıklama [çevrilebilir, `website_sale` modülü] |

**Boş olamaz:** `name`, `type`, `service_tracking`, `uom_id`, `publish_date`, `invoice_policy`, `base_unit_count`

**Açıklanmayan diğer sütunlar:** `dropzone_above_price`, `dropzone_above_specification`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `categ_id` | [`product_category`](#product_category) | `product_category.id` alanına eşit |
| `uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `property_account_income_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_expense_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_stock_production` | [`stock_location`](09-stok.md#stock_location) | Şirkete göre jsonb içindeki değer `stock_location.id` alanına eşit |
| `property_stock_inventory` | [`stock_location`](09-stok.md#stock_location) | Şirkete göre jsonb içindeki değer `stock_location.id` alanına eşit |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Şirkete göre jsonb içindeki değer `res_users.id` alanına eşit |
| `lot_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `website_ribbon_id` | [`product_ribbon`](18-web-magaza.md#product_ribbon) | `product_ribbon.id` alanına eşit |
| `project_template_id` | [`project_project`](13-proje.md#project_project) | Şirkete göre jsonb içindeki değer `project_project.id` alanına eşit |
| `task_template_id` | [`project_task`](13-proje.md#project_task) | Şirkete göre jsonb içindeki değer `project_task.id` alanına eşit |
| `email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `grade_id` | [`res_partner_grade`](01-kisi-sirket-kullanici.md#res_partner_grade) | `res_partner_grade.id` alanına eşit |
| `base_unit_id` | [`product_base_unit`](#product_base_unit) | `product_base_unit.id` alanına eşit |
| `l10n_tr_default_sales_return_account_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | Şirkete göre jsonb içindeki değer `project_project.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_combo_product_template_rel`](25-iliski-tablolari.md#product_combo_product_template_rel) (`product_template_id`, `product_combo_id` → [`product_combo`](#product_combo)); [`product_template_uom_uom_rel`](25-iliski-tablolari.md#product_template_uom_uom_rel) (`product_template_id`, `uom_uom_id` → [`uom_uom`](#uom_uom)); [`product_tag_product_template_rel`](25-iliski-tablolari.md#product_tag_product_template_rel) (`product_template_id`, `product_tag_id` → [`product_tag`](#product_tag)); [`product_taxes_rel`](25-iliski-tablolari.md#product_taxes_rel) (`prod_id`, `tax_id` → [`account_tax`](02-muhasebe.md#account_tax)); [`product_supplier_taxes_rel`](25-iliski-tablolari.md#product_supplier_taxes_rel) (`prod_id`, `tax_id` → [`account_tax`](02-muhasebe.md#account_tax)); [`account_account_tag_product_template_rel`](25-iliski-tablolari.md#account_account_tag_product_template_rel) (`product_template_id`, `account_account_tag_id` → [`account_account_tag`](02-muhasebe.md#account_account_tag)); [`stock_route_product`](25-iliski-tablolari.md#stock_route_product) (`product_id`, `route_id` → [`stock_route`](09-stok.md#stock_route)); [`pos_category_product_template_rel`](25-iliski-tablolari.md#pos_category_product_template_rel) (`product_template_id`, `pos_category_id` → [`pos_category`](17-satis-noktasi.md#pos_category)); [`pos_product_optional_rel`](25-iliski-tablolari.md#pos_product_optional_rel) (`src_id`, `dest_id` → [`product_template`](#product_template)); [`product_optional_rel`](25-iliski-tablolari.md#product_optional_rel) (`src_id`, `dest_id` → [`product_template`](#product_template)); [`product_product_product_template_rel`](25-iliski-tablolari.md#product_product_product_template_rel) (`product_template_id`, `product_product_id` → [`product_product`](#product_product)); [`product_alternative_rel`](25-iliski-tablolari.md#product_alternative_rel) (`src_id`, `dest_id` → [`product_template`](#product_template)); [`product_accessory_rel`](25-iliski-tablolari.md#product_accessory_rel) (`src_id`, `dest_id` → [`product_product`](#product_product)); [`product_public_category_product_template_rel`](25-iliski-tablolari.md#product_public_category_product_template_rel) (`product_template_id`, `product_public_category_id` → [`product_public_category`](18-web-magaza.md#product_public_category))

## product_product

Ürün varyantları (hareket gören ürün)

> Odoo modeli `product.product`, `product` modülüyle gelir.

> Sipariş, stok ve fatura satırlarındaki `product_id` bu tabloyu gösterir. Ad ve kategori için `product_tmpl_id` ile `product_template` tablosuna geçin.

> Odoo bu modelde `product.template` alanlarını da gösterir, ama onlar bu tabloda değil, `product_tmpl_id` ile bağlı `product_template` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `default_code` | varchar |  | Stok kodu (dahili referans) |
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `barcode` | varchar |  | Barkod |
| `standard_price` | jsonb |  | Birim maliyet (şirketin para birimi); her şirket için ayrı [şirkete göre] |
| `lst_price` | double precision |  | Varyantın satış fiyatı |
| `combination_indices` | varchar |  | Varyantı oluşturan özellik değerlerinin numaraları |
| `volume` | numeric |  | Hacim |
| `weight` | numeric |  | Ağırlık |
| `lot_properties_definition` | jsonb |  | Lotlardaki ek alanların tanımı [`stock` modülü] |
| `hs_code` | varchar |  | GTİP kodu [`stock_delivery` modülü] |
| `country_of_origin` | integer |  | Menşe ülkesi [`stock_delivery` modülü] |
| `can_image_variant_1024_be_zoomed` | boolean |  | Varyant görseli yakınlaştırılabilir mi? |
| `variant_ribbon_id` | integer |  | Varyanta özel şerit [`website_sale` modülü] |
| `is_favorite` | boolean |  | Sık kullanılan mı? |
| `base_unit_count` | numeric |  | Birim fiyat gösterimi için ürünün içerdiği miktar |
| `base_unit_id` | integer |  | Birim fiyat gösteriminde kullanılan birim |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `product_tmpl_id`, `base_unit_count`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | `product_template.id` alanına eşit |
| `country_of_origin` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `variant_ribbon_id` | [`product_ribbon`](18-web-magaza.md#product_ribbon) | `product_ribbon.id` alanına eşit |
| `base_unit_id` | [`product_base_unit`](#product_base_unit) | `product_base_unit.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_variant_combination`](25-iliski-tablolari.md#product_variant_combination) (`product_product_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](#product_template_attribute_value)); [`product_product_uom_uom_rel`](25-iliski-tablolari.md#product_product_uom_uom_rel) (`product_product_id`, `uom_uom_id` → [`uom_uom`](#uom_uom)); [`product_tag_product_product_rel`](25-iliski-tablolari.md#product_tag_product_product_rel) (`product_product_id`, `product_tag_id` → [`product_tag`](#product_tag)); [`product_product_image_rel`](25-iliski-tablolari.md#product_product_image_rel) (`product_product_id`, `product_image_id` → [`product_image`](18-web-magaza.md#product_image))

## product_category

Ürün kategorileri

> Odoo modeli `product.category`, `product` modülüyle gelir.

> Muhasebe hesapları ve maliyet yöntemi kategoride belirlenir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `product_properties_definition` | jsonb |  | Ürünlerdeki ek alanların tanımı |
| `property_account_income_categ_id` | jsonb |  | Gelir hesabı [şirkete göre, `account` modülü] |
| `property_account_expense_categ_id` | jsonb |  | Gider hesabı [şirkete göre, `account` modülü] |
| `property_valuation` | jsonb |  | Stok değerleme (periodic: Dönem sonunda, real_time: Sürekli) [şirkete göre, `account` modülü] |
| `property_stock_valuation_account_id` | jsonb |  | Stok hesabı [şirkete göre, `account` modülü] |
| `property_stock_journal` | jsonb |  | Stok yevmiyesi [şirkete göre, `account` modülü] |
| `property_cost_method` | jsonb |  | Maliyet yöntemi (standard: Standart, average: Ortalama, fifo: İlk giren ilk çıkar) [şirkete göre, `account` modülü] |
| `property_price_difference_account_id` | jsonb |  | Fiyat farkı hesabı [şirkete göre, `account` modülü] |
| `property_account_bills_to_receive_id` | jsonb |  | Faturası gelecek mal hesabı [şirkete göre, `purchase` modülü] |
| `property_account_billed_not_received_id` | jsonb |  | Faturası gelip malı gelmeyen hesap [şirkete göre, `purchase` modülü] |
| `property_stock_account_production_cost_id` | jsonb |  | Üretim maliyet hesabı [şirkete göre, `mrp_account` modülü] |
| `property_account_invoices_to_issue_id` | jsonb |  | Kesilecek faturalar hesabı [şirkete göre, `sale` modülü] |
| `property_account_invoiced_not_delivered_id` | jsonb |  | Faturalanıp teslim edilmeyen hesap [şirkete göre, `sale` modülü] |
| `packaging_reserve_method` | varchar |  | Ambalaj rezervasyonu (full: Yalnızca tam ambalaj, partial: Bölünebilir) [`stock` modülü] |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `removal_strategy_id` | integer |  | Stoktan çıkış yöntemi [`stock` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `property_account_income_categ_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_expense_categ_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_stock_valuation_account_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_stock_journal` | [`account_journal`](02-muhasebe.md#account_journal) | Şirkete göre jsonb içindeki değer `account_journal.id` alanına eşit |
| `property_price_difference_account_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_bills_to_receive_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_billed_not_received_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_stock_account_production_cost_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_invoices_to_issue_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `property_account_invoiced_not_delivered_id` | [`account_account`](02-muhasebe.md#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `parent_id` | [`product_category`](#product_category) | `product_category.id` alanına eşit |
| `removal_strategy_id` | [`product_removal`](09-stok.md#product_removal) | `product_removal.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_route_categ`](25-iliski-tablolari.md#stock_route_categ) (`categ_id`, `route_id` → [`stock_route`](09-stok.md#stock_route))

## product_attribute

Ürün özellikleri (renk, beden gibi)

> Odoo modeli `product.attribute`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `create_variant` | varchar |  | Varyant oluşturma (always: Hemen, dynamic: Sipariş edildikçe, no_variant: Oluşturma) |
| `display_type` | varchar |  | Seçim kutusunun biçimi (radio: Seçenek düğmesi, pills: Etiket, select: Liste, color: Renk, multi: Çoklu seçim, image: Görsel, range: Aralık) |
| `visibility` | varchar |  | Mağaza süzgecinde görünür mü?. Değerler: `visible`, `hidden` [`website_sale` modülü] |
| `preview_variants` | varchar |  | Ürün kartında önizleme (visible: Görünür, hidden: Gizli, hover: Üzerine gelince) [`website_sale` modülü] |
| `is_thumbnail_visible` | boolean |  | Küçük görseller gösterilsin mi? [`website_sale` modülü] |
| `external_identifier` | varchar |  | Dış ürün listelerinde kullanılan kimlik [`website_sale` modülü] |
| `category_id` | integer |  | Kategori [`website_sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `create_variant`, `display_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`product_attribute_category`](18-web-magaza.md#product_attribute_category) | `product_attribute_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_attribute_product_template_rel`](25-iliski-tablolari.md#product_attribute_product_template_rel) (`product_attribute_id`, `product_template_id` → [`product_template`](#product_template))

## product_attribute_value

Özellik değerleri (kırmızı, XL gibi)

> Odoo modeli `product.attribute.value`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `default_extra_price` | double precision |  | Varsayılan ek fiyat |
| `is_custom` | boolean |  | Müşteri serbest metin yazabilir mi? |
| `html_color` | varchar |  | Renk kodu |
| `attribute_id` | integer |  | Ürün özelliği |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `attribute_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `attribute_id` | [`product_attribute`](#product_attribute) | `product_attribute.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_attribute_value_product_template_attribute_line_rel`](25-iliski-tablolari.md#product_attribute_value_product_template_attribute_line_rel) (`product_attribute_value_id`, `product_template_attribute_line_id` → [`product_template_attribute_line`](#product_template_attribute_line))

## product_attribute_custom_value

Siparişte müşterinin yazdığı özel değerler

> Odoo modeli `product.attribute.custom.value`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `custom_product_template_attribute_value_id` | integer |  | Özellik değeri |
| `custom_value` | varchar |  | Müşterinin yazdığı metin |
| `sale_order_template_line_id` | integer |  | Teklif şablonu satırı [`sale_management` modülü] |
| `uuid` | varchar |  | Benzersiz kimlik [`point_of_sale` modülü] |
| `pos_order_line_id` | integer |  | Satış noktası sipariş satırı [`point_of_sale` modülü] |
| `sale_order_line_id` | integer |  | Satış sipariş satırı [`sale` modülü] |

**Boş olamaz:** `custom_product_template_attribute_value_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `custom_product_template_attribute_value_id` | [`product_template_attribute_value`](#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | `sale_order_template_line.id` alanına eşit |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | `pos_order_line.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |

## product_template_attribute_line

Üründe kullanılan özellikler

> Odoo modeli `product.template.attribute.line`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `value_count` | integer |  | Değer sayısı |
| `attribute_id` | integer |  | Ürün özelliği |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `product_tmpl_id`, `attribute_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | `product_template.id` alanına eşit |
| `attribute_id` | [`product_attribute`](#product_attribute) | `product_attribute.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_attribute_value_product_template_attribute_line_rel`](25-iliski-tablolari.md#product_attribute_value_product_template_attribute_line_rel) (`product_template_attribute_line_id`, `product_attribute_value_id` → [`product_attribute_value`](#product_attribute_value))

## product_template_attribute_value

Üründe kullanılan özellik değerleri ve ek fiyatları

> Odoo modeli `product.template.attribute.value`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `ptav_active` | boolean |  | Etkin mi? |
| `product_attribute_value_id` | integer |  | Özellik değeri |
| `attribute_line_id` | integer |  | Üründeki özellik satırı |
| `price_extra` | double precision |  | Satış fiyatına eklenen tutar |
| `show_price_extra` | boolean |  | Ek fiyat gösterilsin mi? |
| `attribute_id` | integer |  | Ürün özelliği |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `product_attribute_value_id`, `attribute_line_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | `product_template.id` alanına eşit |
| `product_attribute_value_id` | [`product_attribute_value`](#product_attribute_value) | `product_attribute_value.id` alanına eşit |
| `attribute_line_id` | [`product_template_attribute_line`](#product_template_attribute_line) | `product_template_attribute_line.id` alanına eşit |
| `attribute_id` | [`product_attribute`](#product_attribute) | `product_attribute.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_variant_combination`](25-iliski-tablolari.md#product_variant_combination) (`product_template_attribute_value_id`, `product_product_id` → [`product_product`](#product_product)); [`product_template_attribute_excluded_value_ids_rel`](25-iliski-tablolari.md#product_template_attribute_excluded_value_ids_rel) (`product_template_attribute_value_id`, `excluded_product_template_attribute_value_id` → [`product_template_attribute_value`](#product_template_attribute_value))

## product_pricelist

Fiyat listeleri

> Odoo modeli `product.pricelist`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Promosyon kodu [`website_sale` modülü] |
| `tax_display` | varchar |  | Mağazadaki gösterim (tax_included: Vergi dahil, tax_excluded: Vergi hariç) [`website_sale` modülü] |
| `selectable` | boolean |  | Müşteri seçebilir mi? [`website_sale` modülü] |
| `currency_id` | integer |  | Para birimi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale` modülü] |

**Boş olamaz:** `name`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_country_group_pricelist_rel`](25-iliski-tablolari.md#res_country_group_pricelist_rel) (`pricelist_id`, `res_country_group_id` → [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group))

## product_pricelist_item

Fiyat listesi kuralları

> Odoo modeli `product.pricelist.item`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `product_id` | integer |  | Ürün varyantı |
| `applied_on` | varchar |  | Uygulandığı yer (3_global: Bütün ürünler, 2_product_category: Kategori, 1_product: Ürün, 0_product_variant: Varyant) |
| `base` | varchar |  | Dayandığı fiyat (list_price: Satış fiyatı, standard_price: Maliyet, pricelist: Başka liste) |
| `base_pricelist_id` | integer |  | Dayandığı fiyat listesi |
| `compute_price` | varchar |  | Hesaplama (discount: İndirim, markup: Ekleme, fixed: Sabit fiyat) |
| `fixed_price` | double precision |  | Sabit fiyat |
| `price_discount` | numeric |  | İndirim yüzdesi |
| `price_round` | double precision |  | Yuvarlama basamağı |
| `price_surcharge` | double precision |  | Eklenen tutar |
| `price_min_margin` | double precision |  | En az kâr tutarı |
| `price_max_margin` | double precision |  | En çok kâr tutarı |
| `min_quantity` | numeric |  | En az miktar |
| `date_start` | timestamp |  | Geçerlilik başlangıcı |
| `date_end` | timestamp |  | Geçerlilik bitişi |
| `pricelist_id` | integer |  | Fiyat listesi |
| `currency_id` | integer |  | Para birimi |
| `categ_id` | integer |  | Ürün kategorisi |
| `uom_id` | integer |  | Ölçü birimi |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `applied_on`, `base`, `compute_price`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | `product_template.id` alanına eşit |
| `product_id` | [`product_product`](#product_product) | `product_product.id` alanına eşit |
| `base_pricelist_id` | [`product_pricelist`](#product_pricelist) | `product_pricelist.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](#product_pricelist) | `product_pricelist.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `categ_id` | [`product_category`](#product_category) | `product_category.id` alanına eşit |
| `uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## product_supplierinfo

Tedarikçi fiyatları

> Odoo modeli `product.supplierinfo`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_tmpl_id` | integer |  | Ürün şablonu |
| `product_id` | integer |  | Varyant; boşsa bütün varyantlar |
| `partner_id` | integer |  | Tedarikçi |
| `product_name` | varchar |  | Tedarikçinin ürün adı |
| `product_code` | varchar |  | Tedarikçinin ürün kodu |
| `min_qty` | numeric |  | En az miktar |
| `price` | double precision |  | Birim fiyat (tedarikçi para birimi) |
| `delay` | integer |  | Teslim süresi (gün) |
| `date_start` | date |  | Fiyatın başlangıç tarihi |
| `date_end` | date |  | Fiyatın bitiş tarihi |
| `purchase_requisition_line_id` | integer |  | Kaynak anlaşma satırı [`purchase_requisition` modülü] |
| `uom_id` | integer |  | Ölçü birimi |
| `currency_id` | integer |  | Para birimi |
| `discount` | numeric |  | İskonto yüzdesi |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_tmpl_id`, `partner_id`, `min_qty`, `delay`, `uom_id`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_tmpl_id` | [`product_template`](#product_template) | `product_template.id` alanına eşit |
| `product_id` | [`product_product`](#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `purchase_requisition_line_id` | [`purchase_requisition_line`](07-satinalma.md#purchase_requisition_line) | `purchase_requisition_line.id` alanına eşit |
| `uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## product_uom

Ürünün diğer birimleri ve barkodları

> Odoo modeli `product.uom`, `product` modülüyle gelir.

> 19.0'da `product_packaging` tablosunun yerine geldi; ambalajlar artık ölçü birimidir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `barcode` | varchar |  | Bu birime ait barkod |
| `uom_id` | integer |  | Ölçü birimi |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `barcode`, `uom_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](#product_product) | `product_product.id` alanına eşit |
| `uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## product_combo

Kombo seçenek grupları

> Odoo modeli `product.combo`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `qty_max` | integer |  | En çok seçim [`point_of_sale` modülü] |
| `qty_free` | integer |  | Ücretsiz seçim sayısı [`point_of_sale` modülü] |
| `is_upsell` | boolean |  | Ek satış grubu mu? [`point_of_sale` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## product_combo_item

Kombo grubundaki ürünler

> Odoo modeli `product.combo.item`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `combo_id` | integer |  | Kombo grubu |
| `extra_price` | double precision |  | Ek fiyat |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_id`, `combo_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](#product_product) | `product_product.id` alanına eşit |
| `combo_id` | [`product_combo`](#product_combo) | `product_combo.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## product_document

Ürün belgeleri

> Odoo modeli `product.document`, `product` modülüyle gelir.

> Odoo bu modelde `ir.attachment` alanlarını da gösterir, ama onlar bu tabloda değil, `ir_attachment_id` ile bağlı `ir_attachment` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_attachment_id` | integer |  | Dosya |
| `attached_on_sale` | varchar |  | Satışta gösterim (hidden: Gösterme, quotation: Teklifte, sale_order: Sipariş onayında, shown_on_product_page: Ürün sayfasında) [`sale` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `ir_attachment_id`, `attached_on_sale`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_document_sale_pdf_form_field_rel`](25-iliski-tablolari.md#product_document_sale_pdf_form_field_rel) (`product_document_id`, `sale_pdf_form_field_id` → [`sale_pdf_form_field`](05-satis.md#sale_pdf_form_field))

## product_tag

Ürün etiketleri

> Odoo modeli `product.tag`, `product` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `visible_to_customers` | boolean |  | Müşteriye görünür mü? |
| `pos_description` | jsonb |  | Kasada gösterilen açıklama [çevrilebilir, `point_of_sale` modülü] |
| `sequence` | integer |  | Sıra |
| `color` | varchar |  | Ekranda kullanılan renk numarası |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale` modülü] |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_tag_product_template_rel`](25-iliski-tablolari.md#product_tag_product_template_rel) (`product_tag_id`, `product_template_id` → [`product_template`](#product_template)); [`product_tag_product_product_rel`](25-iliski-tablolari.md#product_tag_product_product_rel) (`product_tag_id`, `product_product_id` → [`product_product`](#product_product))

## product_base_unit

Birim fiyat gösterimindeki birimler

> Odoo modeli `product.base.unit`, `product` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |

**Boş olamaz:** `name`

## product_value

Ürün maliyet değişiklikleri

> Odoo modeli `product.value`, `stock_account` modülüyle gelir.

> 19.0'da geldi. Elle verilen yeni maliyetleri ve hareket değeri düzeltmelerini tutar.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | Değeri düzeltilen stok hareketi |
| `product_id` | integer |  | Ürün varyantı |
| `date` | timestamp |  | Geçerlilik zamanı |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `value` | numeric |  | Yeni değer |
| `old_cost` | double precision |  | Eski birim maliyet |
| `new_cost` | double precision |  | Yeni birim maliyet |
| `old_value` | numeric |  | Eski stok değeri |
| `new_value` | numeric |  | Yeni stok değeri |
| `lot_id` | integer |  | Lot veya seri numarası |
| `quantity` | numeric |  | Miktar |
| `description` | varchar |  | Açıklama |
| `account_move_id` | integer |  | Bağlı muhasebe belgesi |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `date`, `user_id`, `value`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `product_id` | [`product_product`](#product_product) | `product_product.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `lot_id` | [`stock_lot`](09-stok.md#stock_lot) | `stock_lot.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## uom_uom

Ölçü birimleri

> Odoo modeli `uom.uom`, `uom` modülüyle gelir.

> 19.0'da birim kategorileri kalktı. Birimler `relative_uom_id` ile zincir kurar; `factor` kök birime göre karşılıktır. Çevrim: `miktar * a.factor / b.factor`.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `relative_factor` | numeric |  | Bağlı olduğu birimden kaç tane içerir (12 adet için 12) |
| `relative_uom_id` | integer |  | Bağlı olduğu birim |
| `factor` | numeric |  | Kök birimdeki karşılığı |
| `unece_code` | varchar |  | Elektronik faturada kullanılan birim kodu [`account_edi_ubl_cii` modülü] |
| `package_type_id` | integer |  | Paket türü [`stock` modülü] |
| `is_pos_groupable` | boolean |  | Kasada satırlar birleştirilsin mi? [`point_of_sale` modülü] |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `relative_factor`

**Açıklanmayan diğer sütunlar:** `timesheet_widget`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `relative_uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
| `package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | `stock_package_type.id` alanına eşit |

## barcode_nomenclature

Barkod kural kümeleri

> Odoo modeli `barcode.nomenclature`, `barcodes` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `upc_ean_conv` | varchar |  | UPC ile EAN arasında çevrim. Değerler: `none`, `ean2upc`, `upc2ean`, `always` |
| `is_gs1_nomenclature` | boolean |  | GS1 kuralları mı? [`barcodes_gs1_nomenclature` modülü] |
| `gs1_separator_fnc1` | varchar |  | GS1 ayırıcısı [`barcodes_gs1_nomenclature` modülü] |

**Boş olamaz:** `name`, `upc_ean_conv`

## barcode_rule

Barkod kuralları

> Odoo modeli `barcode.rule`, `barcodes` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `type` | varchar |  | Barkodun gösterdiği şey |
| `barcode_nomenclature_id` | integer |  | Kural kümesi |
| `encoding` | varchar |  | Barkod türü. Değerler: `any`, `ean13`, `ean8`, `upca`, `gs1-128` |
| `pattern` | varchar |  | Barkod kalıbı |
| `alias` | varchar |  | Yerine geçen barkod |
| `gs1_content_type` | varchar |  | GS1 içerik türü. Değerler: `date`, `measure`, `identifier`, `alpha` [`barcodes_gs1_nomenclature` modülü] |
| `associated_uom_id` | integer |  | Ölçü birimi [`barcodes_gs1_nomenclature` modülü] |
| `gs1_decimal_usage` | boolean |  | Barkoddaki sayının ondalığı var mı? [`barcodes_gs1_nomenclature` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `type`, `encoding`, `pattern`, `alias`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `barcode_nomenclature_id` | [`barcode_nomenclature`](#barcode_nomenclature) | `barcode_nomenclature.id` alanına eşit |
| `associated_uom_id` | [`uom_uom`](#uom_uom) | `uom_uom.id` alanına eşit |
