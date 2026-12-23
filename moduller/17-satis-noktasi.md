# Satış Noktası (POS) Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`pos_order`](#pos_order) | Kasa siparişleri (fişler) | 54 |
| [`pos_order_line`](#pos_order_line) | Kasa siparişi satırları | 35 |
| [`pos_payment`](#pos_payment) | Kasa ödemeleri | 27 |
| [`pos_payment_method`](#pos_payment_method) | Kasa ödeme yöntemleri | 12 |
| [`pos_session`](#pos_session) | Kasa oturumları (açılış ve kapanış) | 12 |
| [`pos_config`](#pos_config) | Satış noktaları (kasa tanımları) | 100 |
| [`pos_category`](#pos_category) | Kasa ürün kategorileri | 10 |
| [`pos_bill`](#pos_bill) | Banknot ve madeni para listesi | 2 |
| [`pos_printer`](#pos_printer) | Mutfak ve fiş yazıcıları | 9 |
| [`pos_note`](#pos_note) | Hazır kasa notları | 3 |
| [`pos_preset`](#pos_preset) | Hazır sipariş türleri (masada, paket, teslimat) | 33 |
| [`pos_prep_order`](#pos_prep_order) | Mutfağa gönderilen siparişler | 2 |
| [`pos_prep_line`](#pos_prep_line) | Mutfağa gönderilen sipariş satırları | 7 |
| [`pos_snooze`](#pos_snooze) | Kasada geçici olarak satışa kapatılan ürünler | 5 |
| [`pos_pack_operation_lot`](#pos_pack_operation_lot) | Kasa satırlarının lot ve seri numaraları | 2 |
| [`pos_course`](#pos_course) | Servis sıraları (çorba, ana yemek gibi) | 2 |
| [`restaurant_floor`](#restaurant_floor) | Restoran salonları | 4 |
| [`restaurant_table`](#restaurant_table) | Restoran masaları | 8 |
| [`restaurant_order_course`](#restaurant_order_course) | Siparişteki servis sıraları | 7 |
| [`pos_self_order_custom_link`](#pos_self_order_custom_link) | Kendi siparişi ekranındaki özel bağlantılar | 5 |

## pos_order

Kasa siparişleri (fişler)

> Odoo modeli `pos.order`, `point_of_sale` modülüyle gelir.

> İadeler ayrı bir sipariştir ve tutarları eksidir. Satış siparişlerinden (`sale_order`) ayrı tutulur. 20.0'da oturum kapanınca kasa satışları `account_move` tablosuna satış faturası türünde yazılır; fatura cirosuna kasa toplamını ayrıca eklemeyin.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Sipariş adı |
| `partner_id` | integer |  | Müşteri |
| `employee_id` | integer |  | Satışı yapan çalışan [`pos_hr` modülü] |
| `date_order` | timestamp |  | Sipariş zamanı (UTC) |
| `state` | varchar |  | Durum (draft: Yeni, cancel: İptal, paid: Ödendi, done: Muhasebeleşti) |
| `user_id` | integer |  | Satışı yapan kullanıcı |
| `amount_total` | numeric |  | Vergi dahil tutar |
| `amount_tax` | numeric |  | Vergi tutarı |
| `amount_paid` | numeric |  | Ödenen tutar |
| `amount_return` | numeric |  | Para üstü |
| `amount_difference` | numeric |  | Fark |
| `is_refund` | boolean |  | İade mi? |
| `account_move` | integer |  | Kesilen fatura |
| `pos_reference` | varchar |  | Fiş numarası |
| `tracking_number` | varchar |  | Kısa sipariş numarası |
| `session_id` | integer |  | Kasa oturumu |
| `config_id` | integer |  | Satış noktası |
| `sale_journal` | integer |  | Satış yevmiyesi |
| `to_invoice` | boolean |  | Fatura istendi mi? |
| `general_customer_note` | text |  | Müşteri notu |
| `internal_note` | text |  | İç not |
| `nb_print` | integer |  | Yazdırma sayısı |
| `is_tipped` | boolean |  | Bahşiş var mı? |
| `tip_amount` | numeric |  | Bahşiş tutarı |
| `preset_id` | integer |  | Sipariş türü (paket, masa gibi) |
| `preset_time` | timestamp |  | Teslim saati |
| `floating_order_name` | varchar |  | Siparişe verilen ad |
| `table_id` | integer |  | Masa [`pos_restaurant` modülü] |
| `customer_count` | integer |  | Kişi sayısı [`pos_restaurant` modülü] |
| `cashier` | varchar |  | Kasiyerin adı [`pos_hr` modülü] |
| `shipping_date` | date |  | Gönderim tarihi [`pos_stock` modülü] |
| `source` | varchar |  | Siparişin geldiği yer (pos: Kasa, mobile: Müşterinin telefonu, kiosk: Kiosk) |
| `currency_rate` | numeric |  | Kur |
| `ticket_code` | varchar |  | Fişten fatura istemek için kod |
| `crm_team_id` | integer |  | Satış ekibi [`pos_sale` modülü] |
| `print_history` | jsonb |  | Mutfağa yazdırılanların geçmişi |
| `has_deleted_line` | boolean |  | Silinen satırı var mı? |
| `defer_invoice_pdf` | boolean |  | Fatura PDF'i sonra mı üretilsin? |
| `applied_codes` | jsonb |  | Uygulanan indirim kodları [`pos_loyalty` modülü] |
| `active_rewards` | jsonb |  | Uygulanan ödüller [`pos_loyalty` modülü] |
| `active_payment_programs` | jsonb |  | Ödemede kullanılan hediye kartı veya cüzdan programları [`pos_loyalty` modülü] |
| `disabled_program_ids` | jsonb |  | Kasiyerin kapattığı programlar [`pos_loyalty` modülü] |
| `next_online_payment_amount` | numeric |  | Çevrim içi ödenecek sonraki tutar [`pos_online_payment` modülü] |
| `table_stand_number` | varchar |  | Müşteriye verilen masa numaratörü [`pos_self_order` modülü] |
| `self_ordering_table_id` | integer |  | Kendi siparişinin verildiği masa [`pos_self_order` modülü] |
| `use_self_order_online_payment` | boolean |  | Kendi siparişi çevrim içi ödenecek mi? [`pos_online_payment_self_order` modülü] |
| `pricelist_id` | integer |  | Fiyat listesi |
| `sequence_number` | integer |  | Numaranın sayı bölümü |
| `fiscal_position_id` | integer |  | Vergi ve hesap eşleme kuralı (mali konum) |
| `uuid` | varchar |  | Benzersiz kimlik |
| `email` | varchar |  | E-posta adresi |
| `mobile` | varchar |  | Cep telefonu |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `amount_total`, `amount_tax`, `amount_paid`, `amount_return`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `account_move` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `session_id` | [`pos_session`](#pos_session) | `pos_session.id` alanına eşit |
| `config_id` | [`pos_config`](#pos_config) | `pos_config.id` alanına eşit |
| `sale_journal` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `preset_id` | [`pos_preset`](#pos_preset) | `pos_preset.id` alanına eşit |
| `table_id` | [`restaurant_table`](#restaurant_table) | `restaurant_table.id` alanına eşit |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `self_ordering_table_id` | [`restaurant_table`](#restaurant_table) | `restaurant_table.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`stock_reference_pos_order_rel`](25-iliski-tablolari.md#stock_reference_pos_order_rel) (`pos_order_id`, `reference_id` → [`stock_reference`](09-stok.md#stock_reference))

## pos_order_line

Kasa siparişi satırları

> Odoo modeli `pos.order.line`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Satır numarası |
| `order_id` | integer |  | Kasa siparişi |
| `product_id` | integer |  | Ürün |
| `qty` | numeric |  | Miktar; iadede eksi |
| `price_unit` | numeric |  | Birim fiyat |
| `price_subtotal` | numeric |  | Vergi hariç tutar (iskontolu) |
| `price_subtotal_incl` | numeric |  | Vergi dahil tutar (iskontolu) |
| `price_type` | varchar |  | Fiyatın kaynağı (original: Liste, manual: Elle, automatic: Otomatik) |
| `discount` | numeric |  | İskonto yüzdesi |
| `total_cost` | double precision |  | Toplam maliyet |
| `is_total_cost_computed` | boolean |  | Maliyet hesaplandı mı? |
| `full_product_name` | varchar |  | Fişte yazan ürün adı |
| `customer_note` | varchar |  | Müşteri notu |
| `note` | varchar |  | İç not |
| `notice` | varchar |  | İskonto açıklaması |
| `refunded_orderline_id` | integer |  | İade edilen satır |
| `is_edited` | boolean |  | Değiştirildi mi? |
| `is_reward_line` | boolean |  | Ödül satırı mı? [`pos_loyalty` modülü] |
| `sale_order_origin_id` | integer |  | Bağlı satış siparişi [`pos_sale` modülü] |
| `sale_order_line_id` | integer |  | Bağlı satış sipariş satırı [`pos_sale` modülü] |
| `gift_card_vals` | jsonb |  | Satılan hediye kartının bilgileri [`pos_loyalty` modülü] |
| `combo_id` | integer |  | Kombo grubu [`pos_self_order` modülü] |
| `down_payment_details` | text |  | Avansın ayrıntıları [`pos_sale` modülü] |
| `price_extra` | double precision |  | Ek fiyat |
| `uuid` | varchar |  | Benzersiz kimlik |
| `combo_parent_id` | integer |  | Bağlı olduğu ana kombo satırı |
| `combo_item_id` | integer |  | Seçilen kombo ürün |
| `extra_tax_data` | jsonb |  | Vergi hesabında kullanılan ek veriler |
| `event_ticket_id` | integer |  | Etkinlik bileti [`pos_event` modülü] |
| `reward_id` | integer |  | Uygulanan ödül [`pos_loyalty` modülü] |
| `card_id` | integer |  | Sadakat kartı veya kupon [`pos_loyalty` modülü] |
| `points_cost` | double precision |  | Harcanan puan [`pos_loyalty` modülü] |
| `course_id` | integer |  | Servis sırası [`pos_restaurant` modülü] |
| `qty_delivered` | double precision |  | Teslim edilen miktar [`pos_sale` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `order_id`, `product_id`, `price_subtotal`, `price_subtotal_incl`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`pos_order`](#pos_order) | `pos_order.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `refunded_orderline_id` | [`pos_order_line`](#pos_order_line) | `pos_order_line.id` alanına eşit |
| `sale_order_origin_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `combo_id` | [`product_combo`](08-urun.md#product_combo) | `product_combo.id` alanına eşit |
| `combo_parent_id` | [`pos_order_line`](#pos_order_line) | `pos_order_line.id` alanına eşit |
| `combo_item_id` | [`product_combo_item`](08-urun.md#product_combo_item) | `product_combo_item.id` alanına eşit |
| `event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | `event_event_ticket.id` alanına eşit |
| `reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | `loyalty_reward.id` alanına eşit |
| `card_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | `loyalty_card.id` alanına eşit |
| `course_id` | [`restaurant_order_course`](#restaurant_order_course) | `restaurant_order_course.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_tax_pos_order_line_rel`](25-iliski-tablolari.md#account_tax_pos_order_line_rel) (`pos_order_line_id`, `account_tax_id` → [`account_tax`](02-muhasebe.md#account_tax)); [`pos_order_line_product_template_attribute_value_rel`](25-iliski-tablolari.md#pos_order_line_product_template_attribute_value_rel) (`pos_order_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## pos_payment

Kasa ödemeleri

> Odoo modeli `pos.payment`, `point_of_sale` modülüyle gelir.

> Para üstü, `is_change` işaretli eksi tutarlı ayrı bir satırdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Etiket |
| `employee_id` | integer |  | Çalışan [`pos_hr` modülü] |
| `pos_order_id` | integer |  | Kasa siparişi |
| `amount` | numeric |  | Tutar |
| `payment_method_id` | integer |  | Ödeme yöntemi |
| `payment_date` | timestamp |  | Ödeme zamanı |
| `is_change` | boolean |  | Para üstü mü? |
| `card_type` | varchar |  | Kart türü |
| `card_brand` | varchar |  | Kart markası |
| `card_no` | varchar |  | Kartın son dört hanesi |
| `cardholder_name` | varchar |  | Kart sahibi |
| `payment_ref_no` | varchar |  | Ödeme referans numarası |
| `payment_method_authcode` | varchar |  | Onay kodu |
| `payment_method_issuer_bank` | varchar |  | Kartın bankası |
| `payment_status` | varchar |  | Ödeme cihazından gelen durum |
| `ticket` | varchar |  | Ödeme cihazı fişi |
| `transaction_id` | varchar |  | Ödeme cihazı işlem numarası |
| `account_move_id` | integer |  | Muhasebe fişi |
| `session_id` | integer |  | Kasa oturumu |
| `payment_method_payment_mode` | varchar |  | Ödeme cihazındaki yöntem |
| `online_account_payment_id` | integer |  | Çevrim içi ödemenin muhasebe kaydı [`pos_online_payment` modülü] |
| `amount_currency` | numeric |  | İşlem para biriminde tutar |
| `foreign_currency_id` | integer |  | İşlemin kendi para birimi |
| `currency_rate` | double precision |  | Belge tarihindeki kur |
| `uuid` | varchar |  | Benzersiz kimlik |
| `qr_code` | varchar |  | QR kod |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `pos_order_id`, `amount`, `payment_method_id`, `payment_date`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `pos_order_id` | [`pos_order`](#pos_order) | `pos_order.id` alanına eşit |
| `payment_method_id` | [`pos_payment_method`](#pos_payment_method) | `pos_payment_method.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `session_id` | [`pos_session`](#pos_session) | `pos_session.id` alanına eşit |
| `online_account_payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | `account_payment.id` alanına eşit |
| `foreign_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## pos_payment_method

Kasa ödeme yöntemleri

> Odoo modeli `pos.payment.method`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `type` | varchar |  | Tür (cash: Nakit, bank: Banka, pay_later: Müşteri hesabı, online: Çevrim içi) |
| `journal_id` | integer |  | Yevmiye |
| `receivable_account_id` | integer |  | Ara hesap |
| `outstanding_account_id` | integer |  | Bankaya geçene kadar beklediği hesap |
| `account_bank_statement_id` | integer |  | Kasa ekstresi |
| `payment_method_type` | varchar |  | Bağlantı (none: Yok, terminal: Ödeme cihazı, external_qr: Hızlı QR, cash_machine: Para makinesi, bank_qr_code: Banka QR kodu) |
| `payment_provider` | varchar |  | Ödeme cihazı sağlayıcısı |
| `qr_code_method` | varchar |  | QR kod yöntemi |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `type`, `payment_method_type`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `receivable_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `outstanding_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `account_bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | `account_bank_statement.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`pos_config_pos_payment_method_rel`](25-iliski-tablolari.md#pos_config_pos_payment_method_rel) (`pos_payment_method_id`, `pos_config_id` → [`pos_config`](#pos_config)); [`pos_payment_method_res_currency_rel`](25-iliski-tablolari.md#pos_payment_method_res_currency_rel) (`pos_payment_method_id`, `res_currency_id` → [`res_currency`](01-kisi-sirket-kullanici.md#res_currency)); [`payment_provider_pos_payment_method_rel`](25-iliski-tablolari.md#payment_provider_pos_payment_method_rel) (`pos_payment_method_id`, `payment_provider_id` → [`payment_provider`](04-cevrimici-odeme.md#payment_provider))

## pos_session

Kasa oturumları (açılış ve kapanış)

> Odoo modeli `pos.session`, `point_of_sale` modülüyle gelir.

> Oturumun muhasebe fişleri `account_move` tablosunda `pos_session_sales_id`, `pos_session_refunds_id` ve `pos_session_correction_id` ile bağlanır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Oturum numarası |
| `employee_id` | integer |  | Çalışan [`pos_hr` modülü] |
| `state` | varchar |  | Durum (opening_control: Açılış sayımı, opened: Açık, closing_control: Kapanış sayımı, closed: Kapandı) |
| `user_id` | integer |  | Oturumu açan |
| `config_id` | integer |  | Satış noktası |
| `start_at` | timestamp |  | Açılış zamanı |
| `stop_at` | timestamp |  | Kapanış zamanı |
| `opening_notes` | text |  | Açılış notu |
| `closing_notes` | text |  | Kapanış notu |
| `bank_statement_id` | integer |  | Kasa ekstresi |
| `update_stock_at_closing` | boolean |  | Stok kapanışta mı düşülsün? [`pos_stock` modülü] |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `state`, `user_id`, `config_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `config_id` | [`pos_config`](#pos_config) | `pos_config.id` alanına eşit |
| `bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | `account_bank_statement.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_employee_pos_session_rel`](25-iliski-tablolari.md#hr_employee_pos_session_rel) (`pos_session_id`, `hr_employee_id` → [`hr_employee`](14-calisan.md#hr_employee))

## pos_config

Satış noktaları (kasa tanımları)

> Odoo modeli `pos.config`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Kasa adı [çevrilebilir] |
| `picking_type_id` | integer |  | Stok işlem türü [`pos_stock` modülü] |
| `journal_id` | integer |  | Satış yevmiyesi |
| `closing_journal_id` | integer |  | Kapanış fişinin yevmiyesi |
| `currency_id` | integer |  | Para birimi |
| `default_partner_id` | integer |  | Varsayılan müşteri |
| `session_closing_mode` | varchar |  | Oturum kapanışı (daily: Günlük, closing: Kapatınca) |
| `iface_print_auto` | boolean |  | Fiş kendiliğinden yazdırılsın mı? |
| `iface_tax_included` | varchar |  | Fiyat gösterimi (subtotal: Vergi hariç, total: Vergi dahil) |
| `iface_tipproduct` | boolean |  | Bahşiş alınsın mı? |
| `tip_product_id` | integer |  | Bahşiş ürünü |
| `restrict_price_control` | boolean |  | Fiyatı yalnızca yönetici mi değiştirsin? |
| `manual_discount` | boolean |  | Satır iskontosu yapılabilsin mi? |
| `receipt_header` | text |  | Fişin üst yazısı |
| `receipt_footer` | text |  | Fişin alt yazısı |
| `cash_rounding` | boolean |  | Tutar yuvarlansın mı? |
| `rounding_method` | integer |  | Yuvarlama yöntemi kaydı |
| `only_round_cash_method` | boolean |  | Yalnızca nakitte mi yuvarlansın? |
| `default_fiscal_position_id` | integer |  | Varsayılan mali konum |
| `use_pricelist` | boolean |  | Fiyat listesi kullanılsın mı? |
| `use_presets` | boolean |  | Hazır sipariş türleri kullanılsın mı? |
| `default_preset_id` | integer |  | Varsayılan sipariş türü |
| `limit_categories` | boolean |  | Ürün kategorileri sınırlansın mı? |
| `module_pos_restaurant` | boolean |  | Restoran mı? |
| `module_pos_discount` | boolean |  | Genel iskonto kullanılsın mı? |
| `module_pos_hr` | boolean |  | Çalışan girişi kullanılsın mı? |
| `set_maximum_difference` | boolean |  | Kasa farkına sınır konsun mu? |
| `amount_authorized_diff` | double precision |  | İzin verilen kasa farkı |
| `ship_later` | boolean |  | Sonradan gönderim yapılabilsin mi? [`pos_stock` modülü] |
| `warehouse_id` | integer |  | Depo [`pos_stock` modülü] |
| `use_course_allocation` | boolean |  | Servis sırası kullanılsın mı? [`pos_restaurant` modülü] |
| `default_screen` | varchar |  | Açılış ekranı (tables: Masalar, register: Kasa) [`pos_restaurant` modülü] |
| `down_payment_product_id` | integer |  | Avans ürünü [`pos_sale` modülü] |
| `last_data_change` | timestamp |  | Ayarların son değiştiği zaman |
| `use_order_printer` | boolean |  | Sipariş yazıcısı kullanılsın mı? |
| `session_closing_daily_hour` | double precision |  | Günlük kapanış saati |
| `order_seq_id` | integer |  | Sipariş numara serisi |
| `order_backend_seq_id` | integer |  | Arka ofis sipariş numara serisi |
| `order_line_seq_id` | integer |  | Sipariş satırı numara serisi |
| `device_seq_id` | integer |  | Cihaz numara serisi |
| `iface_big_scrollbars` | boolean |  | Büyük kaydırma çubuğu kullanılsın mı? |
| `iface_group_by_categ` | boolean |  | Ürünler kategoriye göre gruplansın mı? |
| `customer_display_bg_img_name` | varchar |  | Müşteri ekranı arka plan dosyası |
| `is_margins_costs_accessible_to_every_user` | boolean |  | Kâr ve maliyeti herkes görebilsin mi? |
| `basic_receipt` | boolean |  | Fiyatsız hediye fişi basılabilsin mi? |
| `group_pos_manager_id` | integer |  | Kasa yöneticisi grubu |
| `group_pos_user_id` | integer |  | Kasa kullanıcısı grubu |
| `set_tip_after_payment` | boolean |  | Bahşiş ödemeden sonra girilebilsin mi? |
| `tip_percentage_1` | integer |  | Önerilen birinci bahşiş yüzdesi |
| `tip_percentage_2` | integer |  | Önerilen ikinci bahşiş yüzdesi |
| `tip_percentage_3` | integer |  | Önerilen üçüncü bahşiş yüzdesi |
| `tax_regime_selection` | boolean |  | Satışta mali konum seçilebilsin mi? |
| `module_pos_avatax` | boolean |  | AvaTax kullanılsın mı? |
| `module_pos_appointment` | boolean |  | Çevrim içi rezervasyon kullanılsın mı? |
| `module_pos_sms` | boolean |  | SMS kullanılsın mı? |
| `use_header_or_footer` | boolean |  | Fişe özel üst ve alt yazı eklensin mi? |
| `other_devices` | boolean |  | Bağlı başka cihaz var mı? |
| `preparation_devices` | boolean |  | Hazırlık yazıcısı veya ekranı var mı? |
| `auto_validate_electronic_payment` | boolean |  | Kart ödemesi onaylanınca sipariş kendiliğinden kapansın mı? |
| `show_product_images` | boolean |  | Ürün görselleri gösterilsin mi? |
| `show_category_images` | boolean |  | Kategori görselleri gösterilsin mi? |
| `use_closing_entry_by_product` | boolean |  | Kapanış belgesi ürün bazında mı olsun? |
| `fallback_nomenclature_id` | integer |  | Yedek barkod kuralları |
| `use_custom_receipt_info` | boolean |  | Fişte şirketten farklı bilgi yazılsın mı? |
| `custom_email` | varchar |  | Fişte yazan e-posta |
| `custom_website` | varchar |  | Fişte yazan web sitesi |
| `custom_receipt_address` | varchar |  | Fişte yazan özel adres |
| `receipt_address` | varchar |  | Fişe basılan adres |
| `custom_logo_name` | varchar |  | Fiş logosunun dosya adı |
| `custom_phone` | varchar |  | Fişte yazan telefon |
| `use_fast_payment` | boolean |  | Tek dokunuşla ödeme kullanılsın mı? |
| `iface_printbill` | boolean |  | Ödemeden önce hesap yazdırılabilsin mi? |
| `use_download_invoice` | boolean |  | Fatura kasada indirilsin mi? |
| `iface_discount` | boolean |  | Siparişe iskonto yapılabilsin mi? [`pos_discount` modülü] |
| `discount_pc` | double precision |  | Varsayılan iskonto yüzdesi [`pos_discount` modülü] |
| `discount_product_id` | integer |  | İskonto ürünü [`pos_discount` modülü] |
| `use_show_items_on_course_ticket` | boolean |  | Servis fişinde ürünler yazılsın mı? [`pos_restaurant` modülü] |
| `floor_plan_settings` | jsonb |  | Salon planı ayarları [`pos_restaurant` modülü] |
| `sms_receipt_template_id` | integer |  | Fiş SMS şablonu [`pos_sms` modülü] |
| `self_ordering_mode` | varchar |  | Müşterinin kendi siparişi (nothing: Kapalı, consultation: QR menü, mobile: QR menü ve sipariş, kiosk: Kiosk) [`pos_self_order` modülü] |
| `self_ordering_service_mode` | varchar |  | Kendi siparişinde teslim (counter: Teslim noktası, table: Masaya, dynamic_qr: Her müşteriye ayrı QR) [`pos_self_order` modülü] |
| `self_ordering_default_language_id` | integer |  | Kendi siparişinde varsayılan dil [`pos_self_order` modülü] |
| `self_ordering_default_user_id` | integer |  | Kendi siparişlerinin yazıldığı kullanıcı [`pos_self_order` modülü] |
| `self_ordering_pay_after` | varchar |  | Kendi siparişinde ödeme zamanı (ör. meal: Yemekten sonra) [`pos_self_order` modülü] |
| `self_ordering_image_brand_name` | varchar |  | Kiosk logosunun dosya adı [`pos_self_order` modülü] |
| `has_paper` | boolean |  | Kiosk yazıcısında kâğıt var mı? [`pos_self_order` modülü] |
| `self_ordering_primary_color` | varchar |  | Kiosk ana rengi [`pos_self_order` modülü] |
| `self_order_online_payment_method_id` | integer |  | Kendi siparişinde çevrim içi ödeme yöntemi [`pos_online_payment_self_order` modülü] |
| `default_product_id` | integer |  | Satış siparişi aktarılırken kullanılan yedek ürün [`pos_sale` modülü] |
| `uuid` | varchar |  | Benzersiz kimlik |
| `pricelist_id` | integer |  | Fiyat listesi |
| `email` | varchar |  | E-posta adresi |
| `website` | varchar |  | Web sitesi adresi |
| `phone` | varchar |  | Telefon |
| `route_id` | integer |  | Stok rotası [`pos_stock` modülü] |
| `picking_policy` | varchar |  | Sevkiyat biçimi (direct: Hazır oldukça, one: Hepsi bir arada) [`pos_stock` modülü] |
| `crm_team_id` | integer |  | Satış ekibi [`pos_sale` modülü] |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `picking_type_id`, `closing_journal_id`, `default_partner_id`, `iface_tax_included`, `down_payment_product_id`, `self_ordering_mode`, `self_ordering_service_mode`, `self_ordering_pay_after`, `default_product_id`, `picking_policy`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `closing_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `default_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `tip_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `rounding_method` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | `account_cash_rounding.id` alanına eşit |
| `default_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `default_preset_id` | [`pos_preset`](#pos_preset) | `pos_preset.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `down_payment_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `order_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `order_backend_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `order_line_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `device_seq_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `group_pos_manager_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `group_pos_user_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `fallback_nomenclature_id` | [`barcode_nomenclature`](08-urun.md#barcode_nomenclature) | `barcode_nomenclature.id` alanına eşit |
| `discount_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `sms_receipt_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `self_ordering_default_language_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `self_ordering_default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `self_order_online_payment_method_id` | [`pos_payment_method`](#pos_payment_method) | `pos_payment_method.id` alanına eşit |
| `default_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`pos_category_pos_config_rel`](25-iliski-tablolari.md#pos_category_pos_config_rel) (`pos_config_id`, `pos_category_id` → [`pos_category`](#pos_category)); [`pos_config_printer_rel`](25-iliski-tablolari.md#pos_config_printer_rel) (`config_id`, `printer_id` → [`pos_printer`](#pos_printer)); [`pos_config_receipt_printer_rel`](25-iliski-tablolari.md#pos_config_receipt_printer_rel) (`config_id`, `printer_id` → [`pos_printer`](#pos_printer)); [`pos_config_product_pricelist_rel`](25-iliski-tablolari.md#pos_config_product_pricelist_rel) (`pos_config_id`, `product_pricelist_id` → [`product_pricelist`](08-urun.md#product_pricelist)); [`account_fiscal_position_pos_config_rel`](25-iliski-tablolari.md#account_fiscal_position_pos_config_rel) (`pos_config_id`, `account_fiscal_position_id` → [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position)); [`pos_bill_pos_config_rel`](25-iliski-tablolari.md#pos_bill_pos_config_rel) (`pos_config_id`, `pos_bill_id` → [`pos_bill`](#pos_bill)); [`pos_config_pos_preset_rel`](25-iliski-tablolari.md#pos_config_pos_preset_rel) (`pos_config_id`, `pos_preset_id` → [`pos_preset`](#pos_preset)); [`pos_config_pos_payment_method_rel`](25-iliski-tablolari.md#pos_config_pos_payment_method_rel) (`pos_config_id`, `pos_payment_method_id` → [`pos_payment_method`](#pos_payment_method)); [`pos_config_trust_relation`](25-iliski-tablolari.md#pos_config_trust_relation) (`is_trusting`, `is_trusted` → [`pos_config`](#pos_config)); [`pos_config_pos_note_rel`](25-iliski-tablolari.md#pos_config_pos_note_rel) (`pos_config_id`, `pos_note_id` → [`pos_note`](#pos_note)); [`pos_payment_method_config_fast_validation_relation`](25-iliski-tablolari.md#pos_payment_method_config_fast_validation_relation) (`pos_config_id`, `pos_payment_method_id` → [`pos_payment_method`](#pos_payment_method)); [`pos_hr_supervised_employee_hr_employee`](25-iliski-tablolari.md#pos_hr_supervised_employee_hr_employee) (`pos_config_id`, `hr_employee_id` → [`hr_employee`](14-calisan.md#hr_employee)); [`pos_hr_restrictive_employee_hr_employee`](25-iliski-tablolari.md#pos_hr_restrictive_employee_hr_employee) (`pos_config_id`, `hr_employee_id` → [`hr_employee`](14-calisan.md#hr_employee)); [`pos_hr_cashier_employee_hr_employee`](25-iliski-tablolari.md#pos_hr_cashier_employee_hr_employee) (`pos_config_id`, `hr_employee_id` → [`hr_employee`](14-calisan.md#hr_employee)); [`pos_hr_manager_employee_hr_employee`](25-iliski-tablolari.md#pos_hr_manager_employee_hr_employee) (`pos_config_id`, `hr_employee_id` → [`hr_employee`](14-calisan.md#hr_employee)); [`pos_config_restaurant_floor_rel`](25-iliski-tablolari.md#pos_config_restaurant_floor_rel) (`pos_config_id`, `restaurant_floor_id` → [`restaurant_floor`](#restaurant_floor)); [`pos_config_res_lang_rel`](25-iliski-tablolari.md#pos_config_res_lang_rel) (`pos_config_id`, `res_lang_id` → [`res_lang`](01-kisi-sirket-kullanici.md#res_lang)); [`ir_attachment_pos_config_rel`](25-iliski-tablolari.md#ir_attachment_pos_config_rel) (`pos_config_id`, `ir_attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment)); [`pos_self_order_background_rels`](25-iliski-tablolari.md#pos_self_order_background_rels) (`pos_config_id`, `ir_attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment))

## pos_category

Kasa ürün kategorileri

> Odoo modeli `pos.category`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `hour_after` | double precision |  | Satışın başladığı saat |
| `hour_until` | double precision |  | Satışın bittiği saat |
| `complete_name` | varchar |  | Üst kayıtlarla birlikte tam ad |
| `display_name` | varchar |  | Görünen ad |
| `parent_id` | integer |  | Üst kayıt |
| `course_id` | integer |  | Servis sırası [`pos_restaurant` modülü] |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`pos_category`](#pos_category) | `pos_category.id` alanına eşit |
| `course_id` | [`pos_course`](#pos_course) | `pos_course.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`pos_category_pos_config_rel`](25-iliski-tablolari.md#pos_category_pos_config_rel) (`pos_category_id`, `pos_config_id` → [`pos_config`](#pos_config))

## pos_bill

Banknot ve madeni para listesi

> Odoo modeli `pos.bill`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `value` | numeric |  | Değer |

**Boş olamaz:** `name`, `value`

**Çoktan çoğa ilişki tabloları:** [`pos_bill_pos_config_rel`](25-iliski-tablolari.md#pos_bill_pos_config_rel) (`pos_bill_id`, `pos_config_id` → [`pos_config`](#pos_config))

## pos_printer

Mutfak ve fiş yazıcıları

> Odoo modeli `pos.printer`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `printer_type` | varchar |  | Yazıcı türü. Değerler: `epson_epos`, `imin` |
| `use_type` | varchar |  | Kullanımı (preparation: Hazırlık, receipt: Fiş) |
| `printer_ip` | varchar |  | IP adresi |
| `paper_size` | varchar |  | Kâğıt genişliği |
| `is_split_per_product` | boolean |  | Her ürün ayrı mı yazdırılsın? |
| `use_lna` | boolean |  | Yazıcıya tarayıcının yerel ağ izniyle mi bağlanılsın? |
| `use_cashdrawer` | boolean |  | Para çekmecesi bağlı mı? |
| `timeout` | integer |  | Bağlantı zaman aşımı (milisaniye) |

**Boş olamaz:** `name`, `paper_size`

**Çoktan çoğa ilişki tabloları:** [`pos_config_receipt_printer_rel`](25-iliski-tablolari.md#pos_config_receipt_printer_rel) (`printer_id`, `config_id` → [`pos_config`](#pos_config)); [`printer_category_rel`](25-iliski-tablolari.md#printer_category_rel) (`printer_id`, `category_id` → [`pos_category`](#pos_category))

## pos_note

Hazır kasa notları

> Odoo modeli `pos.note`, `point_of_sale` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## pos_preset

Hazır sipariş türleri (masada, paket, teslimat)

> Odoo modeli `pos.preset`, `point_of_sale` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `identification` | varchar |  | Müşteri bilgisi (none: Gerekmez, address: Adres, name: Ad) |
| `is_return` | boolean |  | İade türü mü? |
| `service_fee` | boolean |  | Servis ücreti alınsın mı? |
| `service_fee_product_id` | integer |  | Servis ücreti ürünü |
| `service_fee_type` | varchar |  | Servis ücreti (fixed: Sabit, percent: Yüzde) |
| `service_fee_amount` | double precision |  | Servis ücreti değeri |
| `use_timing` | boolean |  | Saat seçilsin mi? |
| `slots_per_interval` | integer |  | Aralık başına sipariş sayısı |
| `interval_time` | integer |  | Aralık (dakika) |
| `service_fee_based_on` | varchar |  | Servis ücretinin dayanağı (pre_discount: İskontodan önceki toplam, post_discount: İskontodan sonraki toplam) |
| `use_guest` | boolean |  | Kişi sayısı sorulsun mu? [`pos_restaurant` modülü] |
| `available_in_self` | boolean |  | Müşterinin kendi siparişinde görünsün mü? [`pos_self_order` modülü] |
| `service_at` | varchar |  | Teslim yeri (counter: Teslim noktası, table: Masa, delivery: Adrese) [`pos_self_order` modülü] |
| `delivery_from_address` | varchar |  | Çıkış adresi [`pos_self_order` modülü] |
| `delivery_from_street` | varchar |  | Çıkış sokağı [`pos_self_order` modülü] |
| `delivery_from_city` | varchar |  | Çıkış şehri [`pos_self_order` modülü] |
| `delivery_from_zip` | varchar |  | Çıkış posta kodu [`pos_self_order` modülü] |
| `delivery_from_country_id` | integer |  | Çıkış ülkesi [`pos_self_order` modülü] |
| `delivery_from_state_id` | integer |  | Çıkış ili [`pos_self_order` modülü] |
| `delivery_from_latitude` | numeric |  | Çıkış noktasının enlemi [`pos_self_order` modülü] |
| `delivery_from_longitude` | numeric |  | Çıkış noktasının boylamı [`pos_self_order` modülü] |
| `delivery_max_distance_km` | double precision |  | En uzak teslimat mesafesi [`pos_self_order` modülü] |
| `delivery_distance_unit` | varchar |  | Mesafenin gösterildiği birim (km: Kilometre, mi: Mil) [`pos_self_order` modülü] |
| `delivery_product_id` | integer |  | Teslimat ücreti ürünü [`pos_self_order` modülü] |
| `delivery_product_price` | double precision |  | Teslimat ücreti [`pos_self_order` modülü] |
| `free_delivery_min_amount` | double precision |  | Ücretsiz teslimat sınırı [`pos_self_order` modülü] |
| `sms_receipt_template_id` | integer |  | Sipariş SMS şablonu [`pos_self_order_sms` modülü] |
| `pricelist_id` | integer |  | Fiyat listesi |
| `fiscal_position_id` | integer |  | Vergi ve hesap eşleme kuralı (mali konum) |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `mail_template_id` | integer |  | E-posta şablonu [`pos_self_order` modülü] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `identification`, `service_at`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `service_fee_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `delivery_from_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `delivery_from_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
| `delivery_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `sms_receipt_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |

## pos_prep_order

Mutfağa gönderilen siparişler

> Odoo modeli `pos.prep.order`, `point_of_sale` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_order_id` | integer |  | Satış noktası siparişi |
| `uuid` | varchar |  | Benzersiz kimlik |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_order_id` | [`pos_order`](#pos_order) | `pos_order.id` alanına eşit |

## pos_prep_line

Mutfağa gönderilen sipariş satırları

> Odoo modeli `pos.prep.line`, `point_of_sale` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `prep_order_id` | integer |  | Hazırlık siparişi |
| `quantity` | double precision |  | Miktar |
| `cancelled` | double precision |  | İptal edilen miktar |
| `pos_order_line_id` | integer |  | Satış noktası sipariş satırı |
| `uuid` | varchar |  | Benzersiz kimlik |
| `combo_parent_id` | integer |  | Bağlı olduğu ana kombo satırı |

**Boş olamaz:** `quantity`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `prep_order_id` | [`pos_prep_order`](#pos_prep_order) | `pos_prep_order.id` alanına eşit |
| `pos_order_line_id` | [`pos_order_line`](#pos_order_line) | `pos_order_line.id` alanına eşit |
| `combo_parent_id` | [`pos_prep_line`](#pos_prep_line) | `pos_prep_line.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`pos_prep_line_product_template_attribute_value_rel`](25-iliski-tablolari.md#pos_prep_line_product_template_attribute_value_rel) (`pos_prep_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value))

## pos_snooze

Kasada geçici olarak satışa kapatılan ürünler

> Odoo modeli `pos.snooze`, `point_of_sale` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `type` | varchar |  | Neresi için? (product: Ürün, self-ordering: Self servis) |
| `product_template_id` | integer |  | Ürün |
| `pos_config_id` | integer |  | Satış noktası |
| `start_time` | timestamp |  | Başlangıç zamanı |
| `end_time` | timestamp |  | Bitiş zamanı |

**Boş olamaz:** `type`, `pos_config_id`, `start_time`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `pos_config_id` | [`pos_config`](#pos_config) | `pos_config.id` alanına eşit |

## pos_pack_operation_lot

Kasa satırlarının lot ve seri numaraları

> Odoo modeli `pos.pack.operation.lot`, `pos_stock` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_order_line_id` | integer |  | Satış noktası sipariş satırı |
| `lot_name` | varchar |  | Lot veya seri numarası (metin) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_order_line_id` | [`pos_order_line`](#pos_order_line) | `pos_order_line.id` alanına eşit |

## pos_course

Servis sıraları (çorba, ana yemek gibi)

> Odoo modeli `pos.course`, `pos_restaurant` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## restaurant_floor

Restoran salonları

> Odoo modeli `restaurant.floor`, `pos_restaurant` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `floor_plan_layout` | jsonb |  | Salon planındaki yerleşim |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`pos_config_restaurant_floor_rel`](25-iliski-tablolari.md#pos_config_restaurant_floor_rel) (`restaurant_floor_id`, `pos_config_id` → [`pos_config`](#pos_config))

## restaurant_table

Restoran masaları

> Odoo modeli `restaurant.table`, `pos_restaurant` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `floor_id` | integer |  | Salon |
| `table_number` | integer |  | Masa numarası |
| `parent_id` | integer |  | Birleştirildiği masa |
| `parent_side` | varchar |  | Birleştirilen yön (left: Sol, right: Sağ, top: Üst, bottom: Alt) |
| `seats` | integer |  | Kişi sayısı |
| `identifier` | varchar |  | Masanın QR kodundaki güvenlik anahtarı [`pos_self_order` modülü] |
| `floor_plan_layout` | jsonb |  | Salon planındaki yerleşim |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `table_number`, `identifier`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `floor_id` | [`restaurant_floor`](#restaurant_floor) | `restaurant_floor.id` alanına eşit |
| `parent_id` | [`restaurant_table`](#restaurant_table) | `restaurant_table.id` alanına eşit |

## restaurant_order_course

Siparişteki servis sıraları

> Odoo modeli `restaurant.order.course`, `pos_restaurant` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `order_id` | integer |  | Kasa siparişi |
| `index` | integer |  | Sıra |
| `fired` | boolean |  | Mutfağa gönderildi mi? |
| `fired_date` | timestamp |  | Mutfağa gönderilme zamanı |
| `course_id` | integer |  | Servis sırası |
| `uuid` | varchar |  | Benzersiz kimlik |

**Boş olamaz:** `order_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`pos_order`](#pos_order) | `pos_order.id` alanına eşit |
| `course_id` | [`pos_course`](#pos_course) | `pos_course.id` alanına eşit |

## pos_self_order_custom_link

Kendi siparişi ekranındaki özel bağlantılar

> Odoo modeli `pos_self_order.custom_link`, `pos_self_order` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Düğmenin yazısı [çevrilebilir] |
| `url` | varchar |  | Adres |
| `style` | varchar |  | Düğme biçimi. Değerler: `primary`, `secondary`, `success`, `warning`, `danger`, `info`, `light`, `dark` |
| `link_html` | text |  | Önizleme |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `url`, `style`

**Çoktan çoğa ilişki tabloları:** [`pos_config_pos_self_order_custom_link_rel`](25-iliski-tablolari.md#pos_config_pos_self_order_custom_link_rel) (`pos_self_order_custom_link_id`, `pos_config_id` → [`pos_config`](#pos_config))
