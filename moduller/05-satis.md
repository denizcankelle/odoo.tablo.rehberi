# Satış Modülü

[← Ana sayfa](../README.md) · 12 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`sale_order`](#sale_order) | Satış teklifleri ve siparişleri | 64 |
| [`sale_order_line`](#sale_order_line) | Satış sipariş satırları | 63 |
| [`sale_order_template`](#sale_order_template) | Teklif şablonları | 13 |
| [`sale_order_template_line`](#sale_order_template_line) | Teklif şablonu satırları | 16 |
| [`sale_order_coupon_points`](#sale_order_coupon_points) | Siparişin sadakat kartlarına kazandırdığı puanlar | 3 |
| [`customer_product_reference`](#customer_product_reference) | Müşterilerin kendi ürün kodları | 3 |
| [`return_reason`](#return_reason) | İade nedenleri | 2 |
| [`crm_team`](#crm_team) | Satış ekipleri | 12 |
| [`crm_team_member`](#crm_team_member) | Satış ekibi üyeleri | 6 |
| [`crm_tag`](#crm_tag) | Fırsat ve sipariş etiketleri | 2 |
| [`quotation_document`](#quotation_document) | Teklif PDF'ine eklenen kapak ve kapanış sayfaları | 5 |
| [`sale_pdf_form_field`](#sale_pdf_form_field) | Teklif PDF'lerindeki doldurulabilir alanlar | 3 |

## sale_order

Satış teklifleri ve siparişleri

> Odoo modeli `sale.order`, `sale` modülüyle gelir.

> Teklif ile sipariş aynı tablodadır, `state` ayırır: `draft` ve `sent` teklif, `sale` onaylı sipariştir. 17.0'dan beri `done` durumu yoktur; kilitli sipariş için `locked` alanına bakın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Sipariş numarası |
| `reference` | varchar |  | Çevrim içi ödeme açıklaması |
| `partner_id` | integer |  | Müşteri |
| `date_order` | timestamp |  | Teklif veya sipariş zamanı; onaylanınca onay zamanı olur |
| `state` | varchar |  | Durum (draft: Teklif, sent: Teklif gönderildi, sale: Sipariş, cancel: İptal) |
| `user_id` | integer |  | Satış temsilcisi |
| `locked` | boolean |  | Kilitli mi? Kilitli sipariş değiştirilemez |
| `invoicing_closed` | boolean |  | Faturalama elle kapatıldı mı? |
| `client_order_ref` | varchar |  | Müşterinin sipariş numarası |
| `commitment_date` | timestamp |  | Müşteriye söz verilen teslim zamanı |
| `origin` | varchar |  | Kaynak belge |
| `signed_by` | varchar |  | İmzalayan kişi |
| `signed_on` | timestamp |  | İmza zamanı |
| `validity_date` | date |  | Teklifin son geçerlilik tarihi |
| `currency_rate` | numeric |  | Sipariş kuru: 1 birim şirket parasının dövizdeki karşılığı |
| `partner_invoice_id` | integer |  | Fatura adresi |
| `partner_shipping_id` | integer |  | Teslimat adresi |
| `pricelist_id` | integer |  | Fiyat listesi |
| `amount_untaxed` | numeric |  | Vergi hariç toplam (sipariş para birimi) |
| `amount_total` | numeric |  | Vergi dahil toplam (sipariş para birimi) |
| `amount_unpaid` | numeric |  | Ödenmemiş tutar |
| `invoice_status` | varchar |  | Faturalama durumu (to invoice: Faturalanacak, invoiced: Tamamı faturalandı, upselling: Ek satış fırsatı, no: Faturalanacak yok) |
| `delivery_status` | varchar |  | Teslimat durumu (pending: Teslim edilmedi, started: Başladı, partial: Kısmen, full: Tamamı, cancel: İptal) |
| `effective_date` | timestamp |  | İlk teslimatın yapıldığı zaman [`sale_stock` modülü] |
| `incoterm` | integer |  | Teslim şekli (Incoterm) |
| `analytic_account_id` | integer |  | Analitik hesap |
| `document_tax_mode` | varchar |  | Satır fiyatları (tax_excluded: Vergi hariç, tax_included: Vergi dahil) |
| `delivery_message` | varchar |  | Kargo ücreti mesajı [`delivery` modülü] |
| `recompute_delivery_price` | boolean |  | Kargo ücreti yeniden hesaplanmalı mı? [`delivery` modülü] |
| `website_id` | integer |  | Siparişin geldiği web sitesi; doluysa e-ticaret siparişidir [`website_sale` modülü] |
| `assigned_website_id` | integer |  | Atanan web sitesi [`website_sale` modülü] |
| `cart_recovery_email_sent` | boolean |  | Terk edilen sepet e-postası gönderildi mi? [`website_sale` modülü] |
| `pending_email_template_id` | integer |  | Gönderilmeyi bekleyen e-posta şablonu |
| `margin` | numeric |  | Kâr tutarı (sipariş para birimi) [`sale_margin` modülü] |
| `invoice_overages` | boolean |  | Fazla teslim de faturalansın mı? |
| `report_grids` | boolean |  | Varyant tablosu çıktıda gösterilsin mi? [`sale_product_matrix` modülü] |
| `customizable_pdf_form_fields` | jsonb |  | Teklif PDF'inde doldurulan alanlar [`sale_pdf_quote_builder` modülü] |
| `is_rating_email_sent` | boolean |  | Puan isteme e-postası gönderildi mi? [`website_sale` modülü] |
| `alerts` | jsonb |  | Belgedeki uyarılar [`website_sale` modülü] |
| `require_signature` | boolean |  | Müşteri imzası istensin mi? |
| `prepayment_percent` | double precision |  | Ön ödeme oranı (0,5 = yüzde 50) |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `note` | text |  | Not |
| `fiscal_position_id` | integer |  | Vergi ve hesap eşleme kuralı (mali konum) |
| `payment_term_id` | integer |  | Ödeme koşulu |
| `preferred_payment_method_line_id` | integer |  | Tercih edilen ödeme yöntemi |
| `currency_id` | integer |  | Para birimi |
| `team_id` | integer |  | Satış ekibi |
| `incoterm_location` | varchar |  | Teslim şeklinde geçen yer |
| `amount_tax` | numeric |  | Vergi toplamı |
| `carrier_id` | integer |  | Teslimat yöntemi [`delivery` modülü] |
| `shipping_weight` | double precision |  | Sevk ağırlığı [`delivery` modülü] |
| `opportunity_id` | integer |  | Satış fırsatı [`sale_crm` modülü] |
| `sale_order_template_id` | integer |  | Teklif şablonu [`sale_management` modülü] |
| `picking_policy` | varchar |  | Sevkiyat biçimi (direct: Hazır oldukça, one: Hepsi bir arada) [`sale_stock` modülü] |
| `warehouse_id` | integer |  | Depo [`sale_stock` modülü] |
| `margin_percent` | double precision |  | Kâr oranı (0,25 = yüzde 25) [`sale_margin` modülü] |
| `project_id` | integer |  | Proje [`sale_project` modülü] |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `utm_reference` | varchar |  | Pazarlama kaynağı olan kayıt (model,numara) |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `partner_id`, `date_order`, `partner_invoice_id`, `partner_shipping_id`, `document_tax_mode`, `picking_policy`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `partner_invoice_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `partner_shipping_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |
| `incoterm` | [`account_incoterms`](02-muhasebe.md#account_incoterms) | `account_incoterms.id` alanına eşit |
| `analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `assigned_website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `pending_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `payment_term_id` | [`account_payment_term`](02-muhasebe.md#account_payment_term) | `account_payment_term.id` alanına eşit |
| `preferred_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `team_id` | [`crm_team`](#crm_team) | `crm_team.id` alanına eşit |
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `opportunity_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `sale_order_template_id` | [`sale_order_template`](#sale_order_template) | `sale_order_template.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`sale_order_transaction_rel`](25-iliski-tablolari.md#sale_order_transaction_rel) (`sale_order_id`, `transaction_id` → [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction)); [`stock_reference_sale_rel`](25-iliski-tablolari.md#stock_reference_sale_rel) (`sale_id`, `reference_id` → [`stock_reference`](09-stok.md#stock_reference)); [`sale_order_tag_rel`](25-iliski-tablolari.md#sale_order_tag_rel) (`order_id`, `tag_id` → [`crm_tag`](#crm_tag)); [`loyalty_card_sale_order_rel`](25-iliski-tablolari.md#loyalty_card_sale_order_rel) (`sale_order_id`, `loyalty_card_id` → [`loyalty_card`](19-sadakat.md#loyalty_card)); [`loyalty_rule_sale_order_rel`](25-iliski-tablolari.md#loyalty_rule_sale_order_rel) (`sale_order_id`, `loyalty_rule_id` → [`loyalty_rule`](19-sadakat.md#loyalty_rule)); [`quotation_document_sale_order_rel`](25-iliski-tablolari.md#quotation_document_sale_order_rel) (`sale_order_id`, `quotation_document_id` → [`quotation_document`](#quotation_document)); [`sale_order_disabled_auto_rewards_rel`](25-iliski-tablolari.md#sale_order_disabled_auto_rewards_rel) (`sale_order_id`, `loyalty_reward_id` → [`loyalty_reward`](19-sadakat.md#loyalty_reward))

## sale_order_line

Satış sipariş satırları

> Odoo modeli `sale.order.line`, `sale` modülüyle gelir.

> Bölüm ve not satırlarında `display_type` doludur ve ürün yoktur; tutar raporlarında `display_type IS NULL` koşulunu kullanın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | text |  | Satır açıklaması |
| `order_id` | integer |  | Sipariş |
| `product_id` | integer |  | Ürün varyantı |
| `state` | varchar |  | Siparişin durumu (draft: Teklif, sent: Teklif gönderildi, sale: Sipariş, cancel: İptal) |
| `order_partner_id` | integer |  | Müşteri |
| `salesman_id` | integer |  | Satış temsilcisi |
| `display_type` | varchar |  | Ürün satırında boştur (line_section: Bölüm, line_subsection: Alt bölüm, line_note: Not) |
| `product_uom_qty` | numeric |  | Sipariş miktarı; satırın ölçü biriminde |
| `price_unit` | double precision |  | Birim fiyat (sipariş para birimi) |
| `is_expense` | boolean |  | Masraf yansıtma satırı mı? |
| `linked_line_id` | integer |  | Bağlı olduğu satır |
| `price_reduce_taxexcl` | numeric |  | İskonto sonrası birim fiyat (vergi hariç) |
| `price_reduce_taxinc` | numeric |  | İskonto sonrası birim fiyat (vergi dahil) |
| `customer_lead` | integer |  | Teslim süresi (gün) |
| `qty_delivered_method` | varchar |  | Teslim miktarının kaynağı (manual: Elle, stock_move: Stok hareketi, timesheet: Zaman çizelgesi, milestones: Proje aşaması, analytic: Masraf) |
| `qty_delivered` | numeric |  | Teslim edilen miktar; satırın ölçü biriminde |
| `invoice_status` | varchar |  | Faturalama durumu (to invoice: Faturalanacak, invoiced: Tamamı faturalandı, upselling: Ek satış fırsatı, no: Faturalanacak yok) |
| `untaxed_amount_invoiced` | numeric |  | Faturalanan tutar (vergi hariç) |
| `untaxed_amount_to_invoice` | numeric |  | Faturalanacak tutar (vergi hariç) |
| `is_delivery` | boolean |  | Kargo ücreti satırı mı? [`delivery` modülü] |
| `is_service` | boolean |  | Hizmet satırı mı? [`sale_service` modülü] |
| `purchase_price` | double precision |  | Birim maliyet (sipariş para birimi) [`sale_margin` modülü] |
| `reward_identifier_code` | varchar |  | Aynı ödülden gelen satırları bağlayan kod [`sale_loyalty` modülü] |
| `event_booth_category_id` | integer |  | Stant kategorisi [`event_booth_sale` modülü] |
| `warehouse_id` | integer |  | Çıkış deposu [`sale_stock` modülü] |
| `project_id` | integer |  | Satırdan açılan proje [`sale_project` modülü] |
| `task_id` | integer |  | Satırdan açılan görev [`sale_project` modülü] |
| `edi_customer_product_ref` | varchar |  | Müşterinin ürün kodu [`sale_edi_ubl` modülü] |
| `virtual_id` | varchar |  | Kaydedilmemiş satırın geçici kimliği |
| `linked_virtual_id` | varchar |  | Bağlı satırın geçici kimliği |
| `has_displayed_warning_upsell` | boolean |  | Ek satış uyarısı gösterildi mi? [`sale_timesheet` modülü] |
| `alerts` | jsonb |  | Belgedeki uyarılar [`website_sale` modülü] |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `currency_id` | integer |  | Para birimi |
| `is_downpayment` | boolean |  | Avans satırı mı? |
| `product_uom_id` | integer |  | Ölçü birimi |
| `combo_item_id` | integer |  | Seçilen kombo ürün |
| `technical_price_unit` | double precision |  | Sistemin hesapladığı son fiyat; elle değişikliği anlamak için kullanılır |
| `discount` | double precision |  | İskonto yüzdesi |
| `price_subtotal` | numeric |  | Vergi hariç satır tutarı |
| `price_tax` | double precision |  | Satırın vergi tutarı |
| `price_total` | numeric |  | Vergi dahil satır tutarı |
| `qty_invoiced` | numeric |  | Faturalanan miktar |
| `qty_to_invoice` | numeric |  | Faturalanacak miktar |
| `extra_tax_data` | jsonb |  | Vergi hesabında kullanılan ek veriler |
| `collapse_prices` | boolean |  | Bölümdeki fiyatlar belgede gizlensin mi? |
| `collapse_composition` | boolean |  | Bölümün içeriği belgede gizlensin mi? |
| `section_qty` | numeric |  | Bölümün miktarı |
| `section_uom_id` | integer |  | Bölümün ölçü birimi |
| `reward_id` | integer |  | Uygulanan ödül [`sale_loyalty` modülü] |
| `coupon_id` | integer |  | Kupon veya sadakat kartı [`sale_loyalty` modülü] |
| `points_cost` | double precision |  | Harcanan puan [`sale_loyalty` modülü] |
| `is_optional` | boolean |  | İsteğe bağlı satır mı? [`sale_management` modülü] |
| `event_id` | integer |  | Etkinlik [`event_sale` modülü] |
| `event_slot_id` | integer |  | Etkinliğin saat dilimi [`event_sale` modülü] |
| `event_ticket_id` | integer |  | Etkinlik bileti [`event_sale` modülü] |
| `repair_service_line_id` | integer |  | Onarım hizmet satırı [`repair` modülü] |
| `margin` | double precision |  | Kâr tutarı [`sale_margin` modülü] |
| `margin_percent` | double precision |  | Kâr oranı (0,25 = yüzde 25) [`sale_margin` modülü] |
| `expense_id` | integer |  | Masraf kaydı [`sale_expense_margin` modülü] |
| `remaining_hours` | double precision |  | Kalan süre (saat) [`sale_timesheet` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `order_id`, `product_uom_qty`, `price_unit`, `customer_lead`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](#sale_order) | `sale_order.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `order_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `salesman_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `linked_line_id` | [`sale_order_line`](#sale_order_line) | `sale_order_line.id` alanına eşit |
| `event_booth_category_id` | [`event_booth_category`](22-etkinlik.md#event_booth_category) | `event_booth_category.id` alanına eşit |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `combo_item_id` | [`product_combo_item`](08-urun.md#product_combo_item) | `product_combo_item.id` alanına eşit |
| `section_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | `loyalty_reward.id` alanına eşit |
| `coupon_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | `loyalty_card.id` alanına eşit |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `event_slot_id` | [`event_slot`](22-etkinlik.md#event_slot) | `event_slot.id` alanına eşit |
| `event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | `event_event_ticket.id` alanına eşit |
| `repair_service_line_id` | [`repair_service_line`](11-onarim-bakim.md#repair_service_line) | `repair_service_line.id` alanına eşit |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | `hr_expense.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`sale_order_line_invoice_rel`](25-iliski-tablolari.md#sale_order_line_invoice_rel) (`order_line_id`, `invoice_line_id` → [`account_move_line`](02-muhasebe.md#account_move_line)); [`product_template_attribute_value_sale_order_line_rel`](25-iliski-tablolari.md#product_template_attribute_value_sale_order_line_rel) (`sale_order_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value)); [`account_tax_sale_order_line_rel`](25-iliski-tablolari.md#account_tax_sale_order_line_rel) (`sale_order_line_id`, `account_tax_id` → [`account_tax`](02-muhasebe.md#account_tax)); [`sale_order_line_accrual_move_rel`](25-iliski-tablolari.md#sale_order_line_accrual_move_rel) (`order_line_id`, `move_id` → [`account_move`](02-muhasebe.md#account_move)); [`sale_order_line_stock_route_rel`](25-iliski-tablolari.md#sale_order_line_stock_route_rel) (`sale_order_line_id`, `stock_route_id` → [`stock_route`](09-stok.md#stock_route)); [`sale_order_line_product_document_rel`](25-iliski-tablolari.md#sale_order_line_product_document_rel) (`sale_order_line_id`, `product_document_id` → [`product_document`](08-urun.md#product_document))

## sale_order_template

Teklif şablonları

> Odoo modeli `sale.order.template`, `sale_management` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `template_type` | varchar |  | Tür (quotation: Teklif, section: Bölüm) |
| `number_of_days` | integer |  | Teklifin geçerlilik süresi (gün) |
| `share_template` | boolean |  | Şablon paylaşılıyor mu? |
| `currency_id` | integer |  | Para birimi |
| `note` | jsonb |  | Not [çevrilebilir] |
| `mail_template_id` | integer |  | E-posta şablonu |
| `require_signature` | boolean |  | Müşteri imzası istensin mi? |
| `prepayment_percent` | double precision |  | Ön ödeme oranı (0,5 = yüzde 50) |
| `journal_id` | jsonb |  | Yevmiye (muhasebe günlüğü) [şirkete göre] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `template_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Şirkete göre jsonb içindeki değer `account_journal.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`crm_team_sale_order_template_rel`](25-iliski-tablolari.md#crm_team_sale_order_template_rel) (`sale_order_template_id`, `crm_team_id` → [`crm_team`](#crm_team)); [`header_footer_quotation_template_rel`](25-iliski-tablolari.md#header_footer_quotation_template_rel) (`sale_order_template_id`, `quotation_document_id` → [`quotation_document`](#quotation_document))

## sale_order_template_line

Teklif şablonu satırları

> Odoo modeli `sale.order.template.line`, `sale_management` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Satır açıklaması [çevrilebilir] |
| `product_id` | integer |  | Ürün varyantı |
| `display_type` | varchar |  | Ürün satırında boştur (line_section: Bölüm, line_subsection: Alt bölüm, line_note: Not) |
| `product_uom_qty` | numeric |  | Miktar |
| `sale_order_template_id` | integer |  | Teklif şablonu |
| `product_uom_id` | integer |  | Ölçü birimi |
| `is_optional` | boolean |  | İsteğe bağlı satır mı? |
| `collapse_composition` | boolean |  | Bölümün içeriği belgede gizlensin mi? |
| `collapse_prices` | boolean |  | Bölümdeki fiyatlar belgede gizlensin mi? |
| `section_qty` | numeric |  | Bölümün miktarı |
| `section_uom_id` | integer |  | Bölümün ölçü birimi |
| `discount` | numeric |  | İskonto yüzdesi |
| `price_unit` | numeric |  | Birim fiyat |
| `purchase_price` | double precision |  | Birim maliyet [`sale_margin` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `product_uom_qty`, `sale_order_template_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `sale_order_template_id` | [`sale_order_template`](#sale_order_template) | `sale_order_template.id` alanına eşit |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `section_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`product_template_attribute_value_sale_order_template_line_rel`](25-iliski-tablolari.md#product_template_attribute_value_sale_order_template_line_rel) (`sale_order_template_line_id`, `product_template_attribute_value_id` → [`product_template_attribute_value`](08-urun.md#product_template_attribute_value)); [`account_tax_sale_order_template_line_rel`](25-iliski-tablolari.md#account_tax_sale_order_template_line_rel) (`sale_order_template_line_id`, `account_tax_id` → [`account_tax`](02-muhasebe.md#account_tax))

## sale_order_coupon_points

Siparişin sadakat kartlarına kazandırdığı puanlar

> Odoo modeli `sale.order.coupon.points`, `sale_loyalty` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_id` | integer |  | Sipariş |
| `coupon_id` | integer |  | Kupon veya sadakat kartı |
| `points` | double precision |  | Puan |

**Boş olamaz:** `order_id`, `coupon_id`, `points`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](#sale_order) | `sale_order.id` alanına eşit |
| `coupon_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | `loyalty_card.id` alanına eşit |

## customer_product_reference

Müşterilerin kendi ürün kodları

> Odoo modeli `customer.product.reference`, `sale_edi_ubl` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Müşteri |
| `customer_product_reference` | varchar |  | Müşterinin ürün kodu |

**Boş olamaz:** `product_id`, `partner_id`, `customer_product_reference`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## return_reason

İade nedenleri

> Odoo modeli `return.reason`, `sale_stock` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## crm_team

Satış ekipleri

> Odoo modeli `crm.team`, `sales_team` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `user_id` | integer |  | Ekip lideri |
| `use_leads` | boolean |  | Müşteri adayı kullanılsın mı? [`crm` modülü] |
| `use_opportunities` | boolean |  | Satış fırsatı kullanılsın mı? [`crm` modülü] |
| `assignment_optout` | boolean |  | Otomatik atama durdurulsun mu? [`crm` modülü] |
| `lead_properties_definition` | jsonb |  | Fırsatlardaki ek alanların tanımı [`crm` modülü] |
| `alias_id` | integer |  | Bağlı e-posta takma adı [`crm` modülü] |
| `assignment_domain` | varchar |  | Otomatik atamada kullanılan kayıt süzgeci [`crm` modülü] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `alias_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`team_favorite_user_rel`](25-iliski-tablolari.md#team_favorite_user_rel) (`team_id`, `user_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## crm_team_member

Satış ekibi üyeleri

> Odoo modeli `crm.team.member`, `sales_team` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Üye kullanıcı |
| `assignment_domain_preferred` | varchar |  | Öncelikli atama süzgeci [`crm` modülü] |
| `assignment_max` | integer |  | 30 günlük aday kapasitesi [`crm` modülü] |
| `crm_team_id` | integer |  | Satış ekibi |
| `assignment_domain` | varchar |  | Otomatik atamada kullanılan kayıt süzgeci [`crm` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `user_id`, `crm_team_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `crm_team_id` | [`crm_team`](#crm_team) | `crm_team.id` alanına eşit |

## crm_tag

Fırsat ve sipariş etiketleri

> Odoo modeli `crm.tag`, `sales_team` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## quotation_document

Teklif PDF'ine eklenen kapak ve kapanış sayfaları

> Odoo modeli `quotation.document`, `sale_pdf_quote_builder` modülüyle gelir.

> Odoo bu modelde `ir.attachment` alanlarını da gösterir, ama onlar bu tabloda değil, `ir_attachment_id` ile bağlı `ir_attachment` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_attachment_id` | integer |  | Dosya |
| `document_type` | varchar |  | Yeri (header: Başta, footer: Sonda) |
| `add_by_default` | boolean |  | Kendiliğinden eklensin mi? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `ir_attachment_id`, `document_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`header_footer_quotation_template_rel`](25-iliski-tablolari.md#header_footer_quotation_template_rel) (`quotation_document_id`, `sale_order_template_id` → [`sale_order_template`](#sale_order_template)); [`quotation_document_sale_pdf_form_field_rel`](25-iliski-tablolari.md#quotation_document_sale_pdf_form_field_rel) (`quotation_document_id`, `sale_pdf_form_field_id` → [`sale_pdf_form_field`](#sale_pdf_form_field))

## sale_pdf_form_field

Teklif PDF'lerindeki doldurulabilir alanlar

> Odoo modeli `sale.pdf.form.field`, `sale_pdf_quote_builder` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | PDF'teki alan adı |
| `document_type` | varchar |  | Belge türü (quotation_document: Kapak veya kapanış, product_document: Ürün belgesi) |
| `path` | varchar |  | Değerin alındığı Odoo alanı |

**Boş olamaz:** `name`, `document_type`

**Çoktan çoğa ilişki tabloları:** [`product_document_sale_pdf_form_field_rel`](25-iliski-tablolari.md#product_document_sale_pdf_form_field_rel) (`sale_pdf_form_field_id`, `product_document_id` → [`product_document`](08-urun.md#product_document)); [`quotation_document_sale_pdf_form_field_rel`](25-iliski-tablolari.md#quotation_document_sale_pdf_form_field_rel) (`sale_pdf_form_field_id`, `quotation_document_id` → [`quotation_document`](#quotation_document))
