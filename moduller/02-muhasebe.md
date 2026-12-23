# Muhasebe ve Fatura Modülü

[← Ana sayfa](../README.md) · 36 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`account_move`](#account_move) | Muhasebe belgeleri: fiş, fatura, iade, makbuz | 83 |
| [`account_move_line`](#account_move_line) | Muhasebe kalemleri (fiş ve fatura satırları) | 61 |
| [`account_account`](#account_account) | Hesap planı | 14 |
| [`account_account_tag`](#account_account_tag) | Hesap ve vergi etiketleri | 5 |
| [`account_journal`](#account_journal) | Yevmiyeler (satış, alış, banka, kasa) | 34 |
| [`account_journal_group`](#account_journal_group) | Yevmiye grupları | 2 |
| [`account_payment`](#account_payment) | Ödeme ve tahsilatlar | 37 |
| [`account_payment_method`](#account_payment_method) | Ödeme yöntemi türleri | 3 |
| [`account_payment_method_line`](#account_payment_method_line) | Yevmiyelere tanımlı ödeme yöntemleri | 6 |
| [`account_payment_term`](#account_payment_term) | Ödeme koşulları | 10 |
| [`account_payment_term_line`](#account_payment_term_line) | Ödeme koşulunun taksitleri | 6 |
| [`account_partial_reconcile`](#account_partial_reconcile) | Kapamalar: bir borç kalemi ile bir alacak kaleminin eşleşmesi | 12 |
| [`account_full_reconcile`](#account_full_reconcile) | Tam kapama grupları | 1 |
| [`account_bank_statement`](#account_bank_statement) | Banka ve kasa ekstreleri | 12 |
| [`account_bank_statement_line`](#account_bank_statement_line) | Banka ve kasa hareketleri | 20 |
| [`account_reconcile_model`](#account_reconcile_model) | Banka mutabakat kuralları | 17 |
| [`account_reconcile_model_line`](#account_reconcile_model_line) | Mutabakat kuralının karşı kayıt satırları | 10 |
| [`account_tax`](#account_tax) | Vergiler | 26 |
| [`account_tax_group`](#account_tax_group) | Vergi grupları (belgedeki toplam satırları) | 6 |
| [`account_tax_repartition_line`](#account_tax_repartition_line) | Vergi dağıtım satırları: verginin hangi hesaba, hangi oranda yazılacağı | 8 |
| [`account_fiscal_position`](#account_fiscal_position) | Mali konumlar: vergi ve hesap eşleme kuralları | 13 |
| [`account_fiscal_position_account`](#account_fiscal_position_account) | Mali konumun hesap eşlemeleri | 4 |
| [`account_cash_rounding`](#account_cash_rounding) | Nakit yuvarlama yöntemleri | 9 |
| [`account_incoterms`](#account_incoterms) | Teslim şekilleri (Incoterms) | 3 |
| [`account_lock_exception`](#account_lock_exception) | Kilit tarihi istisnaları | 8 |
| [`account_report`](#account_report) | Mali rapor tanımları | 35 |
| [`account_report_line`](#account_report_line) | Mali rapor satırları | 13 |
| [`account_report_expression`](#account_report_expression) | Mali rapor satırlarının hesaplama ifadeleri | 11 |
| [`account_report_column`](#account_report_column) | Mali rapor sütunları | 8 |
| [`account_report_external_value`](#account_report_external_value) | Mali raporlara elle girilen veya devreden değerler | 8 |
| [`account_edi_format`](#account_edi_format) | Elektronik belge biçimleri | 2 |
| [`account_edi_document`](#account_edi_document) | Belgelerin elektronik gönderim kayıtları | 6 |
| [`account_edi_proxy_client_user`](#account_edi_proxy_client_user) | Elektronik belge aracı sunucusu kullanıcıları | 10 |
| [`account_peppol_clarification`](#account_peppol_clarification) | Peppol yanıtlarında kullanılan açıklama kodları | 4 |
| [`account_peppol_response`](#account_peppol_response) | Peppol belge yanıtları | 4 |
| [`account_payment_withholding_line`](#account_payment_withholding_line) | Ödemelerde kesilen stopaj satırları | 17 |

## account_move

Muhasebe belgeleri: fiş, fatura, iade, makbuz

> Odoo modeli `account.move`, `account` modülüyle gelir.

> Satış ve alış faturaları ayrı bir tabloda değildir; hepsi buradadır ve `move_type` ile ayrılır. Raporlarda çoğunlukla `state = 'posted'` koşulu gerekir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Belge numarası; taslakta boş olabilir |
| `partner_id` | integer |  | Müşteri veya tedarikçi |
| `date` | date |  | Muhasebe tarihi |
| `state` | varchar |  | Durum (draft: Taslak, posted: Kaydedildi, cancel: İptal) |
| `move_type` | varchar |  | Belge türü (entry: Muhasebe fişi, out_invoice: Satış faturası, out_refund: Satış iadesi, in_invoice: Alış faturası, in_refund: Alış iadesi, out_receipt: Satış makbuzu, in_receipt: Alış makbuzu) |
| `ref` | varchar |  | Referans; alış faturasında tedarikçinin fatura numarası |
| `journal_id` | integer |  | Yevmiye |
| `origin_payment_id` | integer |  | Bu fişi oluşturan ödeme |
| `statement_line_id` | integer |  | Bu fişi oluşturan banka hareketi |
| `sequence_prefix` | varchar |  | Numaranın ön eki (ör. INV/2026/) |
| `tax_cash_basis_rec_id` | integer |  | Tahsilat esaslı vergi kaydını doğuran kapama |
| `tax_cash_basis_origin_move_id` | integer |  | Tahsilat esaslı verginin kaynak belgesi |
| `always_tax_exigible` | boolean |  | Vergi hemen mi doğar? |
| `auto_post` | varchar |  | Kendiliğinden kaydetme (no: Hayır, at_date: Tarihinde, monthly: Aylık, quarterly: Üç aylık, yearly: Yıllık) |
| `auto_post_until` | date |  | Otomatik tekrarın bittiği tarih |
| `auto_post_origin_id` | integer |  | Tekrarlanan ilk belge |
| `review_state` | varchar |  | İnceleme durumu |
| `posted_before` | boolean |  | Daha önce kaydedildi mi? |
| `made_sequence_gap` | boolean |  | Numara sırasında boşluk bıraktı mı? |
| `secure_sequence_number` | integer |  | Değiştirilemez kayıt zincirindeki sıra |
| `inalterable_hash` | varchar |  | Değiştirilemezlik özeti |
| `invoice_date` | date |  | Fatura tarihi |
| `invoice_date_due` | date |  | Son vade tarihi; taksitli faturada en son vade |
| `delivery_date` | date |  | Teslim tarihi |
| `invoice_payment_term_id` | integer |  | Ödeme koşulu |
| `commercial_partner_id` | integer |  | Cari hesabın sahibi olan ana şirket; bakiye raporlarında bunu kullanın |
| `partner_shipping_id` | integer |  | Teslimat adresi |
| `partner_bank_id` | integer |  | Ödemenin yapılacağı banka hesabı |
| `fiscal_position_id` | integer |  | Vergi ve hesap eşleme kuralı (mali konum) |
| `payment_reference` | varchar |  | Ödemede yazılacak açıklama |
| `currency_id` | integer |  | Belgenin para birimi |
| `invoice_currency_rate` | numeric |  | Belge kuru: 1 birim şirket parasının dövizdeki karşılığı |
| `amount_untaxed` | numeric |  | Vergi hariç tutar (belge para birimi, işaretsiz) |
| `amount_tax` | numeric |  | Vergi tutarı (belge para birimi, işaretsiz) |
| `amount_total` | numeric |  | Vergi dahil tutar (belge para birimi, işaretsiz) |
| `amount_residual` | numeric |  | Kalan tutar (belge para birimi, işaretsiz) |
| `amount_untaxed_signed` | numeric |  | Vergi hariç tutar (şirket para birimi, işaretli) |
| `amount_untaxed_in_currency_signed` | numeric |  | Vergi hariç tutar (belge para birimi, işaretli) |
| `amount_tax_signed` | numeric |  | Vergi tutarı (şirket para birimi, işaretli) |
| `amount_total_signed` | numeric |  | Vergi dahil tutar (şirket para birimi, işaretli); satış faturası artı, satış iadesi eksi |
| `amount_total_in_currency_signed` | numeric |  | Vergi dahil tutar (belge para birimi, işaretli) |
| `amount_residual_signed` | numeric |  | Kalan tutar (şirket para birimi, işaretli) |
| `payment_state` | varchar |  | Ödeme durumu (not_paid: Ödenmedi, in_payment: Ödeme sürecinde, paid: Ödendi, partial: Kısmen ödendi, reversed: Ters kayıtla kapandı, blocked: Engellendi, invoicing_legacy: Eski sürüm kaydı) |
| `reversed_entry_id` | integer |  | Ters çevirdiği belge; iade faturasında asıl fatura |
| `invoice_source_email` | varchar |  | Faturanın geldiği e-posta adresi |
| `invoice_partner_display_name` | varchar |  | Listede görünen cari adı |
| `is_manually_modified` | boolean |  | Elle değiştirildi mi? |
| `quick_edit_total_amount` | numeric |  | Hızlı girişte yazılan toplam |
| `narration` | text |  | Koşullar ve notlar |
| `is_move_sent` | boolean |  | Müşteriye gönderildi mi? |
| `invoice_user_id` | integer |  | Satış temsilcisi |
| `invoice_origin` | varchar |  | Kaynak belge numaraları (metin) |
| `invoice_incoterm_id` | integer |  | Teslim şekli (Incoterm) |
| `invoice_cash_rounding_id` | integer |  | Nakit yuvarlama yöntemi |
| `sending_data` | jsonb |  | Toplu gönderim bilgisi |
| `debit_origin_id` | integer |  | Borç dekontunun bağlı olduğu fatura [`account_debit_note` modülü] |
| `edi_state` | varchar |  | Elektronik belge durumu (to_send: Gönderilecek, sent: Gönderildi, to_cancel: İptal edilecek, cancelled: İptal edildi) [`account_edi` modülü] |
| `inventory_closing` | boolean |  | Stok değerleme kapanış fişi mi? |
| `closing_datetime` | timestamp |  | Stok kapanış zamanı [`stock_account` modülü] |
| `reversed_pos_order_id` | integer |  | Ters çevrilen satış noktası siparişi [`point_of_sale` modülü] |
| `repair_order_id` | integer |  | Onarım emri [`repair` modülü] |
| `pos_session_sales_id` | integer |  | Satışları bu belgede toplanan kasa oturumu [`point_of_sale` modülü] |
| `pos_session_refunds_id` | integer |  | İadeleri bu belgede toplanan kasa oturumu [`point_of_sale` modülü] |
| `pos_session_correction_id` | integer |  | Düzeltmesi bu belgede olan kasa oturumu [`point_of_sale` modülü] |
| `taxable_supply_date` | date |  | Vergiyi doğuran olayın tarihi |
| `import_source_attachment_id` | integer |  | İçeri alınan kaynak dosya |
| `document_tax_mode` | varchar |  | Satır fiyatları (tax_excluded: Vergi hariç, tax_included: Vergi dahil) |
| `has_grouped_lines` | boolean |  | Elektronik faturada satırlar gruplandı mı? [`account_edi_ubl_cii` modülü] |
| `withholding_total_amount_currency` | numeric |  | Hesaplanan stopaj (belge para birimi) [`l10n_account_withholding_tax` modülü] |
| `withholding_deducted_amount_currency` | numeric |  | Ödemelerde kesilen stopaj (belge para birimi) [`l10n_account_withholding_tax` modülü] |
| `sequence_number` | integer |  | Numaranın sayı bölümü |
| `qr_code_method` | varchar |  | QR kod yöntemi |
| `preferred_payment_method_line_id` | integer |  | Tercih edilen ödeme yöntemi |
| `incoterm_location` | varchar |  | Teslim şeklinde geçen yer |
| `team_id` | integer |  | Satış ekibi [`sale` modülü] |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) [`sale` modülü] |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) [`sale` modülü] |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) [`sale` modülü] |
| `utm_reference` | varchar |  | Pazarlama kaynağı olan kayıt (model,numara) [`sale` modülü] |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `company_id` | integer |  | Şirket |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_sale` modülü] |

**Boş olamaz:** `date`, `state`, `move_type`, `journal_id`, `auto_post`, `review_state`, `currency_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |
| `origin_payment_id` | [`account_payment`](#account_payment) | `account_payment.id` alanına eşit |
| `statement_line_id` | [`account_bank_statement_line`](#account_bank_statement_line) | `account_bank_statement_line.id` alanına eşit |
| `tax_cash_basis_rec_id` | [`account_partial_reconcile`](#account_partial_reconcile) | `account_partial_reconcile.id` alanına eşit |
| `tax_cash_basis_origin_move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `auto_post_origin_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `invoice_payment_term_id` | [`account_payment_term`](#account_payment_term) | `account_payment_term.id` alanına eşit |
| `commercial_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `partner_shipping_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |
| `fiscal_position_id` | [`account_fiscal_position`](#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `reversed_entry_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `invoice_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `invoice_incoterm_id` | [`account_incoterms`](#account_incoterms) | `account_incoterms.id` alanına eşit |
| `invoice_cash_rounding_id` | [`account_cash_rounding`](#account_cash_rounding) | `account_cash_rounding.id` alanına eşit |
| `debit_origin_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `reversed_pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |
| `repair_order_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | `repair_order.id` alanına eşit |
| `pos_session_sales_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `pos_session_refunds_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `pos_session_correction_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `import_source_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `preferred_payment_method_line_id` | [`account_payment_method_line`](#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_invoice_transaction_rel`](25-iliski-tablolari.md#account_invoice_transaction_rel) (`invoice_id`, `transaction_id` → [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction)); [`account_move__account_payment`](25-iliski-tablolari.md#account_move__account_payment) (`invoice_id`, `payment_id` → [`account_payment`](#account_payment)); [`adjusting_entries__account_move`](25-iliski-tablolari.md#adjusting_entries__account_move) (`move_id`, `adjusting_entry_move_id` → [`account_move`](#account_move)); [`refunded_invoices`](25-iliski-tablolari.md#refunded_invoices) (`refund_account_move`, `original_account_move` → [`account_move`](#account_move)); [`wip_move_production_rel`](25-iliski-tablolari.md#wip_move_production_rel) (`move_id`, `production_id` → [`mrp_production`](10-uretim.md#mrp_production))

## account_move_line

Muhasebe kalemleri (fiş ve fatura satırları)

> Odoo modeli `account.move.line`, `account` modülüyle gelir.

> Bir faturanın ürün, vergi ve cari satırlarının hepsi buradadır. Bölüm ve not satırlarının hesabı ve tutarı yoktur. Fatura ürün satırları için `display_type = 'product'`, bakiye ve mizan için `parent_state = 'posted'` koşulunu kullanın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | text |  | Satır açıklaması |
| `move_id` | integer |  | Bağlı olduğu belge |
| `product_id` | integer |  | Ürün varyantı |
| `partner_id` | integer |  | Cari kart |
| `date` | date |  | Muhasebe tarihi |
| `move_name` | varchar |  | Belge numarası (kopyası) |
| `parent_state` | varchar |  | Belgenin durumu (draft: Taslak, posted: Kaydedildi, cancel: İptal) |
| `ref` | varchar |  | Belgenin referansı |
| `account_id` | integer |  | Muhasebe hesabı |
| `company_currency_id` | integer |  | Şirketin para birimi; debit, credit ve balance bu para birimindedir |
| `currency_id` | integer |  | Satırın kendi para birimi |
| `debit` | numeric |  | Borç (şirket para birimi) |
| `credit` | numeric |  | Alacak (şirket para birimi) |
| `balance` | numeric |  | Borç eksi alacak (şirket para birimi) |
| `amount_currency` | numeric |  | Satırın kendi para biriminde tutar; borç artı, alacak eksi |
| `is_storno` | boolean |  | Eksi tutarlı ters kayıt mı? |
| `reconcile_model_id` | integer |  | Satırı oluşturan mutabakat kuralı |
| `payment_id` | integer |  | Kaynak ödeme |
| `statement_line_id` | integer |  | Kaynak banka hareketi |
| `statement_id` | integer |  | Banka ekstresi |
| `group_tax_id` | integer |  | Verginin bağlı olduğu grup vergi |
| `tax_line_id` | integer |  | Bu satır vergi satırıysa hangi vergi |
| `tax_group_id` | integer |  | Vergi grubu |
| `tax_base_amount` | numeric |  | Vergi satırının matrahı |
| `tax_repartition_line_id` | integer |  | Vergi satırını üreten dağıtım kuralı |
| `amount_residual` | numeric |  | Kapanmamış tutar (şirket para birimi) |
| `amount_residual_currency` | numeric |  | Kapanmamış tutar (satırın para birimi) |
| `reconciled` | boolean |  | Tamamen kapatıldı mı? |
| `full_reconcile_id` | integer |  | Tam kapama kaydı |
| `matching_number` | varchar |  | Eşleştirme numarası; P ile başlıyorsa kısmi kapamadır |
| `cogs_origin_id` | integer |  | Maliyet satırının bağlı olduğu fatura satırı |
| `date_maturity` | date |  | Vade tarihi |
| `discount_date` | date |  | Erken ödeme iskontosunun son günü |
| `discount_amount_currency` | numeric |  | Erken ödeme iskontolu tutar (satırın para birimi) |
| `discount_balance` | numeric |  | Erken ödeme iskontolu tutar (şirket para birimi) |
| `deductible_percentage` | double precision |  | Giderin kabul edilen yüzdesi |
| `display_type` | varchar |  | Satır türü (product: Ürün, tax: Vergi, payment_term: Cari (vade) satırı, cogs: Satılan malın maliyeti, discount: İskonto, rounding: Yuvarlama, epd: Erken ödeme iskontosu, line_section: Bölüm, line_subsection: Alt bölüm, line_note: Not, non_deductible_product: Kabul edilmeyen gider, non_deductible_product_total: Kabul edilmeyen gider toplamı, non_deductible_tax: Kabul edilmeyen vergi) |
| `product_uom_id` | integer |  | Satırın ölçü birimi |
| `quantity` | numeric |  | Miktar; satır biriminde ve işaretsiz |
| `no_followup` | boolean |  | Ödeme hatırlatmasına girmesin mi? |
| `is_imported` | boolean |  | İçeri alınan belgeden mi geldi? |
| `stock_move_id` | integer |  | Bağlı stok hareketi [`stock_account` modülü] |
| `is_landed_costs_line` | boolean |  | Ek maliyet satırı mı? [`stock_landed_costs` modülü] |
| `expense_id` | integer |  | Masraf kaydı [`hr_expense` modülü] |
| `vehicle_id` | integer |  | Araç [`account_fleet` modülü] |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `invoice_date` | date |  | Fatura tarihi |
| `extra_tax_data` | jsonb |  | Vergi hesabında kullanılan ek veriler |
| `collapse_composition` | boolean |  | Bölümün içeriği belgede gizlensin mi? |
| `collapse_prices` | boolean |  | Bölümdeki fiyatlar belgede gizlensin mi? |
| `price_unit` | double precision |  | Birim fiyat |
| `price_subtotal` | numeric |  | Vergi hariç satır tutarı |
| `price_total` | numeric |  | Vergi dahil satır tutarı |
| `discount` | double precision |  | İskonto yüzdesi |
| `pos_order_line_id` | integer |  | Satış noktası sipariş satırı [`point_of_sale` modülü] |
| `is_downpayment` | boolean |  | Avans satırı mı? [`purchase` modülü] |
| `purchase_line_id` | integer |  | Satınalma sipariş satırı [`purchase` modülü] |
| `repair_service_line_id` | integer |  | Onarım hizmet satırı [`repair` modülü] |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `move_id`, `currency_id`, `display_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `company_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `reconcile_model_id` | [`account_reconcile_model`](#account_reconcile_model) | `account_reconcile_model.id` alanına eşit |
| `payment_id` | [`account_payment`](#account_payment) | `account_payment.id` alanına eşit |
| `statement_line_id` | [`account_bank_statement_line`](#account_bank_statement_line) | `account_bank_statement_line.id` alanına eşit |
| `statement_id` | [`account_bank_statement`](#account_bank_statement) | `account_bank_statement.id` alanına eşit |
| `group_tax_id` | [`account_tax`](#account_tax) | `account_tax.id` alanına eşit |
| `tax_line_id` | [`account_tax`](#account_tax) | `account_tax.id` alanına eşit |
| `tax_group_id` | [`account_tax_group`](#account_tax_group) | `account_tax_group.id` alanına eşit |
| `tax_repartition_line_id` | [`account_tax_repartition_line`](#account_tax_repartition_line) | `account_tax_repartition_line.id` alanına eşit |
| `full_reconcile_id` | [`account_full_reconcile`](#account_full_reconcile) | `account_full_reconcile.id` alanına eşit |
| `cogs_origin_id` | [`account_move_line`](#account_move_line) | `account_move_line.id` alanına eşit |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | `hr_expense.id` alanına eşit |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | `pos_order_line.id` alanına eşit |
| `purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |
| `repair_service_line_id` | [`repair_service_line`](11-onarim-bakim.md#repair_service_line) | `repair_service_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_move_line_account_tax_rel`](25-iliski-tablolari.md#account_move_line_account_tax_rel) (`account_move_line_id`, `account_tax_id` → [`account_tax`](#account_tax)); [`account_account_tag_account_move_line_rel`](25-iliski-tablolari.md#account_account_tag_account_move_line_rel) (`account_move_line_id`, `account_account_tag_id` → [`account_account_tag`](#account_account_tag)); [`sale_order_line_invoice_rel`](25-iliski-tablolari.md#sale_order_line_invoice_rel) (`invoice_line_id`, `order_line_id` → [`sale_order_line`](05-satis.md#sale_order_line))

## account_account

Hesap planı

> Odoo modeli `account.account`, `account` modülüyle gelir.

> Hesap kodu `code` diye düz bir sütunda değildir; `code_store` içinde şirket numarasına göre saklanır: `code_store->>'1'`. Hesap birden çok şirkette kullanılabilir (`account_account_res_company_rel`).

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Hesap adı [çevrilebilir] |
| `code_store` | jsonb |  | Hesap kodu; anahtar kök şirketin numarası, değer koddur [şirkete göre] |
| `parent_id` | integer |  | Üst hesap |
| `account_type` | varchar |  | Hesap türü (asset_receivable: Ticari alacak, asset_cash: Banka ve kasa, asset_current: Dönen varlık, asset_non_current: Duran varlık, asset_prepayments: Peşin ödenen, asset_fixed: Maddi duran varlık, liability_payable: Ticari borç, liability_credit_card: Kredi kartı, liability_current: Kısa vadeli yükümlülük, liability_non_current: Uzun vadeli yükümlülük, equity: Özkaynak, equity_unaffected: Dönem kârı, equity_retained: Geçmiş yıl kârı, income: Gelir, income_other: Diğer gelir, expense: Gider, expense_other: Diğer gider, expense_depreciation: Amortisman, expense_direct_cost: Satışların maliyeti, off_balance: Nazım hesap) |
| `currency_id` | integer |  | Hesaba bağlanan para birimi; boşsa hepsi |
| `reconcile` | boolean |  | Kapama yapılabilir mi? |
| `non_trade` | boolean |  | Ticari olmayan alacak veya borç mu? |
| `account_stock_variation_id` | integer |  | Stok değişim hesabı |
| `account_stock_expense_id` | integer |  | Stok gider hesabı |
| `is_vehicle_account` | boolean |  | Araç seçimi zorunlu mu? [`account_fleet` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `note` | text |  | Not |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `account_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `account_stock_variation_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `account_stock_expense_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_account_tax_default_rel`](25-iliski-tablolari.md#account_account_tax_default_rel) (`account_id`, `tax_id` → [`account_tax`](#account_tax)); [`account_account_res_company_rel`](25-iliski-tablolari.md#account_account_res_company_rel) (`account_account_id`, `res_company_id` → [`res_company`](01-kisi-sirket-kullanici.md#res_company)); [`account_account_account_tag`](25-iliski-tablolari.md#account_account_account_tag) (`account_account_id`, `account_account_tag_id` → [`account_account_tag`](#account_account_tag))

## account_account_tag

Hesap ve vergi etiketleri

> Odoo modeli `account.account.tag`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `applicability` | varchar |  | Neye uygulanır? (accounts: Hesaplar, taxes: Vergiler, products: Ürünler) |
| `country_id` | integer |  | Ülke |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `applicability`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## account_journal

Yevmiyeler (satış, alış, banka, kasa)

> Odoo modeli `account.journal`, `account` modülüyle gelir.

> Her banka hesabı ve kasa ayrı bir yevmiyedir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Kısa kod |
| `type` | varchar |  | Tür (sale: Satış, purchase: Alış, cash: Kasa, bank: Banka, credit: Kredi kartı, general: Genel) |
| `default_account_id` | integer |  | Varsayılan hesap; banka ve kasada bakiyenin durduğu hesap |
| `suspense_account_id` | integer |  | Eşleşmemiş banka hareketlerinin geçici hesabı |
| `non_deductible_account_id` | integer |  | Kabul edilmeyen giderlerin hesabı |
| `restrict_mode_hash_table` | boolean |  | Kaydedilen belgeler değiştirilemez olsun mu? |
| `invoice_reference_type` | varchar |  | Ödeme açıklamasının türü (partner: Müşteriye göre, invoice: Faturaya göre) |
| `invoice_reference_model` | varchar |  | Ödeme açıklamasının biçimi. Değerler: `odoo`, `euro`, `number` |
| `currency_id` | integer |  | Yevmiyenin para birimi; boşsa şirketinki |
| `refund_sequence` | boolean |  | İadelere ayrı numara verilsin mi? |
| `payment_sequence` | boolean |  | Ödemelere ayrı numara verilsin mi? |
| `debit_sequence` | boolean |  | Borç dekontlarına ayrı numara verilsin mi? [`account_debit_note` modülü] |
| `sequence_override_regex` | text |  | Numara kalıbını değiştiren düzenli ifade |
| `bank_account_id` | integer |  | Yevmiyenin banka hesabı |
| `bank_statements_source` | varchar |  | Banka hareketlerinin kaynağı |
| `journal_group_id` | integer |  | Yevmiye grubu |
| `is_self_billing` | boolean |  | Alıcının kestiği faturalar için mi? |
| `show_on_dashboard` | boolean |  | Muhasebe panosunda gösterilsin mi? |
| `incoming_einvoice_notification_email` | varchar |  | Gelen e-fatura bildirimlerinin adresi |
| `check_sequence_id` | integer |  | Çek numara serisi [`account_check_printing` modülü] |
| `check_manual_sequencing` | boolean |  | Çek numarası elle mi verilir? [`account_check_printing` modülü] |
| `disable_dashboard_graph` | boolean |  | Panodaki grafik kapalı mı? |
| `bank_check_printing_layout` | varchar |  | Çek baskı tasarımı [`account_check_printing` modülü] |
| `alias_id` | integer |  | Bağlı e-posta takma adı |
| `invoice_template_pdf_report_id` | integer |  | Kullanılacak fatura çıktısı |
| `profit_account_id` | integer |  | Kâr hesabı |
| `loss_account_id` | integer |  | Zarar hesabı |
| `l10n_tr_default_sales_return_account_id` | integer |  | Türkiye için satıştan iade hesabı [`l10n_tr` modülü] |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `code`, `type`, `invoice_reference_type`, `invoice_reference_model`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `default_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `suspense_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `non_deductible_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `bank_account_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |
| `journal_group_id` | [`account_journal_group`](#account_journal_group) | `account_journal_group.id` alanına eşit |
| `check_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `invoice_template_pdf_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `profit_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `loss_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `l10n_tr_default_sales_return_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_edi_format_account_journal_rel`](25-iliski-tablolari.md#account_edi_format_account_journal_rel) (`account_journal_id`, `account_edi_format_id` → [`account_edi_format`](#account_edi_format))

## account_journal_group

Yevmiye grupları

> Odoo modeli `account.journal.group`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## account_payment

Ödeme ve tahsilatlar

> Odoo modeli `account.payment`, `account` modülüyle gelir.

> Muhasebe fişi `move_id` ile bağlıdır; hesap ayarına göre fiş oluşmayabilir. Hangi faturayı kapattığını `account_partial_reconcile` gösterir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ödeme numarası |
| `move_id` | integer |  | Muhasebe fişi |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `date` | date |  | Tarih |
| `state` | varchar |  | Durum (draft: Taslak, paid: Ödendi, reconciled: Bankayla eşleşti, canceled: İptal, rejected: Reddedildi) |
| `is_matched` | boolean |  | Banka hareketiyle eşleşti mi? |
| `is_reconciled` | boolean |  | Fatura ile kapatıldı mı? |
| `is_sent` | boolean |  | Gönderildi mi? |
| `partner_type` | varchar |  | Cari türü (customer: Müşteri, supplier: Tedarikçi) |
| `memo` | varchar |  | Açıklama |
| `destination_account_id` | integer |  | Karşı hesap (alıcılar veya satıcılar) |
| `outstanding_account_id` | integer |  | Bankaya geçene kadar beklediği hesap |
| `paired_internal_transfer_payment_id` | integer |  | Hesaplar arası transferde karşı ödeme |
| `transaction_uuid` | varchar |  | İşlem kimliği |
| `amount_company_currency_signed` | numeric |  | Şirket para biriminde işaretli tutar; tahsilat artı |
| `check_number` | varchar |  | Çek numarası [`account_check_printing` modülü] |
| `check_amount_in_words` | varchar |  | Yazıyla tutar [`account_check_printing` modülü] |
| `payment_transaction_id` | integer |  | Çevrim içi ödeme işlemi [`account_payment` modülü] |
| `payment_token_id` | integer |  | Kayıtlı kart [`account_payment` modülü] |
| `source_payment_id` | integer |  | İade edilen ödeme [`account_payment` modülü] |
| `pos_payment_method_id` | integer |  | Satış noktası ödeme yöntemi [`point_of_sale` modülü] |
| `return_partner_bank_id` | integer |  | İade ödemesinin yapılacağı banka hesabı |
| `withhold` | varchar |  | Stopaj işlemi (withhold_pay: Kes ve öde, withhold: Yalnızca kes, payment: Yalnızca öde) [`l10n_account_withholding_tax` modülü] |
| `force_outstanding_account_id` | integer |  | Yöntemin hesabı yerine kullanılan bekleme hesabı [`point_of_sale` modülü] |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `partner_bank_id` | integer |  | Banka hesabı |
| `payment_method_line_id` | integer |  | Yevmiyedeki ödeme yöntemi |
| `payment_method_id` | integer |  | Ödeme yöntemi |
| `amount` | numeric |  | Tutar |
| `payment_type` | varchar |  | Ödeme yönü (inbound: Tahsilat, outbound: Ödeme) |
| `payment_reference` | varchar |  | Ödeme açıklaması |
| `currency_id` | integer |  | Para birimi |
| `commercial_partner_id` | integer |  | Ticari ana kişi; alt adreslerde bağlı şirketi gösterir |
| `pos_session_id` | integer |  | Kasa oturumu [`point_of_sale` modülü] |
| `pos_order_id` | integer |  | Satış noktası siparişi [`pos_online_payment` modülü] |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `date`, `state`, `partner_type`, `journal_id`, `payment_type`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `destination_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `outstanding_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `paired_internal_transfer_payment_id` | [`account_payment`](#account_payment) | `account_payment.id` alanına eşit |
| `payment_transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | `payment_transaction.id` alanına eşit |
| `payment_token_id` | [`payment_token`](04-cevrimici-odeme.md#payment_token) | `payment_token.id` alanına eşit |
| `source_payment_id` | [`account_payment`](#account_payment) | `account_payment.id` alanına eşit |
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | `pos_payment_method.id` alanına eşit |
| `return_partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |
| `force_outstanding_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |
| `partner_bank_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | `res_partner_bank.id` alanına eşit |
| `payment_method_line_id` | [`account_payment_method_line`](#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |
| `payment_method_id` | [`account_payment_method`](#account_payment_method) | `account_payment_method.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `commercial_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_move__account_payment`](25-iliski-tablolari.md#account_move__account_payment) (`payment_id`, `invoice_id` → [`account_move`](#account_move))

## account_payment_method

Ödeme yöntemi türleri

> Odoo modeli `account.payment.method`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Teknik kod (ör. manual) |
| `payment_type` | varchar |  | Ödeme yönü (inbound: Tahsilat, outbound: Ödeme) |

**Boş olamaz:** `name`, `code`, `payment_type`

## account_payment_method_line

Yevmiyelere tanımlı ödeme yöntemleri

> Odoo modeli `account.payment.method.line`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `payment_account_id` | integer |  | Yöntemin geçici hesabı |
| `payment_provider_id` | integer |  | Çevrim içi ödeme sağlayıcısı [`account_payment` modülü] |
| `payment_method_id` | integer |  | Ödeme yöntemi |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `payment_method_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | `payment_provider.id` alanına eşit |
| `payment_method_id` | [`account_payment_method`](#account_payment_method) | `account_payment_method.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |

## account_payment_term

Ödeme koşulları

> Odoo modeli `account.payment.term`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `display_on_invoice` | boolean |  | Taksitler faturada gösterilsin mi? |
| `early_discount` | boolean |  | Erken ödeme iskontosu var mı? |
| `discount_percentage` | double precision |  | Erken ödeme iskonto yüzdesi |
| `discount_days` | integer |  | İskontonun geçerli olduğu gün sayısı |
| `early_pay_discount_computation` | varchar |  | İskontonun vergiye etkisi (included: Erken ödemede, excluded: Hiç, mixed: Her zaman) |
| `note` | jsonb |  | Not [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_payment_term_line

Ödeme koşulunun taksitleri

> Odoo modeli `account.payment.term.line`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `value` | varchar |  | Taksitin türü (percent: Yüzde, fixed: Sabit tutar) |
| `value_amount` | numeric |  | Yüzde veya tutar |
| `delay_type` | varchar |  | Vadenin hesaplanışı (days_after: Fatura tarihinden sonra, days_after_end_of_month: Ay sonundan sonra, days_after_end_of_next_month: Gelecek ay sonundan sonra, days_end_of_month_on_the: Ay sonu ve belirli gün) |
| `nb_days` | integer |  | Gün sayısı |
| `days_next_month` | varchar | 2 | Gelecek aydaki gün |
| `payment_id` | integer |  | Ödeme koşulu |

**Boş olamaz:** `value`, `delay_type`, `payment_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_id` | [`account_payment_term`](#account_payment_term) | `account_payment_term.id` alanına eşit |

## account_partial_reconcile

Kapamalar: bir borç kalemi ile bir alacak kaleminin eşleşmesi

> Odoo modeli `account.partial.reconcile`, `account` modülüyle gelir.

> Bir faturanın hangi ödemelerle kapandığını bulmak için kullanılır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `debit_move_id` | integer |  | Borç kalemi |
| `credit_move_id` | integer |  | Alacak kalemi |
| `amount` | numeric |  | Kapatılan tutar (şirket para birimi) |
| `exchange_move_id` | integer |  | Kur farkı fişi |
| `debit_currency_id` | integer |  | Borç kaleminin para birimi |
| `credit_currency_id` | integer |  | Alacak kaleminin para birimi |
| `debit_amount_currency` | numeric |  | Kapatılan tutar (borç kaleminin para birimi) |
| `credit_amount_currency` | numeric |  | Kapatılan tutar (alacak kaleminin para birimi) |
| `max_date` | date |  | İki kalemin geç olan tarihi; geçmişe dönük bakiyede kullanılır |
| `draft_caba_move_vals` | jsonb |  | Tahsilat esaslı vergi kaydının taslak değerleri |
| `full_reconcile_id` | integer |  | Tam kapama kaydı |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `debit_move_id`, `credit_move_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `debit_move_id` | [`account_move_line`](#account_move_line) | `account_move_line.id` alanına eşit |
| `credit_move_id` | [`account_move_line`](#account_move_line) | `account_move_line.id` alanına eşit |
| `exchange_move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `debit_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `credit_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `full_reconcile_id` | [`account_full_reconcile`](#account_full_reconcile) | `account_full_reconcile.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_full_reconcile

Tam kapama grupları

> Odoo modeli `account.full.reconcile`, `account` modülüyle gelir.

> Sistem alanları dışında sütunu yoktur; kalemler `account_move_line.full_reconcile_id` ile bağlanır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id` | integer |  | Kayıt numarası |

## account_bank_statement

Banka ve kasa ekstreleri

> Odoo modeli `account.bank.statement`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ekstre adı |
| `reference` | varchar |  | Dış referans |
| `date` | date |  | Son hareketin tarihi |
| `first_line_index` | varchar |  | İlk hareketin sıra anahtarı |
| `balance_start` | numeric |  | Açılış bakiyesi |
| `balance_end` | numeric |  | Hareketlerden hesaplanan kapanış bakiyesi |
| `balance_end_real` | numeric |  | Ekstrede yazan kapanış bakiyesi |
| `is_complete` | boolean |  | Hesaplanan bakiye ekstreyle tutuyor mu? |
| `is_statement_posted` | boolean |  | Bütün hareketleri kaydedildi mi? |
| `currency_id` | integer |  | Para birimi |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `company_id` | integer |  | Şirket |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_bank_statement_ir_attachment_rel`](25-iliski-tablolari.md#account_bank_statement_ir_attachment_rel) (`account_bank_statement_id`, `ir_attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment))

## account_bank_statement_line

Banka ve kasa hareketleri

> Odoo modeli `account.bank.statement.line`, `account` modülüyle gelir.

> Tarihi, durumu ve numarası `move_id` ile bağlı fiştedir.

> Odoo bu modelde `account.move` alanlarını da gösterir, ama onlar bu tabloda değil, `move_id` ile bağlı `account_move` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | Muhasebe fişi |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `employee_id` | integer |  | Çalışan [`pos_hr` modülü] |
| `payment_ref` | varchar |  | Bankadan gelen açıklama |
| `partner_name` | varchar |  | Karşı tarafın adı (metin) |
| `account_number` | varchar |  | Karşı tarafın hesap numarası |
| `transaction_type` | varchar |  | İşlem türü |
| `transaction_details` | jsonb |  | Bankadan gelen ayrıntılar |
| `amount` | numeric |  | Tutar (yevmiyenin para birimi); giriş artı, çıkış eksi |
| `amount_currency` | numeric |  | İşlemin kendi para biriminde tutar |
| `amount_residual` | double precision |  | Eşleşmemiş tutar |
| `internal_index` | varchar |  | Sıralama anahtarı |
| `is_reconciled` | boolean |  | Eşleştirildi mi? |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) |
| `statement_id` | integer |  | Banka ekstresi |
| `currency_id` | integer |  | Para birimi |
| `foreign_currency_id` | integer |  | İşlemin kendi para birimi |
| `pos_session_id` | integer |  | Kasa oturumu [`point_of_sale` modülü] |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `move_id`, `journal_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `journal_id` | [`account_journal`](#account_journal) | `account_journal.id` alanına eşit |
| `statement_id` | [`account_bank_statement`](#account_bank_statement) | `account_bank_statement.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `foreign_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_payment_account_bank_statement_line_rel`](25-iliski-tablolari.md#account_payment_account_bank_statement_line_rel) (`account_bank_statement_line_id`, `account_payment_id` → [`account_payment`](#account_payment))

## account_reconcile_model

Banka mutabakat kuralları

> Odoo modeli `account.reconcile.model`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `trigger` | varchar |  | Çalışma biçimi (manual: Elle, auto_reconcile: Otomatik) |
| `next_activity_type_id` | integer |  | Eşleşince açılacak aktivite |
| `can_be_proposed` | boolean |  | Öneri olarak gösterilsin mi? |
| `mapped_partner_id` | integer |  | Atanacak cari |
| `match_amount` | varchar |  | Tutar koşulu (lower: En çok, greater: En az, between: Arasında) |
| `match_amount_min` | double precision |  | En düşük tutar |
| `match_amount_max` | double precision |  | En yüksek tutar |
| `match_label` | varchar |  | Açıklama koşulu (contains: İçerir, not_contains: İçermez, match_regex: Düzenli ifade) |
| `match_label_param` | varchar |  | Aranan metin |
| `payment_tolerance` | double precision |  | Kabul edilen ödeme farkı |
| `payment_tolerance_type` | varchar |  | Farkın türü (amount: Tutar, percentage: Yüzde) |
| `matching_order` | varchar |  | Eşleştirme sırası (new_first: Önce yeni, old_first: Önce eski) |
| `rule_type` | varchar |  | Kural türü (matching_rule: Eşleştirme, reco_model: Hazır karşı kayıt) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `trigger`, `payment_tolerance`, `payment_tolerance_type`, `matching_order`, `sequence`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `next_activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `mapped_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_journal_account_reconcile_model_rel`](25-iliski-tablolari.md#account_journal_account_reconcile_model_rel) (`account_reconcile_model_id`, `account_journal_id` → [`account_journal`](#account_journal)); [`account_reconcile_model_res_partner_rel`](25-iliski-tablolari.md#account_reconcile_model_res_partner_rel) (`account_reconcile_model_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## account_reconcile_model_line

Mutabakat kuralının karşı kayıt satırları

> Odoo modeli `account.reconcile.model.line`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `model_id` | integer |  | Mutabakat kuralı |
| `amount_type` | varchar |  | Tutarın hesaplanışı (fixed: Sabit, percentage: Kalanın yüzdesi, percentage_st_line: İşlemin yüzdesi, regex: Açıklamadan) |
| `amount_string` | varchar |  | Tutar veya kalıp (metin) |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `account_id` | integer |  | Muhasebe hesabı |
| `label` | jsonb |  | Etiket [çevrilebilir] |
| `amount` | double precision |  | Tutar |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `amount_type`, `amount_string`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `model_id` | [`account_reconcile_model`](#account_reconcile_model) | `account_reconcile_model.id` alanına eşit |
| `account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_reconcile_model_line_account_tax_rel`](25-iliski-tablolari.md#account_reconcile_model_line_account_tax_rel) (`account_reconcile_model_line_id`, `account_tax_id` → [`account_tax`](#account_tax))

## account_tax

Vergiler

> Odoo modeli `account.tax`, `account` modülüyle gelir.

> Tevkifatlı KDV gibi vergiler çoğunlukla birden çok verginin grubudur (`amount_type = 'group'`).

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Vergi adı [çevrilebilir] |
| `type_tax_use` | varchar |  | Kullanım yeri (sale: Satış, purchase: Alış, none: Yalnızca grup içinde) |
| `tax_scope` | varchar |  | Kapsamı (service: Hizmet, consu: Mal) |
| `amount_type` | varchar |  | Hesaplama yöntemi (percent: Yüzde, fixed: Sabit tutar, group: Vergi grubu, division: Fiyata dahil yüzde, code: Formül) |
| `amount` | numeric |  | Oran veya tutar (yüzde 20 için 20) |
| `invoice_label` | jsonb |  | Faturada yazan ad [çevrilebilir] |
| `price_include_override` | varchar |  | Fiyat (tax_included: Vergi dahil, tax_excluded: Vergi hariç) |
| `include_base_amount` | boolean |  | Sonraki vergilerin matrahına eklensin mi? |
| `is_base_affected` | boolean |  | Önceki vergiler matrahını etkiler mi? |
| `analytic` | boolean |  | Analitik maliyete girsin mi? |
| `cash_basis_transition_account_id` | integer |  | Tahsilat esaslı verginin bekleme hesabı |
| `invoice_legal_notes` | jsonb |  | Faturaya yazılan yasal not [çevrilebilir] |
| `ubl_cii_tax_category_code` | varchar |  | Elektronik faturadaki vergi kategori kodu. Değerler: `AE`, `E`, `S`, `Z`, `G`, `O`, `K`, `L`, `M`, `B` [`account_edi_ubl_cii` modülü] |
| `ubl_cii_tax_exemption_reason` | varchar |  | İstisna açıklaması [`account_edi_ubl_cii` modülü] |
| `ubl_cii_tax_exemption_reason_code` | varchar |  | İstisna kodu [`account_edi_ubl_cii` modülü] |
| `is_withholding_tax` | boolean |  | Stopaj mı? Ödeme sırasında kesilen vergi [`l10n_account_withholding_tax` modülü] |
| `withholding_sequence_id` | integer |  | Stopaj belgesi numara serisi [`l10n_account_withholding_tax` modülü] |
| `is_domestic` | boolean |  | Yurt içi mi? |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `tax_group_id` | integer |  | Vergi grubu |
| `tax_exigibility` | varchar |  | Verginin doğduğu an (on_invoice: Faturada, on_payment: Ödemede) |
| `country_id` | integer |  | Ülke |
| `formula` | text |  | Hesaplama formülü [`account_tax_python` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `type_tax_use`, `amount_type`, `amount`, `tax_group_id`, `country_id`, `company_id`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cash_basis_transition_account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `withholding_sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | `ir_sequence.id` alanına eşit |
| `tax_group_id` | [`account_tax_group`](#account_tax_group) | `account_tax_group.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_fiscal_position_account_tax_rel`](25-iliski-tablolari.md#account_fiscal_position_account_tax_rel) (`account_tax_id`, `account_fiscal_position_id` → [`account_fiscal_position`](#account_fiscal_position)); [`account_tax_alternatives`](25-iliski-tablolari.md#account_tax_alternatives) (`dest_tax_id`, `src_tax_id` → [`account_tax`](#account_tax)); [`account_tax_filiation_rel`](25-iliski-tablolari.md#account_tax_filiation_rel) (`parent_tax`, `child_tax` → [`account_tax`](#account_tax)); [`account_move_line_account_tax_rel`](25-iliski-tablolari.md#account_move_line_account_tax_rel) (`account_tax_id`, `account_move_line_id` → [`account_move_line`](#account_move_line)); [`account_reconcile_model_line_account_tax_rel`](25-iliski-tablolari.md#account_reconcile_model_line_account_tax_rel) (`account_tax_id`, `account_reconcile_model_line_id` → [`account_reconcile_model_line`](#account_reconcile_model_line)); [`expense_tax`](25-iliski-tablolari.md#expense_tax) (`tax_id`, `expense_id` → [`hr_expense`](14-calisan.md#hr_expense)); [`account_tax_pos_order_line_rel`](25-iliski-tablolari.md#account_tax_pos_order_line_rel) (`account_tax_id`, `pos_order_line_id` → [`pos_order_line`](17-satis-noktasi.md#pos_order_line)); [`account_tax_purchase_order_line_rel`](25-iliski-tablolari.md#account_tax_purchase_order_line_rel) (`account_tax_id`, `purchase_order_line_id` → [`purchase_order_line`](07-satinalma.md#purchase_order_line))

## account_tax_group

Vergi grupları (belgedeki toplam satırları)

> Odoo modeli `account.tax.group`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `preceding_subtotal` | jsonb |  | Bu gruptan önce yazılan ara toplam adı [çevrilebilir] |
| `pos_receipt_label` | varchar |  | Kasa fişindeki kısa ad |
| `country_id` | integer |  | Ülke |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_tax_repartition_line

Vergi dağıtım satırları: verginin hangi hesaba, hangi oranda yazılacağı

> Odoo modeli `account.tax.repartition.line`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `factor_percent` | numeric |  | Verginin yüzde kaçının bu satıra yazılacağı |
| `repartition_type` | varchar |  | Dayanağı (base: Matrah, tax: Vergi) |
| `document_type` | varchar |  | Belge (invoice: Fatura, refund: İade) |
| `tax_id` | integer |  | Vergi |
| `use_in_tax_closing` | boolean |  | KDV kapanış fişine girsin mi? |
| `account_id` | integer |  | Muhasebe hesabı |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `factor_percent`, `repartition_type`, `document_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tax_id` | [`account_tax`](#account_tax) | `account_tax.id` alanına eşit |
| `account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_account_tag_account_tax_repartition_line_rel`](25-iliski-tablolari.md#account_account_tag_account_tax_repartition_line_rel) (`account_tax_repartition_line_id`, `account_account_tag_id` → [`account_account_tag`](#account_account_tag))

## account_fiscal_position

Mali konumlar: vergi ve hesap eşleme kuralları

> Odoo modeli `account.fiscal.position`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `auto_apply` | boolean |  | Kendiliğinden uygulansın mı? |
| `vat_required` | boolean |  | Vergi numarası gerekli mi? |
| `country_group_id` | integer |  | Ülke grubu |
| `zip_from` | varchar |  | Posta kodu aralığının başı |
| `zip_to` | varchar |  | Posta kodu aralığının sonu |
| `foreign_vat` | varchar |  | Yabancı ülkedeki vergi numarası |
| `note` | jsonb |  | Not [çevrilebilir] |
| `country_id` | integer |  | Ülke |
| `is_domestic` | boolean |  | Yurt içi mi? |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | `res_country_group.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_fiscal_position_account_tax_rel`](25-iliski-tablolari.md#account_fiscal_position_account_tax_rel) (`account_fiscal_position_id`, `account_tax_id` → [`account_tax`](#account_tax)); [`account_fiscal_position_res_country_state_rel`](25-iliski-tablolari.md#account_fiscal_position_res_country_state_rel) (`account_fiscal_position_id`, `res_country_state_id` → [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state))

## account_fiscal_position_account

Mali konumun hesap eşlemeleri

> Odoo modeli `account.fiscal.position.account`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `position_id` | integer |  | Mali konum |
| `account_src_id` | integer |  | Üründeki hesap |
| `account_dest_id` | integer |  | Yerine kullanılacak hesap |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `position_id`, `account_src_id`, `account_dest_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `position_id` | [`account_fiscal_position`](#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `account_src_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `account_dest_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_cash_rounding

Nakit yuvarlama yöntemleri

> Odoo modeli `account.cash.rounding`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `strategy` | varchar |  | Uygulama biçimi (biggest_tax: En yüksek vergiye, add_invoice_line: Ayrı satıra) |
| `rounding` | double precision |  | Yuvarlama hassasiyeti (ör. 0,01) |
| `rounding_method` | varchar |  | Yuvarlama yönü (UP: Yukarı, DOWN: Aşağı, HALF-UP: En yakına) |
| `profit_account_id` | jsonb |  | Kâr hesabı [şirkete göre] |
| `loss_account_id` | jsonb |  | Zarar hesabı [şirkete göre] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `strategy`, `rounding`, `rounding_method`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `profit_account_id` | [`account_account`](#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `loss_account_id` | [`account_account`](#account_account) | Şirkete göre jsonb içindeki değer `account_account.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_cash_rounding_res_currency_rel`](25-iliski-tablolari.md#account_cash_rounding_res_currency_rel) (`account_cash_rounding_id`, `res_currency_id` → [`res_currency`](01-kisi-sirket-kullanici.md#res_currency)); [`account_cash_rounding_res_partner_category_rel`](25-iliski-tablolari.md#account_cash_rounding_res_partner_category_rel) (`account_cash_rounding_id`, `res_partner_category_id` → [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category)); [`account_cash_rounding_account_payment_method_line_rel`](25-iliski-tablolari.md#account_cash_rounding_account_payment_method_line_rel) (`account_cash_rounding_id`, `account_payment_method_line_id` → [`account_payment_method_line`](#account_payment_method_line))

## account_incoterms

Teslim şekilleri (Incoterms)

> Odoo modeli `account.incoterms`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar | 3 | Üç harfli kod (ör. FOB) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `code`

## account_lock_exception

Kilit tarihi istisnaları

> Odoo modeli `account.lock_exception`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `reason` | varchar |  | Gerekçe |
| `lock_date_field` | varchar |  | Hangi kilit tarihi. Değerler: `fiscalyear_lock_date`, `tax_lock_date`, `sale_lock_date`, `purchase_lock_date` |
| `lock_date` | date |  | İstisnada geçerli tarih |
| `company_lock_date` | date |  | Şirketin o andaki kilit tarihi |
| `end_datetime` | timestamp |  | Bitiş zamanı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `lock_date_field`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_report

Mali rapor tanımları

> Odoo modeli `account.report`, `account` modülüyle gelir.

> Tanımlar Community sürümünde bulunur. Bu tanımları ekranda gösteren rapor motoru Enterprise'dadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Rapor adı [çevrilebilir] |
| `root_report_id` | integer |  | Türetildiği ana rapor |
| `use_sections` | boolean |  | Birden çok rapordan mı oluşuyor? |
| `only_tax_exigible` | boolean |  | Yalnızca doğmuş vergiler mi? |
| `availability_condition` | varchar |  | Görünme koşulu (country: Ülke, coa: Hesap planı, always: Her zaman, consolidation: Konsolidasyon) |
| `load_more_limit` | integer |  | Bir seferde yüklenen satır sayısı |
| `integer_rounding` | varchar |  | Tam sayıya yuvarlama. Değerler: `HALF-UP`, `UP`, `DOWN` |
| `default_opening_date_filter` | varchar |  | Açılıştaki tarih aralığı. Değerler: `this_year`, `this_quarter`, `this_month`, `today`, `previous_month`, `previous_quarter`, `previous_year`, `this_return_period`, `previous_return_period` |
| `filter_date_range` | boolean |  | Tarih aralığı seçilebilsin mi? |
| `filter_show_draft` | boolean |  | Taslaklar seçilebilsin mi? |
| `filter_journals` | boolean |  | Yevmiye seçilebilsin mi? |
| `filter_partner` | boolean |  | Cari seçilebilsin mi? |
| `active_fallback` | boolean |  | Etkinlik seçimi boşken kullanılan değer |
| `active_selection` | jsonb |  | Şirkete göre etkin mi?. Değerler: `False`, `True` [şirkete göre] |
| `search_bar` | boolean |  | Arama kutusu olsun mu? |
| `allow_foreign_vat` | boolean |  | Yabancı vergi numarası için kullanılabilir mi? |
| `use_fiscal_periods` | boolean |  | Mali dönemler kullanılsın mı? |
| `currency_translation` | varchar |  | Kur çevrimi (current: Güncel kur, cta: Çevrim farkı hesabıyla) |
| `enable_snapshots` | boolean |  | Raporun anlık kopyası saklanabilir mi? |
| `filter_multi_company` | varchar |  | Çok şirket seçimi (selector: Şirket seçici, tax_units: Vergi birimleri) |
| `filter_unreconciled` | boolean |  | Yalnızca açık kalemler seçilebilsin mi? |
| `filter_unfold_all` | boolean |  | Bütün satırlar açılabilsin mi? |
| `filter_hide_0_lines` | varchar |  | Sıfır satırları gizleme (by_default: Açık gelir, optional: İsteğe bağlı, never: Yok) |
| `filter_period_comparison` | boolean |  | Dönem karşılaştırması olsun mu? |
| `filter_growth_comparison` | boolean |  | Büyüme oranı gösterilsin mi? |
| `filter_line_comparison` | boolean |  | Satırlar karşılaştırılabilsin mi? |
| `filter_hierarchy` | varchar |  | Hesap hiyerarşisi (by_default: Açık gelir, optional: İsteğe bağlı, never: Yok) |
| `filter_account_type` | varchar |  | Hesap türü seçimi (both: Alacak ve borç, payable: Borç, receivable: Alacak, disabled: Kapalı) |
| `filter_aml_ir_filters` | boolean |  | Kayıtlı aramalar kullanılabilsin mi? |
| `filter_budgets` | boolean |  | Bütçe seçilebilsin mi? |
| `groupby` | varchar |  | Gruplama alanı |
| `user_groupby` | varchar |  | Kullanıcının seçtiği gruplama |
| `chart_template` | varchar |  | Kullanılan hesap planı şablonu |
| `country_id` | integer |  | Ülke |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `root_report_id` | [`account_report`](#account_report) | `account_report.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_report_section_rel`](25-iliski-tablolari.md#account_report_section_rel) (`main_report_id`, `sub_report_id` → [`account_report`](#account_report))

## account_report_line

Mali rapor satırları

> Odoo modeli `account.report.line`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Formüllerde kullanılan satır kodu |
| `hierarchy_level` | integer |  | Düzey |
| `foldability` | varchar |  | Açılıp kapanma biçimi. Değerler: `always_unfolded`, `never_unfolded`, `foldable` |
| `print_on_new_page` | boolean |  | Yeni sayfada başlasın mı? |
| `hide_if_zero` | boolean |  | Sıfırsa gizlensin mi? |
| `horizontal_split_side` | varchar |  | Yan yana gösterimde yeri (left: Sol, right: Sağ) |
| `action_id` | integer |  | Satıra tıklayınca açılan işlem |
| `report_id` | integer |  | Rapor |
| `parent_id` | integer |  | Üst kayıt |
| `groupby` | varchar |  | Gruplama alanı |
| `user_groupby` | varchar |  | Kullanıcının seçtiği gruplama |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `hierarchy_level`, `report_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `action_id` | [`ir_actions`](24-sistem.md#ir_actions) | `ir_actions.id` alanına eşit |
| `report_id` | [`account_report`](#account_report) | `account_report.id` alanına eşit |
| `parent_id` | [`account_report_line`](#account_report_line) | `account_report_line.id` alanına eşit |

## account_report_expression

Mali rapor satırlarının hesaplama ifadeleri

> Odoo modeli `account.report.expression`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `report_line_id` | integer |  | Rapor satırı |
| `engine` | varchar |  | Hesaplama yöntemi (domain: Odoo süzgeci, tax_tags: Vergi etiketleri, aggregation: Diğer formüller, account_codes: Hesap kodu ön eki, external: Dış değer, custom: Özel işlev, text: Metin, reference: Kayıt) |
| `subformula` | text |  | Ek formül |
| `date_scope` | varchar |  | Tarih kapsamı. Değerler: `from_beginning`, `from_fiscalyear`, `to_beginning_of_fiscalyear`, `to_beginning_of_period`, `strict_range`, `previous_return_period` |
| `green_on_positive` | boolean |  | Artış olumlu mu? |
| `auditable` | boolean |  | Ayrıntısı açılabilir mi? |
| `carryover_target` | varchar |  | Sonraki döneme devir hedefi |
| `label` | varchar |  | Etiket |
| `formula` | text |  | Hesaplama formülü |
| `figure_type` | varchar |  | Değerin gösterim biçimi. Değerler: `monetary`, `percentage`, `integer`, `float`, `date`, `datetime`, `boolean`, `string`, `many2one` |
| `blank_if_zero` | boolean |  | Sıfırsa boş gösterilsin mi? |

**Boş olamaz:** `report_line_id`, `engine`, `date_scope`, `label`, `formula`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `report_line_id` | [`account_report_line`](#account_report_line) | `account_report_line.id` alanına eşit |

## account_report_column

Mali rapor sütunları

> Odoo modeli `account.report.column`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Sütun başlığı [çevrilebilir] |
| `expression_label` | varchar |  | Gösterilen ifadenin etiketi |
| `sortable` | boolean |  | Sıralanabilir mi? |
| `custom_audit_action_id` | integer |  | Hücreye tıklayınca açılan özel ekran |
| `report_id` | integer |  | Rapor |
| `figure_type` | varchar |  | Değerin gösterim biçimi. Değerler: `monetary`, `percentage`, `integer`, `float`, `date`, `datetime`, `boolean`, `string`, `many2one` |
| `blank_if_zero` | boolean |  | Sıfırsa boş gösterilsin mi? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `expression_label`, `report_id`, `figure_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `custom_audit_action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | `ir_act_window.id` alanına eşit |
| `report_id` | [`account_report`](#account_report) | `account_report.id` alanına eşit |

## account_report_external_value

Mali raporlara elle girilen veya devreden değerler

> Odoo modeli `account.report.external.value`, `account` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `date` | date |  | Tarih |
| `text_value` | varchar |  | Metin değer |
| `target_report_expression_id` | integer |  | Hedef ifade |
| `carryover_origin_expression_label` | varchar |  | Devreden değerin geldiği ifade |
| `carryover_origin_report_line_id` | integer |  | Devreden değerin geldiği satır |
| `value` | double precision |  | Değer |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `date`, `target_report_expression_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `target_report_expression_id` | [`account_report_expression`](#account_report_expression) | `account_report_expression.id` alanına eşit |
| `carryover_origin_report_line_id` | [`account_report_line`](#account_report_line) | `account_report_line.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_edi_format

Elektronik belge biçimleri

> Odoo modeli `account.edi.format`, `account_edi` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Biçimin kodu |

**Boş olamaz:** `code`

## account_edi_document

Belgelerin elektronik gönderim kayıtları

> Odoo modeli `account.edi.document`, `account_edi` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | Muhasebe belgesi |
| `state` | varchar |  | Durum (to_send: Gönderilecek, sent: Gönderildi, to_cancel: İptal edilecek, cancelled: İptal edildi) |
| `edi_format_id` | integer |  | Biçim |
| `attachment_id` | integer |  | Oluşan dosya |
| `error` | text |  | Son hata |
| `blocking_level` | varchar |  | Hatanın düzeyi (info: Bilgi, warning: Uyarı, error: Hata) |

**Boş olamaz:** `move_id`, `edi_format_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |
| `edi_format_id` | [`account_edi_format`](#account_edi_format) | `account_edi_format.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## account_edi_proxy_client_user

Elektronik belge aracı sunucusu kullanıcıları

> Odoo modeli `account_edi_proxy_client.user`, `account_edi_proxy_client` modülüyle gelir.

> Bağlantı anahtarları içerir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edi_identification` | varchar |  | Şirketin elektronik belge kimliği |
| `edi_mode` | varchar |  | Çalışma ortamı (prod: Gerçek, test: Deneme, demo: Gösterim) |
| `is_token_out_of_sync` | boolean |  | Bağlantı anahtarı eşitlenmemiş mi? |
| `id_client` | varchar |  | Aracı sunucudaki kullanıcı kimliği |
| `refresh_token` | varchar |  | Yenileme anahtarı (gizli) |
| `token_sync_version` | integer |  | Anahtar eşitleme sürümü |
| `private_key_id` | integer |  | Özel anahtar |
| `proxy_type` | varchar |  | Kimlik türü |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `edi_identification`, `id_client`, `private_key_id`, `proxy_type`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `private_key_id` | [`certificate_key`](24-sistem.md#certificate_key) | `certificate_key.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_peppol_clarification

Peppol yanıtlarında kullanılan açıklama kodları

> Odoo modeli `account.peppol.clarification`, `account_peppol` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `code` | varchar |  | Kod |
| `list_identifier` | varchar |  | Kod listesi. Değerler: `OPStatusReason`, `OPStatusAction` |
| `description` | varchar |  | Açıklama |

## account_peppol_response

Peppol belge yanıtları

> Odoo modeli `account.peppol.response`, `account_peppol` modülüyle gelir.

> Türkiye'de kullanılan e-Fatura ile ilgisi yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | Muhasebe belgesi |
| `response_code` | varchar |  | Yanıt (AB: Alındı, IP: İşleniyor, UQ: Soru var, CA: Koşullu kabul, RE: Ret, AP: Onay, PD: Ödendi) |
| `peppol_message_uuid` | varchar |  | Peppol mesaj kimliği |
| `peppol_state` | varchar |  | Gönderim durumu. Değerler: `processing`, `done`, `error`, `not_serviced` |

**Boş olamaz:** `response_code`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](#account_move) | `account_move.id` alanına eşit |

## account_payment_withholding_line

Ödemelerde kesilen stopaj satırları

> Odoo modeli `account.payment.withholding.line`, `l10n_account_withholding_tax` modülüyle gelir.

> Community'de stopaj, `l10n_account_withholding_tax` modülüyle ödeme sırasında kesilir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Stopaj belgesi numarası |
| `payment_id` | integer |  | Ödeme |
| `tax_id` | integer |  | Stopaj vergisi |
| `base_amount` | numeric |  | Stopaj matrahı |
| `amount` | numeric |  | Kesilen stopaj |
| `account_id` | integer |  | Muhasebe hesabı |
| `source_base_amount_currency` | numeric |  | Belgeden gelen matrah (belge para birimi) |
| `source_base_amount` | numeric |  | Belgeden gelen matrah (şirket para birimi) |
| `source_tax_amount_currency` | numeric |  | Belgeden gelen stopaj (belge para birimi) |
| `source_tax_amount` | numeric |  | Belgeden gelen stopaj (şirket para birimi) |
| `source_currency_id` | integer |  | Belgenin para birimi |
| `source_tax_id` | integer |  | Belgedeki stopaj vergisi |
| `placeholder_type` | varchar |  | Numaranın kaynağı (given_by_sequence: Numara serisi, given_by_name: Yazılan ad, not_defined: Belirsiz) |
| `previous_placeholder_type` | varchar |  | Numaranın önceki kaynağı (given_by_sequence: Numara serisi, given_by_name: Yazılan ad, not_defined: Belirsiz) |
| `placeholder_value` | varchar |  | Verilecek numaranın ön gösterimi |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `payment_id`, `tax_id`, `account_id`, `placeholder_type`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_id` | [`account_payment`](#account_payment) | `account_payment.id` alanına eşit |
| `tax_id` | [`account_tax`](#account_tax) | `account_tax.id` alanına eşit |
| `account_id` | [`account_account`](#account_account) | `account_account.id` alanına eşit |
| `source_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `source_tax_id` | [`account_tax`](#account_tax) | `account_tax.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
