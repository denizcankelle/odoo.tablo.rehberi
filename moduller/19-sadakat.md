# Kupon ve Sadakat Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`loyalty_program`](#loyalty_program) | Kupon, promosyon, hediye kartı ve sadakat programları | 20 |
| [`loyalty_card`](#loyalty_card) | Müşterilerin kart ve kuponları | 8 |
| [`loyalty_history`](#loyalty_history) | Kart puan hareketleri | 9 |
| [`loyalty_reward`](#loyalty_reward) | Program ödülleri | 18 |
| [`loyalty_rule`](#loyalty_rule) | Puan kazanma kuralları | 16 |
| [`loyalty_mail`](#loyalty_mail) | Program e-postalarının gönderim zamanları | 6 |

## loyalty_program

Kupon, promosyon, hediye kartı ve sadakat programları

> Odoo modeli `loyalty.program`, `loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `program_type` | varchar |  | Tür (coupons: Kupon, gift_card: Hediye kartı, loyalty: Sadakat kartı, promotion: Promosyon, ewallet: Elektronik cüzdan, promo_code: İndirim kodu, buy_x_get_y: X al Y kazan, next_order_coupons: Sonraki sipariş kuponu) |
| `trigger` | varchar |  | Uygulanma (auto: Kendiliğinden, with_code: Kodla) |
| `applies_on` | varchar |  | Geçerli olduğu sipariş (current: Bu sipariş, future: Sonraki siparişler, both: İkisi) |
| `limit_usage` | boolean |  | Kullanım sayısı sınırlı mı? |
| `max_usage` | integer |  | En çok kullanım sayısı |
| `once_per_user` | boolean |  | Müşteri başına bir kez mi? |
| `expire_after` | integer |  | Geçerlilik süresi |
| `portal_visible` | boolean |  | Portalda gösterilsin mi? |
| `portal_point_name` | jsonb |  | Puanın portalda görünen adı [çevrilebilir] |
| `pos_ok` | boolean |  | Kasada geçerli mi? [`pos_loyalty` modülü] |
| `ecommerce_ok` | boolean |  | Web sitesinde geçerli mi? [`website_sale_loyalty` modülü] |
| `sale_ok` | boolean |  | Satış siparişinde geçerli mi? [`sale_loyalty` modülü] |
| `currency_id` | integer |  | Para birimi |
| `date_from` | date |  | Başlangıç tarihi |
| `date_to` | date |  | Bitiş tarihi |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale_loyalty` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `program_type`, `applies_on`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`loyalty_program_product_pricelist_rel`](25-iliski-tablolari.md#loyalty_program_product_pricelist_rel) (`loyalty_program_id`, `product_pricelist_id` → [`product_pricelist`](08-urun.md#product_pricelist)); [`loyalty_program_res_partner_rel`](25-iliski-tablolari.md#loyalty_program_res_partner_rel) (`loyalty_program_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`loyalty_program_pos_config_rel`](25-iliski-tablolari.md#loyalty_program_pos_config_rel) (`loyalty_program_id`, `pos_config_id` → [`pos_config`](17-satis-noktasi.md#pos_config))

## loyalty_card

Müşterilerin kart ve kuponları

> Odoo modeli `loyalty.card`, `loyalty` modülüyle gelir.

> 20.0'da kalan puan sütun değildir; `loyalty_history` tablosunda `SUM(issued - used)` ile bulunur. 19.0 ve öncesinde `points` sütunu vardı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `code` | varchar |  | Kart veya kupon kodu |
| `order_id` | integer |  | Kuponu oluşturan sipariş [`sale_loyalty` modülü] |
| `partner_id` | integer |  | Müşteri; genel kuponlarda boş |
| `source_pos_order_id` | integer |  | Kuponu oluşturan kasa siparişi [`pos_loyalty` modülü] |
| `program_id` | integer |  | Sadakat programı |
| `expiration_date` | date |  | Son kullanma veya geçerlilik bitiş tarihi |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `code`, `program_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `source_pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |
| `program_id` | [`loyalty_program`](#loyalty_program) | `loyalty_program.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## loyalty_history

Kart puan hareketleri

> Odoo modeli `loyalty.history`, `loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_id` | integer |  | İşlemi yapan belgenin numarası |
| `issued` | double precision |  | Kazanılan puan |
| `used` | double precision |  | Harcanan puan |
| `points_changed_date` | timestamp |  | İşlem zamanı |
| `order_model` | varchar |  | İşlemi yapan belgenin modeli |
| `linked_loyalty_history_id` | integer |  | Bağlı puan hareketi |
| `card_id` | integer |  | Sadakat kartı veya kupon |
| `description` | text |  | Açıklama |
| `expiration_date` | date |  | Son kullanma veya geçerlilik bitiş tarihi |

**Boş olamaz:** `points_changed_date`, `card_id`, `description`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `linked_loyalty_history_id` | [`loyalty_history`](#loyalty_history) | `loyalty_history.id` alanına eşit |
| `card_id` | [`loyalty_card`](#loyalty_card) | `loyalty_card.id` alanına eşit |

## loyalty_reward

Program ödülleri

> Odoo modeli `loyalty.reward`, `loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reward_type` | varchar |  | Ödül türü (product: Bedava ürün, discount: İndirim, shipping: Bedava kargo) |
| `discount` | double precision |  | İndirim değeri |
| `discount_mode` | varchar |  | İndirimin birimi |
| `discount_applicability` | varchar |  | İndirimin uygulandığı yer (order: Sipariş, cheapest: En ucuz ürün, specific: Seçili ürünler) |
| `discount_product_domain` | varchar |  | İndirimli ürünleri seçen süzgeç |
| `discount_product_category_id` | integer |  | İndirimli ürün kategorisi |
| `discount_product_tag_id` | integer |  | İndirimli ürün etiketi |
| `discount_max_amount` | numeric |  | En yüksek indirim tutarı |
| `discount_line_product_id` | integer |  | Siparişe eklenen indirim ürünü |
| `reward_product_id` | integer |  | Verilen ürün |
| `reward_product_tag_id` | integer |  | Verilen ürünlerin etiketi |
| `reward_product_qty` | integer |  | Verilen miktar |
| `required_points` | double precision |  | Gereken puan |
| `clear_wallet` | boolean |  | Bütün puanlar silinsin mi? |
| `program_id` | integer |  | Sadakat programı |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `reward_type`, `discount_mode`, `program_id`, `description`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discount_product_category_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `discount_product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |
| `discount_line_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `reward_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `reward_product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |
| `program_id` | [`loyalty_program`](#loyalty_program) | `loyalty_program.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`loyalty_reward_product_product_rel`](25-iliski-tablolari.md#loyalty_reward_product_product_rel) (`loyalty_reward_id`, `product_product_id` → [`product_product`](08-urun.md#product_product))

## loyalty_rule

Puan kazanma kuralları

> Odoo modeli `loyalty.rule`, `loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `code` | varchar |  | İndirim kodu |
| `product_domain` | varchar |  | Geçerli ürünleri seçen süzgeç |
| `product_category_id` | integer |  | Geçerli ürün kategorisi |
| `product_tag_id` | integer |  | Geçerli ürün etiketi |
| `reward_point_amount` | double precision |  | Kazandırdığı puan |
| `reward_point_split` | boolean |  | Birim başına ayrı kupon mu? |
| `reward_point_mode` | varchar |  | Puanın hesaplandığı birim |
| `minimum_qty` | integer |  | En az miktar |
| `minimum_amount` | numeric |  | En az tutar |
| `minimum_amount_tax_mode` | varchar |  | En az tutarın vergisi (incl: Dahil, excl: Hariç) |
| `mode` | varchar |  | Uygulanma (auto: Kendiliğinden, with_code: Kodla) |
| `promo_barcode` | varchar |  | İndirim kodunun barkodu [`pos_loyalty` modülü] |
| `program_id` | integer |  | Sadakat programı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale_loyalty` modülü] |

**Boş olamaz:** `reward_point_mode`, `minimum_amount_tax_mode`, `program_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_category_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |
| `program_id` | [`loyalty_program`](#loyalty_program) | `loyalty_program.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`loyalty_rule_product_product_rel`](25-iliski-tablolari.md#loyalty_rule_product_product_rel) (`loyalty_rule_id`, `product_product_id` → [`product_product`](08-urun.md#product_product))

## loyalty_mail

Program e-postalarının gönderim zamanları

> Odoo modeli `loyalty.mail`, `loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `trigger` | varchar |  | Gönderim zamanı (create: Oluşunca, points_reach: Puana ulaşınca) |
| `points` | double precision |  | Ulaşılması gereken puan |
| `pos_report_print_id` | integer |  | Kasada yazdırılacak rapor [`pos_loyalty` modülü] |
| `program_id` | integer |  | Sadakat programı |
| `mail_template_id` | integer |  | E-posta şablonu |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `trigger`, `program_id`, `mail_template_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_report_print_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `program_id` | [`loyalty_program`](#loyalty_program) | `loyalty_program.id` alanına eşit |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
