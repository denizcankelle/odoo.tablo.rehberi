# Çoktan Çoğa İlişki Tabloları Modülü

[← Ana sayfa](../README.md) · 68 tablo

Odoo'da Many2many alanlar tabloda sütun değildir; her biri yalnızca iki numara tutan ayrı bir tablodur. Bu tablolarda `id`, `create_date` gibi sistem alanları yoktur. Burada raporlarda en çok gerekenler var; diğerleri kendi tablosunun altındaki "Çoktan çoğa ilişki tabloları" satırında yazar.

| Tablo | Açıklama | Alan |
|---|---|---|
| [`sale_order_line_invoice_rel`](#sale_order_line_invoice_rel) | Satış sipariş satırı ile fatura satırı eşlemesi | 2 |
| [`account_move_line_account_tax_rel`](#account_move_line_account_tax_rel) | Fatura satırlarına uygulanan vergiler | 2 |
| [`account_tax_sale_order_line_rel`](#account_tax_sale_order_line_rel) | Satış sipariş satırlarındaki vergiler | 2 |
| [`account_tax_purchase_order_line_rel`](#account_tax_purchase_order_line_rel) | Satınalma sipariş satırlarındaki vergiler | 2 |
| [`account_tax_pos_order_line_rel`](#account_tax_pos_order_line_rel) | Kasa siparişi satırlarındaki vergiler | 2 |
| [`expense_tax`](#expense_tax) | Masraflardaki vergiler | 2 |
| [`account_tax_filiation_rel`](#account_tax_filiation_rel) | Grup vergi ile alt vergileri | 2 |
| [`product_taxes_rel`](#product_taxes_rel) | Ürünün satış vergileri | 2 |
| [`product_supplier_taxes_rel`](#product_supplier_taxes_rel) | Ürünün alış vergileri | 2 |
| [`account_account_tax_default_rel`](#account_account_tax_default_rel) | Hesabın varsayılan vergileri | 2 |
| [`account_account_account_tag`](#account_account_account_tag) | Hesapların etiketleri | 2 |
| [`account_account_tag_account_move_line_rel`](#account_account_tag_account_move_line_rel) | Muhasebe kalemlerinin vergi rapor etiketleri | 2 |
| [`account_account_tag_account_tax_repartition_line_rel`](#account_account_tag_account_tax_repartition_line_rel) | Vergi dağıtım satırlarının etiketleri | 2 |
| [`account_account_res_company_rel`](#account_account_res_company_rel) | Hesapların geçerli olduğu şirketler | 2 |
| [`account_fiscal_position_account_tax_rel`](#account_fiscal_position_account_tax_rel) | Mali konumlarda geçerli vergiler | 2 |
| [`account_move__account_payment`](#account_move__account_payment) | Belge ile ödeme eşlemesi; kapamanın kendisi `account_partial_reconcile` tablosundadır | 2 |
| [`account_payment_account_bank_statement_line_rel`](#account_payment_account_bank_statement_line_rel) | Banka hareketi ile ödeme eşlemesi | 2 |
| [`account_invoice_transaction_rel`](#account_invoice_transaction_rel) | Fatura ile çevrim içi ödeme işlemi | 2 |
| [`sale_order_transaction_rel`](#sale_order_transaction_rel) | Satış siparişi ile çevrim içi ödeme işlemi | 2 |
| [`account_move_purchase_order_rel`](#account_move_purchase_order_rel) | Satınalma siparişi ile alış faturası | 2 |
| [`purchase_order_stock_picking_rel`](#purchase_order_stock_picking_rel) | Satınalma siparişi ile teslim alma belgesi | 2 |
| [`sale_order_tag_rel`](#sale_order_tag_rel) | Satış siparişlerinin etiketleri | 2 |
| [`crm_tag_rel`](#crm_tag_rel) | Fırsatların etiketleri | 2 |
| [`res_partner_res_partner_category_rel`](#res_partner_res_partner_category_rel) | Kişilerin etiketleri | 2 |
| [`res_groups_users_rel`](#res_groups_users_rel) | Kullanıcıların yetki grupları | 2 |
| [`res_groups_implied_rel`](#res_groups_implied_rel) | Bir grubun kendiliğinden kapsadığı diğer gruplar | 2 |
| [`res_company_users_rel`](#res_company_users_rel) | Kullanıcının girebildiği şirketler | 2 |
| [`res_country_res_country_group_rel`](#res_country_res_country_group_rel) | Ülke gruplarının ülkeleri | 2 |
| [`product_variant_combination`](#product_variant_combination) | Varyantı oluşturan özellik değerleri | 2 |
| [`product_attribute_value_product_template_attribute_line_rel`](#product_attribute_value_product_template_attribute_line_rel) | Üründe seçilen özellik değerleri | 2 |
| [`product_tag_product_template_rel`](#product_tag_product_template_rel) | Ürün şablonlarının etiketleri | 2 |
| [`product_tag_product_product_rel`](#product_tag_product_product_rel) | Varyantlara eklenen etiketler | 2 |
| [`product_optional_rel`](#product_optional_rel) | Ürünle birlikte önerilen isteğe bağlı ürünler | 2 |
| [`product_accessory_rel`](#product_accessory_rel) | Mağazada önerilen aksesuarlar | 2 |
| [`product_alternative_rel`](#product_alternative_rel) | Mağazada önerilen benzer ürünler | 2 |
| [`product_public_category_product_template_rel`](#product_public_category_product_template_rel) | Ürünlerin mağaza kategorileri | 2 |
| [`pos_category_product_template_rel`](#pos_category_product_template_rel) | Ürünlerin kasa kategorileri | 2 |
| [`stock_move_move_rel`](#stock_move_move_rel) | Birbirini izleyen stok hareketleri (zincir) | 2 |
| [`stock_move_line_consume_rel`](#stock_move_line_consume_rel) | Tüketilen lot ile üretilen lot arasındaki bağ (izlenebilirlik) | 2 |
| [`stock_reference_move_rel`](#stock_reference_move_rel) | Stok referanslarının hareketleri | 2 |
| [`stock_reference_sale_rel`](#stock_reference_sale_rel) | Stok referanslarının satış siparişleri | 2 |
| [`stock_reference_purchase_rel`](#stock_reference_purchase_rel) | Stok referanslarının satınalma siparişleri | 2 |
| [`stock_reference_production_rel`](#stock_reference_production_rel) | Stok referanslarının üretim emirleri | 2 |
| [`stock_route_product`](#stock_route_product) | Ürünlerin stok rotaları | 2 |
| [`stock_route_categ`](#stock_route_categ) | Ürün kategorilerinin stok rotaları | 2 |
| [`stock_route_warehouse`](#stock_route_warehouse) | Depoların stok rotaları | 2 |
| [`stock_wh_resupply_table`](#stock_wh_resupply_table) | Birbirini ikmal eden depolar | 2 |
| [`stock_landed_cost_stock_picking_rel`](#stock_landed_cost_stock_picking_rel) | Ek maliyetin uygulandığı transferler | 2 |
| [`mrp_production_stock_lot_rel`](#mrp_production_stock_lot_rel) | Üretim emrinin ürettiği lot ve seri numaraları | 2 |
| [`mrp_production_group_rel`](#mrp_production_group_rel) | Birbirini doğuran üretim emri grupları | 2 |
| [`mrp_workorder_dependencies_rel`](#mrp_workorder_dependencies_rel) | Birbirini bekleyen iş emirleri | 2 |
| [`mrp_bom_line_product_template_attribute_value_rel`](#mrp_bom_line_product_template_attribute_value_rel) | Reçete satırının geçerli olduğu varyant değerleri | 2 |
| [`maintenance_request_res_users_rel`](#maintenance_request_res_users_rel) | Bakım isteğini yapacak teknisyenler | 2 |
| [`project_task_type_rel`](#project_task_type_rel) | Projelerde kullanılan görev aşamaları | 2 |
| [`project_tags_project_task_rel`](#project_tags_project_task_rel) | Görevlerin etiketleri | 2 |
| [`task_dependencies_rel`](#task_dependencies_rel) | Görevin beklediği diğer görevler | 2 |
| [`employee_category_rel`](#employee_category_rel) | Çalışanların etiketleri | 2 |
| [`employee_bank_account_rel`](#employee_bank_account_rel) | Çalışanların banka hesapları | 2 |
| [`hr_applicant_hr_applicant_category_rel`](#hr_applicant_hr_applicant_category_rel) | Başvuruların etiketleri | 2 |
| [`calendar_event_res_partner_rel`](#calendar_event_res_partner_rel) | Toplantıya çağrılan kişiler | 2 |
| [`message_attachment_rel`](#message_attachment_rel) | Mesajlara eklenen dosyalar | 2 |
| [`mail_message_res_partner_rel`](#mail_message_res_partner_rel) | Mesajın alıcıları | 2 |
| [`mail_mail_res_partner_rel`](#mail_mail_res_partner_rel) | Giden e-postanın alıcıları | 2 |
| [`pos_config_pos_payment_method_rel`](#pos_config_pos_payment_method_rel) | Kasada kullanılan ödeme yöntemleri | 2 |
| [`loyalty_rule_product_product_rel`](#loyalty_rule_product_product_rel) | Puan kuralının geçerli olduğu ürünler | 2 |
| [`event_event_event_tag_rel`](#event_event_event_tag_rel) | Etkinliklerin etiketleri | 2 |
| [`ir_act_server_group_rel`](#ir_act_server_group_rel) | Sunucu işlemini kullanabilen gruplar | 2 |
| [`ir_ui_menu_group_rel`](#ir_ui_menu_group_rel) | Menüyü görebilen gruplar | 2 |

## sale_order_line_invoice_rel

Satış sipariş satırı ile fatura satırı eşlemesi

> Odoo alanı: `account.move.line` modelinde `sale_line_ids`, `sale.order.line` modelinde `invoice_lines`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `invoice_line_id`, `order_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `invoice_line_id` | integer |  | `account_move_line` kaydının numarası |
| `order_line_id` | integer |  | `sale_order_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `invoice_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |
| `order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |

## account_move_line_account_tax_rel

Fatura satırlarına uygulanan vergiler

> Odoo alanı: `account.tax` modelinde `account_move_line_ids`, `account.move.line` modelinde `tax_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_tax_id`, `account_move_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |
| `account_move_line_id` | integer |  | `account_move_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |

## account_tax_sale_order_line_rel

Satış sipariş satırlarındaki vergiler

> Odoo alanı: `sale.order.line` modelinde `tax_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_line_id`, `account_tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_line_id` | integer |  | `sale_order_line` kaydının numarası |
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## account_tax_purchase_order_line_rel

Satınalma sipariş satırlarındaki vergiler

> Odoo alanı: `account.tax` modelinde `purchase_order_line_ids`, `purchase.order.line` modelinde `tax_ids`. `purchase` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_tax_id`, `purchase_order_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |
| `purchase_order_line_id` | integer |  | `purchase_order_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `purchase_order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |

## account_tax_pos_order_line_rel

Kasa siparişi satırlarındaki vergiler

> Odoo alanı: `account.tax` modelinde `pos_order_line_ids`, `pos.order.line` modelinde `tax_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_tax_id`, `pos_order_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |
| `pos_order_line_id` | integer |  | `pos_order_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | `pos_order_line.id` alanına eşit |

## expense_tax

Masraflardaki vergiler

> Odoo alanı: `account.tax` modelinde `hr_expense_ids`, `hr.expense` modelinde `tax_ids`. `hr_expense` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `tax_id`, `expense_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tax_id` | integer |  | `account_tax` kaydının numarası |
| `expense_id` | integer |  | `hr_expense` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | `hr_expense.id` alanına eşit |

## account_tax_filiation_rel

Grup vergi ile alt vergileri

> Odoo alanı: `account.tax` modelinde `children_tax_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `parent_tax`, `child_tax`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `parent_tax` | integer |  | `account_tax` kaydının numarası |
| `child_tax` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_tax` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `child_tax` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## product_taxes_rel

Ürünün satış vergileri

> Odoo alanı: `product.template` modelinde `taxes_id`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `prod_id`, `tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `prod_id` | integer |  | `product_template` kaydının numarası |
| `tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `prod_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## product_supplier_taxes_rel

Ürünün alış vergileri

> Odoo alanı: `product.template` modelinde `supplier_taxes_id`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `prod_id`, `tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `prod_id` | integer |  | `product_template` kaydının numarası |
| `tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `prod_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## account_account_tax_default_rel

Hesabın varsayılan vergileri

> Odoo alanı: `account.account` modelinde `tax_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_id`, `tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_id` | integer |  | `account_account` kaydının numarası |
| `tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## account_account_account_tag

Hesapların etiketleri

> Odoo alanı: `account.account` modelinde `tag_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_account_id`, `account_account_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_account_id` | integer |  | `account_account` kaydının numarası |
| `account_account_tag_id` | integer |  | `account_account_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | `account_account_tag.id` alanına eşit |

## account_account_tag_account_move_line_rel

Muhasebe kalemlerinin vergi rapor etiketleri

> Odoo alanı: `account.move.line` modelinde `tax_tag_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_move_line_id`, `account_account_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_move_line_id` | integer |  | `account_move_line` kaydının numarası |
| `account_account_tag_id` | integer |  | `account_account_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | `account_account_tag.id` alanına eşit |

## account_account_tag_account_tax_repartition_line_rel

Vergi dağıtım satırlarının etiketleri

> Odoo alanı: `account.tax.repartition.line` modelinde `tag_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_tax_repartition_line_id`, `account_account_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_tax_repartition_line_id` | integer |  | `account_tax_repartition_line` kaydının numarası |
| `account_account_tag_id` | integer |  | `account_account_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_tax_repartition_line_id` | [`account_tax_repartition_line`](02-muhasebe.md#account_tax_repartition_line) | `account_tax_repartition_line.id` alanına eşit |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | `account_account_tag.id` alanına eşit |

## account_account_res_company_rel

Hesapların geçerli olduğu şirketler

> Odoo alanı: `account.account` modelinde `company_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_account_id`, `res_company_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_account_id` | integer |  | `account_account` kaydının numarası |
| `res_company_id` | integer |  | `res_company` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_fiscal_position_account_tax_rel

Mali konumlarda geçerli vergiler

> Odoo alanı: `account.fiscal.position` modelinde `tax_ids`, `account.tax` modelinde `fiscal_position_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_fiscal_position_id`, `account_tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_fiscal_position_id` | integer |  | `account_fiscal_position` kaydının numarası |
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## account_move__account_payment

Belge ile ödeme eşlemesi; kapamanın kendisi `account_partial_reconcile` tablosundadır

> Odoo alanı: `account.move` modelinde `matched_payment_ids`, `account.payment` modelinde `invoice_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `invoice_id`, `payment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `invoice_id` | integer |  | `account_move` kaydının numarası |
| `payment_id` | integer |  | `account_payment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `invoice_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | `account_payment.id` alanına eşit |

## account_payment_account_bank_statement_line_rel

Banka hareketi ile ödeme eşlemesi

> Odoo alanı: `account.bank.statement.line` modelinde `payment_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_bank_statement_line_id`, `account_payment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_bank_statement_line_id` | integer |  | `account_bank_statement_line` kaydının numarası |
| `account_payment_id` | integer |  | `account_payment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_bank_statement_line_id` | [`account_bank_statement_line`](02-muhasebe.md#account_bank_statement_line) | `account_bank_statement_line.id` alanına eşit |
| `account_payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | `account_payment.id` alanına eşit |

## account_invoice_transaction_rel

Fatura ile çevrim içi ödeme işlemi

> Odoo alanı: `payment.transaction` modelinde `invoice_ids`, `account.move` modelinde `transaction_ids`. `account_payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `transaction_id`, `invoice_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `transaction_id` | integer |  | `payment_transaction` kaydının numarası |
| `invoice_id` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | `payment_transaction.id` alanına eşit |
| `invoice_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## sale_order_transaction_rel

Satış siparişi ile çevrim içi ödeme işlemi

> Odoo alanı: `payment.transaction` modelinde `sale_order_ids`, `sale.order` modelinde `transaction_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `transaction_id`, `sale_order_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `transaction_id` | integer |  | `payment_transaction` kaydının numarası |
| `sale_order_id` | integer |  | `sale_order` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | `payment_transaction.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |

## account_move_purchase_order_rel

Satınalma siparişi ile alış faturası

> Odoo alanı: `purchase.order` modelinde `invoice_ids`. `purchase` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `purchase_order_id`, `account_move_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `purchase_order_id` | integer |  | `purchase_order` kaydının numarası |
| `account_move_id` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `purchase_order_id` | [`purchase_order`](07-satinalma.md#purchase_order) | `purchase_order.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## purchase_order_stock_picking_rel

Satınalma siparişi ile teslim alma belgesi

> Odoo alanı: `purchase.order` modelinde `picking_ids`. `purchase_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `purchase_order_id`, `stock_picking_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `purchase_order_id` | integer |  | `purchase_order` kaydının numarası |
| `stock_picking_id` | integer |  | `stock_picking` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `purchase_order_id` | [`purchase_order`](07-satinalma.md#purchase_order) | `purchase_order.id` alanına eşit |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | `stock_picking.id` alanına eşit |

## sale_order_tag_rel

Satış siparişlerinin etiketleri

> Odoo alanı: `sale.order` modelinde `tag_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `order_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_id` | integer |  | `sale_order` kaydının numarası |
| `tag_id` | integer |  | `crm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `tag_id` | [`crm_tag`](05-satis.md#crm_tag) | `crm_tag.id` alanına eşit |

## crm_tag_rel

Fırsatların etiketleri

> Odoo alanı: `crm.lead` modelinde `tag_ids`. `crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `lead_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `lead_id` | integer |  | `crm_lead` kaydının numarası |
| `tag_id` | integer |  | `crm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `tag_id` | [`crm_tag`](05-satis.md#crm_tag) | `crm_tag.id` alanına eşit |

## res_partner_res_partner_category_rel

Kişilerin etiketleri

> Odoo alanı: `res.partner.category` modelinde `partner_ids`, `res.partner` modelinde `category_id`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `category_id`, `partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `category_id` | integer |  | `res_partner_category` kaydının numarası |
| `partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | `res_partner_category.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## res_groups_users_rel

Kullanıcıların yetki grupları

> Odoo alanı: `res.groups` modelinde `user_ids`, `res.users` modelinde `group_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gid`, `uid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gid` | integer |  | `res_groups` kaydının numarası |
| `uid` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## res_groups_implied_rel

Bir grubun kendiliğinden kapsadığı diğer gruplar

> Odoo alanı: `res.groups` modelinde `implied_ids`, `res.groups` modelinde `implied_by_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gid`, `hid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gid` | integer |  | `res_groups` kaydının numarası |
| `hid` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `hid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## res_company_users_rel

Kullanıcının girebildiği şirketler

> Odoo alanı: `res.company` modelinde `user_ids`, `res.users` modelinde `company_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `cid`, `user_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cid` | integer |  | `res_company` kaydının numarası |
| `user_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cid` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## res_country_res_country_group_rel

Ülke gruplarının ülkeleri

> Odoo alanı: `res.country` modelinde `country_group_ids`, `res.country.group` modelinde `country_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_country_id`, `res_country_group_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_country_id` | integer |  | `res_country` kaydının numarası |
| `res_country_group_id` | integer |  | `res_country_group` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | `res_country_group.id` alanına eşit |

## product_variant_combination

Varyantı oluşturan özellik değerleri

> Odoo alanı: `product.product` modelinde `product_template_attribute_value_ids`, `product.product` modelinde `product_template_variant_value_ids`, `product.template.attribute.value` modelinde `ptav_product_variant_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_product_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_product_id` | integer |  | `product_product` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_attribute_value_product_template_attribute_line_rel

Üründe seçilen özellik değerleri

> Odoo alanı: `product.attribute.value` modelinde `pav_attribute_line_ids`, `product.template.attribute.line` modelinde `value_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_attribute_value_id`, `product_template_attribute_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_attribute_value_id` | integer |  | `product_attribute_value` kaydının numarası |
| `product_template_attribute_line_id` | integer |  | `product_template_attribute_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_attribute_value_id` | [`product_attribute_value`](08-urun.md#product_attribute_value) | `product_attribute_value.id` alanına eşit |
| `product_template_attribute_line_id` | [`product_template_attribute_line`](08-urun.md#product_template_attribute_line) | `product_template_attribute_line.id` alanına eşit |

## product_tag_product_template_rel

Ürün şablonlarının etiketleri

> Odoo alanı: `product.template` modelinde `product_tag_ids`, `product.tag` modelinde `product_template_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `product_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `product_tag_id` | integer |  | `product_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |

## product_tag_product_product_rel

Varyantlara eklenen etiketler

> Odoo alanı: `product.product` modelinde `additional_product_tag_ids`, `product.tag` modelinde `product_product_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_product_id`, `product_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_product_id` | integer |  | `product_product` kaydının numarası |
| `product_tag_id` | integer |  | `product_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |

## product_optional_rel

Ürünle birlikte önerilen isteğe bağlı ürünler

> Odoo alanı: `product.template` modelinde `optional_product_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `src_id`, `dest_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `src_id` | integer |  | `product_template` kaydının numarası |
| `dest_id` | integer |  | `product_template` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `dest_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |

## product_accessory_rel

Mağazada önerilen aksesuarlar

> Odoo alanı: `product.template` modelinde `accessory_product_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `src_id`, `dest_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `src_id` | integer |  | `product_template` kaydının numarası |
| `dest_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `dest_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## product_alternative_rel

Mağazada önerilen benzer ürünler

> Odoo alanı: `product.template` modelinde `alternative_product_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `src_id`, `dest_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `src_id` | integer |  | `product_template` kaydının numarası |
| `dest_id` | integer |  | `product_template` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `dest_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |

## product_public_category_product_template_rel

Ürünlerin mağaza kategorileri

> Odoo alanı: `product.template` modelinde `public_categ_ids`, `product.public.category` modelinde `product_tmpl_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `product_public_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `product_public_category_id` | integer |  | `product_public_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | `product_public_category.id` alanına eşit |

## pos_category_product_template_rel

Ürünlerin kasa kategorileri

> Odoo alanı: `product.template` modelinde `pos_categ_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `pos_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `pos_category_id` | integer |  | `pos_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `pos_category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | `pos_category.id` alanına eşit |

## stock_move_move_rel

Birbirini izleyen stok hareketleri (zincir)

> Odoo alanı: `stock.move` modelinde `move_dest_ids`, `stock.move` modelinde `move_orig_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_orig_id`, `move_dest_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_orig_id` | integer |  | `stock_move` kaydının numarası |
| `move_dest_id` | integer |  | `stock_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_orig_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `move_dest_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |

## stock_move_line_consume_rel

Tüketilen lot ile üretilen lot arasındaki bağ (izlenebilirlik)

> Odoo alanı: `stock.move.line` modelinde `consume_line_ids`, `stock.move.line` modelinde `produce_line_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `consume_line_id`, `produce_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `consume_line_id` | integer |  | `stock_move_line` kaydının numarası |
| `produce_line_id` | integer |  | `stock_move_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `consume_line_id` | [`stock_move_line`](09-stok.md#stock_move_line) | `stock_move_line.id` alanına eşit |
| `produce_line_id` | [`stock_move_line`](09-stok.md#stock_move_line) | `stock_move_line.id` alanına eşit |

## stock_reference_move_rel

Stok referanslarının hareketleri

> Odoo alanı: `stock.move` modelinde `reference_ids`, `stock.reference` modelinde `move_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `reference_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `stock_move` kaydının numarası |
| `reference_id` | integer |  | `stock_reference` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |

## stock_reference_sale_rel

Stok referanslarının satış siparişleri

> Odoo alanı: `stock.reference` modelinde `sale_ids`, `sale.order` modelinde `stock_reference_ids`. `sale_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `reference_id`, `sale_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference_id` | integer |  | `stock_reference` kaydının numarası |
| `sale_id` | integer |  | `sale_order` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |
| `sale_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |

## stock_reference_purchase_rel

Stok referanslarının satınalma siparişleri

> Odoo alanı: `stock.reference` modelinde `purchase_ids`, `purchase.order` modelinde `reference_ids`. `purchase_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `reference_id`, `purchase_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference_id` | integer |  | `stock_reference` kaydının numarası |
| `purchase_id` | integer |  | `purchase_order` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |
| `purchase_id` | [`purchase_order`](07-satinalma.md#purchase_order) | `purchase_order.id` alanına eşit |

## stock_reference_production_rel

Stok referanslarının üretim emirleri

> Odoo alanı: `stock.reference` modelinde `production_ids`, `mrp.production` modelinde `reference_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `reference_id`, `production_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference_id` | integer |  | `stock_reference` kaydının numarası |
| `production_id` | integer |  | `mrp_production` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |

## stock_route_product

Ürünlerin stok rotaları

> Odoo alanı: `product.template` modelinde `route_ids`, `stock.route` modelinde `product_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_id`, `route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | `product_template` kaydının numarası |
| `route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## stock_route_categ

Ürün kategorilerinin stok rotaları

> Odoo alanı: `product.category` modelinde `route_ids`, `stock.route` modelinde `categ_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `categ_id`, `route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `categ_id` | integer |  | `product_category` kaydının numarası |
| `route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `categ_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## stock_route_warehouse

Depoların stok rotaları

> Odoo alanı: `stock.route` modelinde `warehouse_ids`, `stock.warehouse` modelinde `route_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `route_id`, `warehouse_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `route_id` | integer |  | `stock_route` kaydının numarası |
| `warehouse_id` | integer |  | `stock_warehouse` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |

## stock_wh_resupply_table

Birbirini ikmal eden depolar

> Odoo alanı: `stock.warehouse` modelinde `resupply_wh_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `supplied_wh_id`, `supplier_wh_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `supplied_wh_id` | integer |  | `stock_warehouse` kaydının numarası |
| `supplier_wh_id` | integer |  | `stock_warehouse` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `supplied_wh_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `supplier_wh_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |

## stock_landed_cost_stock_picking_rel

Ek maliyetin uygulandığı transferler

> Odoo alanı: `stock.landed.cost` modelinde `picking_ids`. `stock_landed_costs` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_landed_cost_id`, `stock_picking_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_landed_cost_id` | integer |  | `stock_landed_cost` kaydının numarası |
| `stock_picking_id` | integer |  | `stock_picking` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_landed_cost_id` | [`stock_landed_cost`](09-stok.md#stock_landed_cost) | `stock_landed_cost.id` alanına eşit |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | `stock_picking.id` alanına eşit |

## mrp_production_stock_lot_rel

Üretim emrinin ürettiği lot ve seri numaraları

> Odoo alanı: `mrp.production` modelinde `lot_producing_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_production_id`, `stock_lot_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_production_id` | integer |  | `mrp_production` kaydının numarası |
| `stock_lot_id` | integer |  | `stock_lot` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | `stock_lot.id` alanına eşit |

## mrp_production_group_rel

Birbirini doğuran üretim emri grupları

> Odoo alanı: `mrp.production.group` modelinde `child_ids`, `mrp.production.group` modelinde `parent_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `parent_group_id`, `child_group_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `parent_group_id` | integer |  | `mrp_production_group` kaydının numarası |
| `child_group_id` | integer |  | `mrp_production_group` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | `mrp_production_group.id` alanına eşit |
| `child_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | `mrp_production_group.id` alanına eşit |

## mrp_workorder_dependencies_rel

Birbirini bekleyen iş emirleri

> Odoo alanı: `mrp.workorder` modelinde `blocked_by_workorder_ids`, `mrp.workorder` modelinde `needed_by_workorder_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `workorder_id`, `blocked_by_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `workorder_id` | integer |  | `mrp_workorder` kaydının numarası |
| `blocked_by_id` | integer |  | `mrp_workorder` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `blocked_by_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |

## mrp_bom_line_product_template_attribute_value_rel

Reçete satırının geçerli olduğu varyant değerleri

> Odoo alanı: `mrp.bom.line` modelinde `bom_product_template_attribute_value_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_bom_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_bom_line_id` | integer |  | `mrp_bom_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_bom_line_id` | [`mrp_bom_line`](10-uretim.md#mrp_bom_line) | `mrp_bom_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## maintenance_request_res_users_rel

Bakım isteğini yapacak teknisyenler

> Odoo alanı: `maintenance.request` modelinde `user_ids`. `maintenance` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `maintenance_request_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `maintenance_request_id` | integer |  | `maintenance_request` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `maintenance_request_id` | [`maintenance_request`](11-onarim-bakim.md#maintenance_request) | `maintenance_request.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## project_task_type_rel

Projelerde kullanılan görev aşamaları

> Odoo alanı: `project.project` modelinde `type_ids`, `project.task.type` modelinde `project_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `project_id`, `type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `project_id` | integer |  | `project_project` kaydının numarası |
| `type_id` | integer |  | `project_task_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `type_id` | [`project_task_type`](13-proje.md#project_task_type) | `project_task_type.id` alanına eşit |

## project_tags_project_task_rel

Görevlerin etiketleri

> Odoo alanı: `project.task` modelinde `tag_ids`, `project.tags` modelinde `task_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `project_task_id`, `project_tags_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `project_task_id` | integer |  | `project_task` kaydının numarası |
| `project_tags_id` | integer |  | `project_tags` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `project_tags_id` | [`project_tags`](13-proje.md#project_tags) | `project_tags.id` alanına eşit |

## task_dependencies_rel

Görevin beklediği diğer görevler

> Odoo alanı: `project.task` modelinde `depend_on_ids`, `project.task` modelinde `dependent_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `task_id`, `depends_on_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `task_id` | integer |  | `project_task` kaydının numarası |
| `depends_on_id` | integer |  | `project_task` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `depends_on_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |

## employee_category_rel

Çalışanların etiketleri

> Odoo alanı: `hr.employee` modelinde `category_ids`, `hr.employee.category` modelinde `employee_ids`. `hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `employee_id`, `category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | `hr_employee` kaydının numarası |
| `category_id` | integer |  | `hr_employee_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `category_id` | [`hr_employee_category`](14-calisan.md#hr_employee_category) | `hr_employee_category.id` alanına eşit |

## employee_bank_account_rel

Çalışanların banka hesapları

> Odoo alanı: `hr.employee` modelinde `bank_account_ids`. `hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `employee_id`, `bank_account_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | `hr_employee` kaydının numarası |
| `bank_account_id` | integer |  | `res_partner_bank` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `bank_account_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |

## hr_applicant_hr_applicant_category_rel

Başvuruların etiketleri

> Odoo alanı: `hr.applicant` modelinde `categ_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_applicant_id`, `hr_applicant_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_applicant_id` | integer |  | `hr_applicant` kaydının numarası |
| `hr_applicant_category_id` | integer |  | `hr_applicant_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |
| `hr_applicant_category_id` | [`hr_applicant_category`](16-ise-alim-yetkinlik.md#hr_applicant_category) | `hr_applicant_category.id` alanına eşit |

## calendar_event_res_partner_rel

Toplantıya çağrılan kişiler

> Odoo alanı: `res.partner` modelinde `meeting_ids`, `calendar.event` modelinde `partner_ids`. `calendar` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_partner_id`, `calendar_event_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |
| `calendar_event_id` | integer |  | `calendar_event` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | `calendar_event.id` alanına eşit |

## message_attachment_rel

Mesajlara eklenen dosyalar

> Odoo alanı: `mail.message` modelinde `attachment_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `message_id`, `attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `message_id` | integer |  | `mail_message` kaydının numarası |
| `attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | `mail_message.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## mail_message_res_partner_rel

Mesajın alıcıları

> Odoo alanı: `mail.message` modelinde `partner_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_message_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_message_id` | integer |  | `mail_message` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | `mail_message.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## mail_mail_res_partner_rel

Giden e-postanın alıcıları

> Odoo alanı: `mail.mail` modelinde `recipient_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_mail_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_mail_id` | integer |  | `mail_mail` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_mail_id` | [`mail_mail`](21-mesajlasma.md#mail_mail) | `mail_mail.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## pos_config_pos_payment_method_rel

Kasada kullanılan ödeme yöntemleri

> Odoo alanı: `pos.config` modelinde `payment_method_ids`, `pos.payment.method` modelinde `config_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `pos_payment_method_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `pos_payment_method_id` | integer |  | `pos_payment_method` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | `pos_payment_method.id` alanına eşit |

## loyalty_rule_product_product_rel

Puan kuralının geçerli olduğu ürünler

> Odoo alanı: `loyalty.rule` modelinde `product_ids`. `loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `loyalty_rule_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loyalty_rule_id` | integer |  | `loyalty_rule` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loyalty_rule_id` | [`loyalty_rule`](19-sadakat.md#loyalty_rule) | `loyalty_rule.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## event_event_event_tag_rel

Etkinliklerin etiketleri

> Odoo alanı: `event.event` modelinde `tag_ids`. `event` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_event_id`, `event_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_event_id` | integer |  | `event_event` kaydının numarası |
| `event_tag_id` | integer |  | `event_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `event_tag_id` | [`event_tag`](22-etkinlik.md#event_tag) | `event_tag.id` alanına eşit |

## ir_act_server_group_rel

Sunucu işlemini kullanabilen gruplar

> Odoo alanı: `ir.actions.server` modelinde `group_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `act_id`, `gid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `act_id` | integer |  | `ir_act_server` kaydının numarası |
| `gid` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `act_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | `ir_act_server.id` alanına eşit |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## ir_ui_menu_group_rel

Menüyü görebilen gruplar

> Odoo alanı: `ir.ui.menu` modelinde `group_ids`, `res.groups` modelinde `menu_access`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `menu_id`, `gid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `menu_id` | integer |  | `ir_ui_menu` kaydının numarası |
| `gid` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `menu_id` | [`ir_ui_menu`](24-sistem.md#ir_ui_menu) | `ir_ui_menu.id` alanına eşit |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
