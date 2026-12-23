# Çoktan Çoğa İlişki Tabloları Modülü

[← Ana sayfa](../README.md) · 328 tablo

Odoo'da Many2many alanlar tabloda sütun değildir; her biri yalnızca iki numara tutan ayrı bir tablodur. Bu tablolarda `id`, `create_date` gibi sistem alanları yoktur. Rehberdeki tabloları birbirine bağlayan bütün ilişki tabloları buradadır.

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
| [`account_account_tag_product_template_rel`](#account_account_tag_product_template_rel) | Ürünlerin hesap etiketleri | 2 |
| [`account_analytic_account_mrp_bom_rel`](#account_analytic_account_mrp_bom_rel) | Analitik hesaba bağlı reçeteler | 2 |
| [`account_analytic_account_mrp_production_rel`](#account_analytic_account_mrp_production_rel) | Analitik hesaba bağlı üretim emirleri | 2 |
| [`account_analytic_account_mrp_workcenter_rel`](#account_analytic_account_mrp_workcenter_rel) | İş merkezi maliyetinin yazıldığı analitik hesaplar | 2 |
| [`account_analytic_line_stock_move_rel`](#account_analytic_line_stock_move_rel) | Stok hareketlerinden doğan analitik kayıtlar | 2 |
| [`account_bank_statement_ir_attachment_rel`](#account_bank_statement_ir_attachment_rel) | Banka ekstrelerine eklenen dosyalar | 2 |
| [`account_cash_rounding_account_payment_method_line_rel`](#account_cash_rounding_account_payment_method_line_rel) | Nakit yuvarlamanın geçerli olduğu ödeme yöntemleri | 2 |
| [`account_cash_rounding_res_currency_rel`](#account_cash_rounding_res_currency_rel) | Nakit yuvarlamanın geçerli olduğu para birimleri | 2 |
| [`account_cash_rounding_res_partner_category_rel`](#account_cash_rounding_res_partner_category_rel) | Nakit yuvarlamanın geçerli olduğu kişi etiketleri | 2 |
| [`account_edi_format_account_journal_rel`](#account_edi_format_account_journal_rel) | Yevmiyelerde kullanılan elektronik belge biçimleri | 2 |
| [`account_fiscal_position_pos_config_rel`](#account_fiscal_position_pos_config_rel) | Kasada seçilebilen mali konumlar | 2 |
| [`account_fiscal_position_res_country_state_rel`](#account_fiscal_position_res_country_state_rel) | Mali konumun geçerli olduğu iller | 2 |
| [`account_journal_account_reconcile_model_rel`](#account_journal_account_reconcile_model_rel) | Mutabakat kuralının geçerli olduğu yevmiyeler | 2 |
| [`account_payment_method_line_res_company_rel`](#account_payment_method_line_res_company_rel) | Şirket masraflarında kullanılabilen ödeme yöntemleri | 2 |
| [`account_reconcile_model_line_account_tax_rel`](#account_reconcile_model_line_account_tax_rel) | Mutabakat karşı kaydındaki vergiler | 2 |
| [`account_reconcile_model_res_partner_rel`](#account_reconcile_model_res_partner_rel) | Mutabakat kuralının geçerli olduğu cariler | 2 |
| [`account_report_section_rel`](#account_report_section_rel) | Birleşik mali raporun alt raporları | 2 |
| [`account_tax_alternatives`](#account_tax_alternatives) | Mali konumda birbirinin yerine geçen vergiler | 2 |
| [`account_tax_sale_order_template_line_rel`](#account_tax_sale_order_template_line_rel) | Teklif şablonu satırlarındaki vergiler | 2 |
| [`activity_attachment_rel`](#activity_attachment_rel) | Aktivitelere eklenen dosyalar | 2 |
| [`adjusting_entries__account_move`](#adjusting_entries__account_move) | Dönem kaydırma fişleri ile asıl belgeleri | 2 |
| [`badge_unlocked_definition_rel`](#badge_unlocked_definition_rel) | Rozetin hedef tanımları | 2 |
| [`base_automation_ir_model_fields_rel`](#base_automation_ir_model_fields_rel) | Otomasyonu tetikleyen alanlar | 2 |
| [`base_automation_onchange_fields_rel`](#base_automation_onchange_fields_rel) | Ekranda değişince otomasyonu çalıştıran alanlar | 2 |
| [`blog_post_blog_tag_rel`](#blog_post_blog_tag_rel) | Blog yazılarının etiketleri | 2 |
| [`calendar_alarm_calendar_event_rel`](#calendar_alarm_calendar_event_rel) | Toplantıların hatırlatmaları | 2 |
| [`card_campaign_card_campaign_tag_rel`](#card_campaign_card_campaign_tag_rel) | Kart kampanyalarının etiketleri | 2 |
| [`chatbot_script_answer_chatbot_script_step_rel`](#chatbot_script_answer_chatbot_script_step_rel) | Sohbet robotu adımını açan yanıtlar | 2 |
| [`chatbot_script_step_im_livechat_expertise_rel`](#chatbot_script_step_im_livechat_expertise_rel) | Aktarma adımında aranan uzmanlıklar | 2 |
| [`crm_iap_lead_industry_crm_iap_lead_mining_request_rel`](#crm_iap_lead_industry_crm_iap_lead_mining_request_rel) | Aday aramasında seçilen sektörler | 2 |
| [`crm_iap_lead_industry_crm_reveal_rule_rel`](#crm_iap_lead_industry_crm_reveal_rule_rel) | Ziyaretçi kuralında seçilen sektörler | 2 |
| [`crm_iap_lead_mining_request_crm_tag_rel`](#crm_iap_lead_mining_request_crm_tag_rel) | Aday aramasıyla gelenlere verilecek etiketler | 2 |
| [`crm_iap_lead_mining_request_res_country_rel`](#crm_iap_lead_mining_request_res_country_rel) | Aday aramasında seçilen ülkeler | 2 |
| [`crm_iap_lead_mining_request_res_country_state_rel`](#crm_iap_lead_mining_request_res_country_state_rel) | Aday aramasında seçilen iller | 2 |
| [`crm_iap_lead_role_crm_reveal_rule_rel`](#crm_iap_lead_role_crm_reveal_rule_rel) | Ziyaretçi kuralında seçilen diğer görevler | 2 |
| [`crm_lead_declined_partner`](#crm_lead_declined_partner) | Fırsatı reddeden iş ortakları | 2 |
| [`crm_lead_event_registration_rel`](#crm_lead_event_registration_rel) | Etkinlik katılımından doğan müşteri adayları | 2 |
| [`crm_lead_website_visitor_rel`](#crm_lead_website_visitor_rel) | Site ziyaretçisinden doğan müşteri adayları | 2 |
| [`crm_reveal_rule_crm_tag_rel`](#crm_reveal_rule_crm_tag_rel) | Ziyaretçi kuralının adaylara verdiği etiketler | 2 |
| [`crm_reveal_rule_res_country_rel`](#crm_reveal_rule_res_country_rel) | Ziyaretçi kuralının geçerli olduğu ülkeler | 2 |
| [`crm_reveal_rule_res_country_state_rel`](#crm_reveal_rule_res_country_state_rel) | Ziyaretçi kuralının geçerli olduğu iller | 2 |
| [`crm_stage_crm_team_rel`](#crm_stage_crm_team_rel) | Fırsat aşamasını kullanan satış ekipleri | 2 |
| [`crm_tag_event_lead_rule_rel`](#crm_tag_event_lead_rule_rel) | Etkinlik kuralının adaylara verdiği etiketler | 2 |
| [`crm_team_sale_order_template_rel`](#crm_team_sale_order_template_rel) | Teklif şablonunu kullanan satış ekipleri | 2 |
| [`data_recycle_model_res_users_rel`](#data_recycle_model_res_users_rel) | Temizleme kuralının bildirim gönderdiği kullanıcılar | 2 |
| [`delivery_carrier_country_rel`](#delivery_carrier_country_rel) | Teslimat yönteminin geçerli olduğu ülkeler | 2 |
| [`delivery_carrier_state_rel`](#delivery_carrier_state_rel) | Teslimat yönteminin geçerli olduğu iller | 2 |
| [`delivery_carrier_stock_warehouse_rel`](#delivery_carrier_stock_warehouse_rel) | Mağazadan teslim yapılan depolar | 2 |
| [`delivery_zip_prefix_rel`](#delivery_zip_prefix_rel) | Teslimat yönteminin geçerli olduğu posta kodu ön ekleri | 2 |
| [`digest_digest_res_users_rel`](#digest_digest_res_users_rel) | Özet e-postasını alan kullanıcılar | 2 |
| [`digest_tip_res_users_rel`](#digest_tip_res_users_rel) | İpucunu görmüş kullanıcılar | 2 |
| [`discuss_call_history_im_livechat_channel_member_history_rel`](#discuss_call_history_im_livechat_channel_member_history_rel) | Canlı destek sesli görüşmelerinin katılımcıları | 2 |
| [`discuss_channel_hr_department_rel`](#discuss_channel_hr_department_rel) | Kanala kendiliğinden üye olan departmanlar | 2 |
| [`discuss_channel_im_livechat_expertise_rel`](#discuss_channel_im_livechat_expertise_rel) | Canlı destek görüşmesinde istenen uzmanlıklar | 2 |
| [`discuss_channel_res_groups_rel`](#discuss_channel_res_groups_rel) | Kanala kendiliğinden üye olan yetki grupları | 2 |
| [`dock_location_stock_picking_type_rel`](#dock_location_stock_picking_type_rel) | İşlem türünün yükleme yerleri | 2 |
| [`email_template_attachment_rel`](#email_template_attachment_rel) | E-posta şablonlarına eklenen dosyalar | 2 |
| [`event_allowed_track_tags_rel`](#event_allowed_track_tags_rel) | Etkinlikte konuşma önerirken seçilebilen etiketler | 2 |
| [`event_event_event_question_rel`](#event_event_event_question_rel) | Etkinliklerin kayıt soruları | 2 |
| [`event_event_ticket_product_product_rel`](#event_event_ticket_product_product_rel) | Etkinlik biletiyle birlikte verilen ürünler | 2 |
| [`event_lead_request_event_lead_rule_rel`](#event_lead_request_event_lead_rule_rel) | Toplu aday isteğinde çalışan kurallar | 2 |
| [`event_lead_rule_event_type_rel`](#event_lead_rule_event_type_rel) | Aday kuralının geçerli olduğu etkinlik şablonları | 2 |
| [`event_question_event_type_rel`](#event_question_event_type_rel) | Etkinlik şablonunun kayıt soruları | 2 |
| [`event_tag_event_type_rel`](#event_tag_event_type_rel) | Etkinlik şablonunun etiketleri | 2 |
| [`event_track_event_track_tag_rel`](#event_track_event_track_tag_rel) | Oturumların etiketleri | 2 |
| [`event_track_tags_rel`](#event_track_tags_rel) | Etkinliğin oturumlarında kullanılan etiketler | 2 |
| [`event_type_ticket_product_product_rel`](#event_type_ticket_product_product_rel) | Şablon biletiyle birlikte verilen ürünler | 2 |
| [`fleet_service_type_fleet_vehicle_log_contract_rel`](#fleet_service_type_fleet_vehicle_log_contract_rel) | Araç sözleşmesine dahil hizmetler | 2 |
| [`fleet_vehicle_model_vendors`](#fleet_vehicle_model_vendors) | Araç modelini satan firmalar | 2 |
| [`fleet_vehicle_vehicle_tag_rel`](#fleet_vehicle_vehicle_tag_rel) | Araçların etiketleri | 2 |
| [`forum_post_follower_rel`](#forum_post_follower_rel) | Forum yazısını izleyenler | 2 |
| [`forum_post_res_users_rel`](#forum_post_res_users_rel) | Forum yazısını sık kullanılanlara ekleyenler | 2 |
| [`forum_tag_follower_rel`](#forum_tag_follower_rel) | Forum etiketini izleyenler | 2 |
| [`forum_tag_rel`](#forum_tag_rel) | Forum yazılarının etiketleri | 2 |
| [`gamification_badge_rule_badge_rel`](#gamification_badge_rule_badge_rel) | Rozeti verebilmek için gereken rozetler | 2 |
| [`gamification_challenge_users_rel`](#gamification_challenge_users_rel) | Yarışmanın katılımcıları | 2 |
| [`gamification_invited_user_ids_rel`](#gamification_invited_user_ids_rel) | Yarışmaya önerilen kullanıcılar | 2 |
| [`header_footer_quotation_template_rel`](#header_footer_quotation_template_rel) | Teklif şablonunun kapak ve kapanış sayfaları | 2 |
| [`hr_applicant_category_hr_talent_pool_rel`](#hr_applicant_category_hr_talent_pool_rel) | Yetenek havuzlarının etiketleri | 2 |
| [`hr_applicant_hr_skill_rel`](#hr_applicant_hr_skill_rel) | Adayların yetkinlikleri (özet) | 2 |
| [`hr_applicant_hr_talent_pool_rel`](#hr_applicant_hr_talent_pool_rel) | Yetenek havuzlarındaki adaylar | 2 |
| [`hr_applicant_res_users_interviewers_rel`](#hr_applicant_res_users_interviewers_rel) | Başvurunun görüşmecileri | 2 |
| [`hr_department_hr_leave_mandatory_day_rel`](#hr_department_hr_leave_mandatory_day_rel) | Zorunlu çalışma gününün geçerli olduğu departmanlar | 2 |
| [`hr_employee_hr_skill_rel`](#hr_employee_hr_skill_rel) | Çalışanların yetkinlikleri (özet) | 2 |
| [`hr_employee_pos_session_rel`](#hr_employee_pos_session_rel) | Kasa oturumuna girmiş çalışanlar | 2 |
| [`hr_expense_product_job_position_limit_hr_job_rel`](#hr_expense_product_job_position_limit_hr_job_rel) | Masraf sınırının geçerli olduğu iş pozisyonları | 2 |
| [`hr_job_extended_interviewer_res_users`](#hr_job_extended_interviewer_res_users) | Pozisyonun başvurularında görev almış bütün görüşmeciler | 2 |
| [`hr_job_hr_job_tag_rel`](#hr_job_hr_job_tag_rel) | İş pozisyonlarının etiketleri | 2 |
| [`hr_job_hr_leave_mandatory_day_rel`](#hr_job_hr_leave_mandatory_day_rel) | Zorunlu çalışma gününün geçerli olduğu iş pozisyonları | 2 |
| [`hr_job_hr_recruitment_stage_rel`](#hr_job_hr_recruitment_stage_rel) | İşe alım aşamasının geçerli olduğu pozisyonlar | 2 |
| [`hr_job_hr_skill_rel`](#hr_job_hr_skill_rel) | Pozisyonda istenen yetkinlikler (özet) | 2 |
| [`hr_job_res_users_rel`](#hr_job_res_users_rel) | Pozisyonun görüşmecileri | 2 |
| [`hr_time_rule_condition_work_entry_type_rel`](#hr_time_rule_condition_work_entry_type_rel) | Süre kuralının baktığı süre türleri | 2 |
| [`iap_account_res_company_rel`](#iap_account_res_company_rel) | Ücretli hizmet hesabını kullanan şirketler | 2 |
| [`iap_account_res_users_rel`](#iap_account_res_users_rel) | Kredi azalınca uyarılan kullanıcılar | 2 |
| [`im_livechat_channel_country_rel`](#im_livechat_channel_country_rel) | Canlı destek kuralının geçerli olduğu ülkeler | 2 |
| [`im_livechat_channel_im_user`](#im_livechat_channel_im_user) | Canlı destek kanalının temsilcileri | 2 |
| [`im_livechat_channel_member_history_discuss_channel_agent_rel`](#im_livechat_channel_member_history_discuss_channel_agent_rel) | Görüşmedeki temsilciler | 2 |
| [`im_livechat_channel_member_history_discuss_channel_bot_rel`](#im_livechat_channel_member_history_discuss_channel_bot_rel) | Görüşmedeki sohbet robotları | 2 |
| [`im_livechat_channel_member_history_discuss_channel_customer_rel`](#im_livechat_channel_member_history_discuss_channel_customer_rel) | Görüşmedeki ziyaretçiler | 2 |
| [`im_livechat_channel_member_history_im_livechat_expertise_rel`](#im_livechat_channel_member_history_im_livechat_expertise_rel) | Görüşme anında temsilcinin uzmanlıkları | 2 |
| [`im_livechat_expertise_res_users_settings_rel`](#im_livechat_expertise_res_users_settings_rel) | Temsilcilerin uzmanlıkları | 2 |
| [`ir_act_report_xml_printer_printer_rel`](#ir_act_report_xml_printer_printer_rel) | Raporun gönderildiği yazıcılar | 2 |
| [`ir_act_server_mail_message_subtype_rel`](#ir_act_server_mail_message_subtype_rel) | İzleyici eklerken seçilen mesaj alt türleri | 2 |
| [`ir_act_server_res_partner_rel`](#ir_act_server_res_partner_rel) | Sunucu işleminin izleyici eklediği kişiler | 2 |
| [`ir_act_server_webhook_field_rel`](#ir_act_server_webhook_field_rel) | Web bildirimiyle gönderilen alanlar | 2 |
| [`ir_act_window_group_rel`](#ir_act_window_group_rel) | Ekran işlemini kullanabilen gruplar | 2 |
| [`ir_attachment_pos_config_rel`](#ir_attachment_pos_config_rel) | Kiosk açılış görselleri | 2 |
| [`ir_embedded_actions_res_groups_rel`](#ir_embedded_actions_res_groups_rel) | Gömülü işlemi görebilen gruplar | 2 |
| [`ir_exports_res_lang_rel`](#ir_exports_res_lang_rel) | Dışa aktarma listesinin dilleri | 2 |
| [`ir_filters_res_users_rel`](#ir_filters_res_users_rel) | Kayıtlı aramanın paylaşıldığı kullanıcılar | 2 |
| [`ir_model_fields_group_rel`](#ir_model_fields_group_rel) | Alanı görebilen gruplar | 2 |
| [`ir_model_spreadsheet_dashboard_rel`](#ir_model_spreadsheet_dashboard_rel) | Panonun verisini aldığı modeller | 2 |
| [`ir_ui_view_group_rel`](#ir_ui_view_group_rel) | Görünümü kullanabilen gruplar | 2 |
| [`job_favorite_recruiter_rel`](#job_favorite_recruiter_rel) | Pozisyonu sık kullanılanlara ekleyen işe alımcılar | 2 |
| [`loyalty_card_sale_order_rel`](#loyalty_card_sale_order_rel) | Siparişe uygulanan kuponlar | 2 |
| [`loyalty_program_pos_config_rel`](#loyalty_program_pos_config_rel) | Programın geçerli olduğu kasalar | 2 |
| [`loyalty_program_product_pricelist_rel`](#loyalty_program_product_pricelist_rel) | Programın geçerli olduğu fiyat listeleri | 2 |
| [`loyalty_program_res_partner_rel`](#loyalty_program_res_partner_rel) | Programın geçerli olduğu cariler | 2 |
| [`loyalty_reward_product_product_rel`](#loyalty_reward_product_product_rel) | İndirimin uygulandığı ürünler | 2 |
| [`loyalty_rule_sale_order_rel`](#loyalty_rule_sale_order_rel) | Siparişte koduyla açılan kurallar | 2 |
| [`lunch_alert_lunch_location_rel`](#lunch_alert_lunch_location_rel) | Yemek duyurusunun gösterildiği yerler | 2 |
| [`lunch_location_lunch_supplier_rel`](#lunch_location_lunch_supplier_rel) | Yemek firmasının hizmet verdiği yerler | 2 |
| [`lunch_order_topping`](#lunch_order_topping) | Yemek siparişindeki ekstralar | 2 |
| [`lunch_product_favorite_user_rel`](#lunch_product_favorite_user_rel) | Kullanıcıların sık kullandığı yemekler | 2 |
| [`mail_activity_rel`](#mail_activity_rel) | Bir aktiviteden sonra önerilen aktivite türleri | 2 |
| [`mail_activity_type_mail_template_rel`](#mail_activity_type_mail_template_rel) | Aktivite türünde kullanılan e-posta şablonları | 2 |
| [`mail_canned_response_res_groups_rel`](#mail_canned_response_res_groups_rel) | Hazır yanıtı kullanabilen gruplar | 2 |
| [`mail_followers_mail_message_subtype_rel`](#mail_followers_mail_message_subtype_rel) | İzleyicinin bildirim aldığı alt türler | 2 |
| [`mail_group_moderator_rel`](#mail_group_moderator_rel) | E-posta grubunun onaylayıcıları | 2 |
| [`mail_mail_res_partner_cc_rel`](#mail_mail_res_partner_cc_rel) | Giden e-postanın bilgi alıcıları | 2 |
| [`mail_mass_mailing_filter_rel`](#mail_mass_mailing_filter_rel) | Toplu gönderimde seçilen alıcı süzgeçleri | 2 |
| [`mail_mass_mailing_list_rel`](#mail_mass_mailing_list_rel) | Toplu gönderimin bülten listeleri | 2 |
| [`mail_message_res_partner_bookmarked_rel`](#mail_message_res_partner_bookmarked_rel) | Mesajı yer imlerine ekleyenler | 2 |
| [`mail_message_res_partner_cc_rel`](#mail_message_res_partner_cc_rel) | Mesajın bilgi alıcıları | 2 |
| [`mail_scheduled_message_res_partner_cc_rel`](#mail_scheduled_message_res_partner_cc_rel) | İleri tarihli mesajın bilgi alıcıları | 2 |
| [`mail_scheduled_message_res_partner_rel`](#mail_scheduled_message_res_partner_rel) | İleri tarihli mesajın alıcıları | 2 |
| [`mail_template_ir_actions_report_rel`](#mail_template_ir_actions_report_rel) | E-posta şablonuna eklenen raporlar | 2 |
| [`mailing_contact_res_partner_category_rel`](#mailing_contact_res_partner_category_rel) | Bülten kişilerinin etiketleri | 2 |
| [`maintenance_stage_maintenance_team_rel`](#maintenance_stage_maintenance_team_rel) | Bakım aşamasını kullanan ekipler | 2 |
| [`maintenance_team_users_rel`](#maintenance_team_users_rel) | Bakım ekiplerinin üyeleri | 2 |
| [`mass_mailing_ir_attachments_rel`](#mass_mailing_ir_attachments_rel) | Toplu gönderimin ekleri | 2 |
| [`meeting_category_rel`](#meeting_category_rel) | Toplantıların etiketleri | 2 |
| [`module_country`](#module_country) | Modülün ilgili olduğu ülkeler | 2 |
| [`mrp_bom_byproduct_product_template_attribute_value_rel`](#mrp_bom_byproduct_product_template_attribute_value_rel) | Yan ürünün geçerli olduğu varyant değerleri | 2 |
| [`mrp_bom_subcontractor`](#mrp_bom_subcontractor) | Reçetenin fason üreticileri | 2 |
| [`mrp_production_stock_landed_cost_rel`](#mrp_production_stock_landed_cost_rel) | Ek maliyetin uygulandığı üretim emirleri | 2 |
| [`mrp_routing_workcenter_dependencies_rel`](#mrp_routing_workcenter_dependencies_rel) | Birbirini bekleyen operasyonlar | 2 |
| [`mrp_routing_workcenter_product_template_attribute_value_rel`](#mrp_routing_workcenter_product_template_attribute_value_rel) | Operasyonun geçerli olduğu varyant değerleri | 2 |
| [`mrp_unbuild_stock_lot_rel`](#mrp_unbuild_stock_lot_rel) | Sökülen lot ve seri numaraları | 2 |
| [`mrp_workcenter_alternative_rel`](#mrp_workcenter_alternative_rel) | Birbirinin yerine kullanılan iş merkezleri | 2 |
| [`mrp_workcenter_mrp_workcenter_tag_rel`](#mrp_workcenter_mrp_workcenter_tag_rel) | İş merkezlerinin etiketleri | 2 |
| [`mrp_workorder_mo_analytic_rel`](#mrp_workorder_mo_analytic_rel) | İş emrinin üretim emri analitiğine yazdığı kayıtlar | 2 |
| [`mrp_workorder_wc_analytic_rel`](#mrp_workorder_wc_analytic_rel) | İş emrinin iş merkezi analitiğine yazdığı kayıtlar | 2 |
| [`onboarding_onboarding_onboarding_onboarding_step_rel`](#onboarding_onboarding_onboarding_onboarding_step_rel) | Kurulum panelinin adımları | 2 |
| [`onboarding_progress_onboarding_progress_step_rel`](#onboarding_progress_onboarding_progress_step_rel) | Kurulum ilerlemesinin adım kayıtları | 2 |
| [`payment_country_rel`](#payment_country_rel) | Ödeme sağlayıcısının geçerli olduğu ülkeler | 2 |
| [`payment_currency_rel`](#payment_currency_rel) | Ödeme sağlayıcısının para birimleri | 2 |
| [`payment_method_res_country_rel`](#payment_method_res_country_rel) | Ödeme yönteminin desteklediği ülkeler | 2 |
| [`payment_method_res_currency_rel`](#payment_method_res_currency_rel) | Ödeme yönteminin desteklediği para birimleri | 2 |
| [`payment_provider_pos_payment_method_rel`](#payment_provider_pos_payment_method_rel) | Kasadaki çevrim içi ödemenin sağlayıcıları | 2 |
| [`payment_provider_product_pricelist_rel`](#payment_provider_product_pricelist_rel) | Ödeme sağlayıcısının geçerli olduğu fiyat listeleri | 2 |
| [`picking_type_favorite_user_rel`](#picking_type_favorite_user_rel) | Stok işlem türünü sık kullanılanlara ekleyenler | 2 |
| [`pos_bill_pos_config_rel`](#pos_bill_pos_config_rel) | Kasanın banknot ve madeni paraları | 2 |
| [`pos_category_pos_config_rel`](#pos_category_pos_config_rel) | Kasada gösterilen ürün kategorileri | 2 |
| [`pos_config_pos_note_rel`](#pos_config_pos_note_rel) | Kasada kullanılan hazır notlar | 2 |
| [`pos_config_pos_preset_rel`](#pos_config_pos_preset_rel) | Kasada kullanılan sipariş türleri | 2 |
| [`pos_config_pos_self_order_custom_link_rel`](#pos_config_pos_self_order_custom_link_rel) | Özel bağlantının gösterildiği kasalar | 2 |
| [`pos_config_printer_rel`](#pos_config_printer_rel) | Kasanın hazırlık yazıcıları | 2 |
| [`pos_config_product_pricelist_rel`](#pos_config_product_pricelist_rel) | Kasada seçilebilen fiyat listeleri | 2 |
| [`pos_config_receipt_printer_rel`](#pos_config_receipt_printer_rel) | Kasanın fiş yazıcıları | 2 |
| [`pos_config_res_lang_rel`](#pos_config_res_lang_rel) | Kendi siparişi ekranının dilleri | 2 |
| [`pos_config_restaurant_floor_rel`](#pos_config_restaurant_floor_rel) | Kasanın salonları | 2 |
| [`pos_config_trust_relation`](#pos_config_trust_relation) | Açık siparişlerini paylaşan kasalar | 2 |
| [`pos_hr_cashier_employee_hr_employee`](#pos_hr_cashier_employee_hr_employee) | Bütün kasa işlemlerini yapabilen çalışanlar | 2 |
| [`pos_hr_manager_employee_hr_employee`](#pos_hr_manager_employee_hr_employee) | Kasada yönetici yetkili çalışanlar | 2 |
| [`pos_hr_restrictive_employee_hr_employee`](#pos_hr_restrictive_employee_hr_employee) | Kasada iskonto, iade ve iptal yapamayan çalışanlar | 2 |
| [`pos_hr_supervised_employee_hr_employee`](#pos_hr_supervised_employee_hr_employee) | Ödemeyi kapatmak için üst onay gereken kasa çalışanları | 2 |
| [`pos_order_line_product_template_attribute_value_rel`](#pos_order_line_product_template_attribute_value_rel) | Kasa satırında seçilen özellik değerleri | 2 |
| [`pos_payment_method_config_fast_validation_relation`](#pos_payment_method_config_fast_validation_relation) | Kasada tek dokunuşla kullanılan ödeme yöntemleri | 2 |
| [`pos_payment_method_res_currency_rel`](#pos_payment_method_res_currency_rel) | Kasa ödeme yönteminin kabul ettiği para birimleri | 2 |
| [`pos_prep_line_product_template_attribute_value_rel`](#pos_prep_line_product_template_attribute_value_rel) | Hazırlık satırındaki özellik değerleri | 2 |
| [`pos_product_optional_rel`](#pos_product_optional_rel) | Kasada birlikte önerilen ürünler | 2 |
| [`pos_self_order_background_rels`](#pos_self_order_background_rels) | Kiosk arka plan görselleri | 2 |
| [`printer_category_rel`](#printer_category_rel) | Hazırlık yazıcısına giden ürün kategorileri | 2 |
| [`product_attribute_product_template_rel`](#product_attribute_product_template_rel) | Özelliği kullanan ürünler | 2 |
| [`product_category_stock_picking_type_rel`](#product_category_stock_picking_type_rel) | Toplama dalgasının ürün kategorileri | 2 |
| [`product_combo_product_template_rel`](#product_combo_product_template_rel) | Kombo ürünün seçenek grupları | 2 |
| [`product_document_sale_pdf_form_field_rel`](#product_document_sale_pdf_form_field_rel) | Ürün belgesindeki doldurulabilir alanlar | 2 |
| [`product_feed_product_public_category_rel`](#product_feed_product_public_category_rel) | Ürün listesine giren mağaza kategorileri | 2 |
| [`product_image_attribute_value_rel`](#product_image_attribute_value_rel) | Görselin ait olduğu varyant değerleri | 2 |
| [`product_product_image_rel`](#product_product_image_rel) | Varyantların ek görselleri | 2 |
| [`product_product_product_template_rel`](#product_product_product_template_rel) | Ek maliyet kaleminin varsayılan olarak dağıtıldığı ürünler | 2 |
| [`product_product_stock_landed_cost_lines_rel`](#product_product_stock_landed_cost_lines_rel) | Ek maliyet satırının dağıtıldığı ürünler | 2 |
| [`product_product_uom_uom_rel`](#product_product_uom_uom_rel) | Varyantın ek ölçü birimleri | 2 |
| [`product_public_category_website_rel`](#product_public_category_website_rel) | Sitede satışı kapalı mağaza kategorileri | 2 |
| [`product_tag_delivery_carrier_excluded_rel`](#product_tag_delivery_carrier_excluded_rel) | Teslimat yöntemini kapatan ürün etiketleri | 2 |
| [`product_tag_delivery_carrier_must_have_rel`](#product_tag_delivery_carrier_must_have_rel) | Teslimat yöntemi için gereken ürün etiketleri | 2 |
| [`product_template_attribute_excluded_value_ids_rel`](#product_template_attribute_excluded_value_ids_rel) | Birlikte seçilemeyen özellik değerleri | 2 |
| [`product_template_attribute_value_purchase_order_line_rel`](#product_template_attribute_value_purchase_order_line_rel) | Satınalma satırında varyant oluşturmayan özellik değerleri | 2 |
| [`product_template_attribute_value_sale_order_line_rel`](#product_template_attribute_value_sale_order_line_rel) | Satış satırında varyant oluşturmayan özellik değerleri | 2 |
| [`product_template_attribute_value_sale_order_template_line_rel`](#product_template_attribute_value_sale_order_template_line_rel) | Teklif şablonu satırında varyant oluşturmayan özellik değerleri | 2 |
| [`product_template_uom_uom_rel`](#product_template_uom_uom_rel) | Ürünün satılabildiği diğer ölçü birimleri | 2 |
| [`project_allowed_internal_users_rel`](#project_allowed_internal_users_rel) | Projeyi görebilen çalışanlar | 2 |
| [`project_favorite_user_rel`](#project_favorite_user_rel) | Projeyi sık kullanılanlara ekleyenler | 2 |
| [`project_project_project_tags_rel`](#project_project_project_tags_rel) | Projelerin etiketleri | 2 |
| [`project_role_project_task_rel`](#project_role_project_task_rel) | Görevin rolleri | 2 |
| [`project_role_res_users_rel`](#project_role_res_users_rel) | Kullanıcıların proje rolleri | 2 |
| [`purchase_order_line_accrual_move_rel`](#purchase_order_line_accrual_move_rel) | Satınalma satırının tahakkuk fişleri | 2 |
| [`quotation_document_sale_order_rel`](#quotation_document_sale_order_rel) | Teklife eklenen kapak ve kapanış sayfaları | 2 |
| [`quotation_document_sale_pdf_form_field_rel`](#quotation_document_sale_pdf_form_field_rel) | Kapak ve kapanış sayfasındaki doldurulabilir alanlar | 2 |
| [`refunded_invoices`](#refunded_invoices) | Kasa iade faturası ile asıl fatura | 2 |
| [`rel_badge_auth_users`](#rel_badge_auth_users) | Rozeti verebilen kullanıcılar | 2 |
| [`rel_slide_tag`](#rel_slide_tag) | Kurs içeriklerinin etiketleri | 2 |
| [`rel_upload_groups`](#rel_upload_groups) | Kursa içerik yükleyebilen gruplar | 2 |
| [`repair_order_repair_tags_rel`](#repair_order_repair_tags_rel) | Onarım emirlerinin etiketleri | 2 |
| [`res_company_spreadsheet_dashboard_rel`](#res_company_spreadsheet_dashboard_rel) | Panonun geçerli olduğu şirketler | 2 |
| [`res_country_group_pricelist_rel`](#res_country_group_pricelist_rel) | Fiyat listesinin geçerli olduğu ülke grupları | 2 |
| [`res_country_group_res_country_state_rel`](#res_country_group_res_country_state_rel) | Ülke grubundan hariç tutulan iller | 2 |
| [`res_groups_report_rel`](#res_groups_report_rel) | Raporu yazdırabilen gruplar | 2 |
| [`res_groups_slide_channel_rel`](#res_groups_slide_channel_rel) | Üyeleri kursa kendiliğinden katılan gruplar | 2 |
| [`res_groups_spreadsheet_dashboard_rel`](#res_groups_spreadsheet_dashboard_rel) | Panoyu görebilen gruplar | 2 |
| [`res_groups_website_menu_rel`](#res_groups_website_menu_rel) | Site menüsünü görebilen gruplar | 2 |
| [`res_lang_res_users_settings_rel`](#res_lang_res_users_settings_rel) | Canlı destek temsilcisinin konuştuğu diller | 2 |
| [`res_lang_survey_survey_rel`](#res_lang_survey_survey_rel) | Anketin dilleri | 2 |
| [`res_partner_res_partner_tag_rel`](#res_partner_res_partner_tag_rel) | Kişilerin web sitesi etiketleri | 2 |
| [`res_partner_stock_lot_rel`](#res_partner_stock_lot_rel) | Lotla ilişkili cariler | 2 |
| [`res_role_res_users_rel`](#res_role_res_users_rel) | Kullanıcıların mesajlaşma rolleri | 2 |
| [`res_users_spreadsheet_dashboard_favorite_filters_rel`](#res_users_spreadsheet_dashboard_favorite_filters_rel) | Kayıtlı pano süzgecinin sahipleri | 2 |
| [`res_users_spreadsheet_dashboard_rel`](#res_users_spreadsheet_dashboard_rel) | Panoyu sık kullanılanlara ekleyenler | 2 |
| [`res_users_survey_survey_rel`](#res_users_survey_survey_rel) | Anketi yönetebilen kullanıcılar | 2 |
| [`res_users_web_tour_tour_rel`](#res_users_web_tour_tour_rel) | Turu tamamlayan kullanıcılar | 2 |
| [`sale_order_disabled_auto_rewards_rel`](#sale_order_disabled_auto_rewards_rel) | Siparişte elle kaldırılan otomatik ödüller | 2 |
| [`sale_order_line_accrual_move_rel`](#sale_order_line_accrual_move_rel) | Satış satırının tahakkuk fişleri | 2 |
| [`sale_order_line_product_document_rel`](#sale_order_line_product_document_rel) | Teklife eklenen ürün belgeleri | 2 |
| [`sale_order_line_stock_route_rel`](#sale_order_line_stock_route_rel) | Satış satırının stok rotaları | 2 |
| [`scheduled_message_attachment_rel`](#scheduled_message_attachment_rel) | İleri tarihli mesajın dosyaları | 2 |
| [`slide_channel_prerequisite_slide_channel_rel`](#slide_channel_prerequisite_slide_channel_rel) | Kurstan önce bitirilmesi önerilen kurslar | 2 |
| [`slide_channel_tag_rel`](#slide_channel_tag_rel) | Kursların etiketleri | 2 |
| [`spreadsheet_dashboard_allowed_users_rel`](#spreadsheet_dashboard_allowed_users_rel) | Panoyu görebilen kullanıcılar | 2 |
| [`stock_location_stock_picking_type_rel`](#stock_location_stock_picking_type_rel) | Toplama dalgasının konumları | 2 |
| [`stock_move_created_purchase_line_rel`](#stock_move_created_purchase_line_rel) | Stok ihtiyacı için açılan satınalma satırları | 2 |
| [`stock_move_stock_scrap_reason_tag_rel`](#stock_move_stock_scrap_reason_tag_rel) | Hurda hareketinin nedenleri | 2 |
| [`stock_package_history_stock_picking_rel`](#stock_package_history_stock_picking_rel) | Paket geçmişinin transferleri | 2 |
| [`stock_package_type_stock_putaway_rule_rel`](#stock_package_type_stock_putaway_rule_rel) | Yerleştirme kuralının paket türleri | 2 |
| [`stock_package_type_stock_route_rel`](#stock_package_type_stock_route_rel) | Paket türünün stok rotaları | 2 |
| [`stock_reference_pos_order_rel`](#stock_reference_pos_order_rel) | Stok referanslarının kasa siparişleri | 2 |
| [`stock_reference_repair_rel`](#stock_reference_repair_rel) | Stok referanslarının onarım emirleri | 2 |
| [`stock_route_move`](#stock_route_move) | Stok hareketinde öncelik verilen rotalar | 2 |
| [`stock_route_shipping`](#stock_route_shipping) | Teslimat yönteminin stok rotaları | 2 |
| [`survey_question_survey_question_answer_rel`](#survey_question_survey_question_answer_rel) | Koşullu soruyu açan yanıtlar | 2 |
| [`survey_question_survey_user_input_rel`](#survey_question_survey_user_input_rel) | Katılımcıya sorulan sorular | 2 |
| [`team_favorite_user_rel`](#team_favorite_user_rel) | Satış ekibini sık kullanılanlara ekleyenler | 2 |
| [`template_attribute_value_mrp_production_rel`](#template_attribute_value_mrp_production_rel) | Üretim emrinde varyant oluşturmayan özellik değerleri | 2 |
| [`template_attribute_value_stock_move_rel`](#template_attribute_value_stock_move_rel) | Stok hareketinde varyant oluşturmayan özellik değerleri | 2 |
| [`uom_uom_website_rel`](#uom_uom_website_rel) | Sitede kısıtlanan ölçü birimleri | 2 |
| [`utm_tag_rel`](#utm_tag_rel) | Kampanyaların etiketleri | 2 |
| [`website_extra_step_category_rel`](#website_extra_step_category_rel) | Ödemede ek bilgi adımı isteyen mağaza kategorileri | 2 |
| [`website_lang_rel`](#website_lang_rel) | Sitenin dilleri | 2 |
| [`wip_move_production_rel`](#wip_move_production_rel) | Yarı mamul fişinin üretim emirleri | 2 |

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

## account_account_tag_product_template_rel

Ürünlerin hesap etiketleri

> Odoo alanı: `product.template` modelinde `account_tag_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `account_account_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `account_account_tag_id` | integer |  | `account_account_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | `account_account_tag.id` alanına eşit |

## account_analytic_account_mrp_bom_rel

Analitik hesaba bağlı reçeteler

> Odoo alanı: `account.analytic.account` modelinde `bom_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_analytic_account_id`, `mrp_bom_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | `account_analytic_account` kaydının numarası |
| `mrp_bom_id` | integer |  | `mrp_bom` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `mrp_bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | `mrp_bom.id` alanına eşit |

## account_analytic_account_mrp_production_rel

Analitik hesaba bağlı üretim emirleri

> Odoo alanı: `account.analytic.account` modelinde `production_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_analytic_account_id`, `mrp_production_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | `account_analytic_account` kaydının numarası |
| `mrp_production_id` | integer |  | `mrp_production` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |

## account_analytic_account_mrp_workcenter_rel

İş merkezi maliyetinin yazıldığı analitik hesaplar

> Odoo alanı: `account.analytic.account` modelinde `workcenter_ids`, `mrp.workcenter` modelinde `costs_hour_account_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_analytic_account_id`, `mrp_workcenter_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | `account_analytic_account` kaydının numarası |
| `mrp_workcenter_id` | integer |  | `mrp_workcenter` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `mrp_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |

## account_analytic_line_stock_move_rel

Stok hareketlerinden doğan analitik kayıtlar

> Odoo alanı: `stock.move` modelinde `analytic_account_line_ids`. `stock_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_move_id`, `account_analytic_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_move_id` | integer |  | `stock_move` kaydının numarası |
| `account_analytic_line_id` | integer |  | `account_analytic_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | `account_analytic_line.id` alanına eşit |

## account_bank_statement_ir_attachment_rel

Banka ekstrelerine eklenen dosyalar

> Odoo alanı: `account.bank.statement` modelinde `attachment_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_bank_statement_id`, `ir_attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_bank_statement_id` | integer |  | `account_bank_statement` kaydının numarası |
| `ir_attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | `account_bank_statement.id` alanına eşit |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## account_cash_rounding_account_payment_method_line_rel

Nakit yuvarlamanın geçerli olduğu ödeme yöntemleri

> Odoo alanı: `account.cash.rounding` modelinde `payment_method_line_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_cash_rounding_id`, `account_payment_method_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | `account_cash_rounding` kaydının numarası |
| `account_payment_method_line_id` | integer |  | `account_payment_method_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | `account_cash_rounding.id` alanına eşit |
| `account_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |

## account_cash_rounding_res_currency_rel

Nakit yuvarlamanın geçerli olduğu para birimleri

> Odoo alanı: `account.cash.rounding` modelinde `currency_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_cash_rounding_id`, `res_currency_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | `account_cash_rounding` kaydının numarası |
| `res_currency_id` | integer |  | `res_currency` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | `account_cash_rounding.id` alanına eşit |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |

## account_cash_rounding_res_partner_category_rel

Nakit yuvarlamanın geçerli olduğu kişi etiketleri

> Odoo alanı: `account.cash.rounding` modelinde `partner_category_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_cash_rounding_id`, `res_partner_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | `account_cash_rounding` kaydının numarası |
| `res_partner_category_id` | integer |  | `res_partner_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | `account_cash_rounding.id` alanına eşit |
| `res_partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | `res_partner_category.id` alanına eşit |

## account_edi_format_account_journal_rel

Yevmiyelerde kullanılan elektronik belge biçimleri

> Odoo alanı: `account.journal` modelinde `edi_format_ids`. `account_edi` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_journal_id`, `account_edi_format_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_journal_id` | integer |  | `account_journal` kaydının numarası |
| `account_edi_format_id` | integer |  | `account_edi_format` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `account_edi_format_id` | [`account_edi_format`](02-muhasebe.md#account_edi_format) | `account_edi_format.id` alanına eşit |

## account_fiscal_position_pos_config_rel

Kasada seçilebilen mali konumlar

> Odoo alanı: `pos.config` modelinde `fiscal_position_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `account_fiscal_position_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `account_fiscal_position_id` | integer |  | `account_fiscal_position` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |

## account_fiscal_position_res_country_state_rel

Mali konumun geçerli olduğu iller

> Odoo alanı: `account.fiscal.position` modelinde `state_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_fiscal_position_id`, `res_country_state_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_fiscal_position_id` | integer |  | `account_fiscal_position` kaydının numarası |
| `res_country_state_id` | integer |  | `res_country_state` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | `account_fiscal_position.id` alanına eşit |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |

## account_journal_account_reconcile_model_rel

Mutabakat kuralının geçerli olduğu yevmiyeler

> Odoo alanı: `account.reconcile.model` modelinde `match_journal_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_reconcile_model_id`, `account_journal_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_reconcile_model_id` | integer |  | `account_reconcile_model` kaydının numarası |
| `account_journal_id` | integer |  | `account_journal` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_reconcile_model_id` | [`account_reconcile_model`](02-muhasebe.md#account_reconcile_model) | `account_reconcile_model.id` alanına eşit |
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |

## account_payment_method_line_res_company_rel

Şirket masraflarında kullanılabilen ödeme yöntemleri

> Odoo alanı: `res.company` modelinde `company_expense_allowed_payment_method_line_ids`. `hr_expense` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_company_id`, `account_payment_method_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_company_id` | integer |  | `res_company` kaydının numarası |
| `account_payment_method_line_id` | integer |  | `account_payment_method_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `account_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |

## account_reconcile_model_line_account_tax_rel

Mutabakat karşı kaydındaki vergiler

> Odoo alanı: `account.tax` modelinde `account_reconcile_model_line_ids`, `account.reconcile.model.line` modelinde `tax_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_tax_id`, `account_reconcile_model_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |
| `account_reconcile_model_line_id` | integer |  | `account_reconcile_model_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `account_reconcile_model_line_id` | [`account_reconcile_model_line`](02-muhasebe.md#account_reconcile_model_line) | `account_reconcile_model_line.id` alanına eşit |

## account_reconcile_model_res_partner_rel

Mutabakat kuralının geçerli olduğu cariler

> Odoo alanı: `account.reconcile.model` modelinde `match_partner_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `account_reconcile_model_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `account_reconcile_model_id` | integer |  | `account_reconcile_model` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `account_reconcile_model_id` | [`account_reconcile_model`](02-muhasebe.md#account_reconcile_model) | `account_reconcile_model.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## account_report_section_rel

Birleşik mali raporun alt raporları

> Odoo alanı: `account.report` modelinde `section_report_ids`, `account.report` modelinde `section_main_report_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `main_report_id`, `sub_report_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `main_report_id` | integer |  | `account_report` kaydının numarası |
| `sub_report_id` | integer |  | `account_report` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `main_report_id` | [`account_report`](02-muhasebe.md#account_report) | `account_report.id` alanına eşit |
| `sub_report_id` | [`account_report`](02-muhasebe.md#account_report) | `account_report.id` alanına eşit |

## account_tax_alternatives

Mali konumda birbirinin yerine geçen vergiler

> Odoo alanı: `account.tax` modelinde `original_tax_ids`, `account.tax` modelinde `replacing_tax_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `dest_tax_id`, `src_tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dest_tax_id` | integer |  | `account_tax` kaydının numarası |
| `src_tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dest_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |
| `src_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## account_tax_sale_order_template_line_rel

Teklif şablonu satırlarındaki vergiler

> Odoo alanı: `sale.order.template.line` modelinde `tax_ids`. `sale_management` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_template_line_id`, `account_tax_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_template_line_id` | integer |  | `sale_order_template_line` kaydının numarası |
| `account_tax_id` | integer |  | `account_tax` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | `sale_order_template_line.id` alanına eşit |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | `account_tax.id` alanına eşit |

## activity_attachment_rel

Aktivitelere eklenen dosyalar

> Odoo alanı: `mail.activity` modelinde `attachment_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `activity_id`, `attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `activity_id` | integer |  | `mail_activity` kaydının numarası |
| `attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `activity_id` | [`mail_activity`](21-mesajlasma.md#mail_activity) | `mail_activity.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## adjusting_entries__account_move

Dönem kaydırma fişleri ile asıl belgeleri

> Odoo alanı: `account.move` modelinde `adjusting_entry_origin_move_ids`, `account.move` modelinde `adjusting_entries_move_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `adjusting_entry_move_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `account_move` kaydının numarası |
| `adjusting_entry_move_id` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `adjusting_entry_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## badge_unlocked_definition_rel

Rozetin hedef tanımları

> Odoo alanı: `gamification.badge` modelinde `goal_definition_ids`. `gamification` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gamification_badge_id`, `gamification_goal_definition_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gamification_badge_id` | integer |  | `gamification_badge` kaydının numarası |
| `gamification_goal_definition_id` | integer |  | `gamification_goal_definition` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gamification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | `gamification_badge.id` alanına eşit |
| `gamification_goal_definition_id` | [`gamification_goal_definition`](30-oyunlastirma.md#gamification_goal_definition) | `gamification_goal_definition.id` alanına eşit |

## base_automation_ir_model_fields_rel

Otomasyonu tetikleyen alanlar

> Odoo alanı: `base.automation` modelinde `trigger_field_ids`. `base_automation` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `base_automation_id`, `ir_model_fields_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `base_automation_id` | integer |  | `base_automation` kaydının numarası |
| `ir_model_fields_id` | integer |  | `ir_model_fields` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `base_automation_id` | [`base_automation`](24-sistem.md#base_automation) | `base_automation.id` alanına eşit |
| `ir_model_fields_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## base_automation_onchange_fields_rel

Ekranda değişince otomasyonu çalıştıran alanlar

> Odoo alanı: `base.automation` modelinde `on_change_field_ids`. `base_automation` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `base_automation_id`, `ir_model_fields_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `base_automation_id` | integer |  | `base_automation` kaydının numarası |
| `ir_model_fields_id` | integer |  | `ir_model_fields` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `base_automation_id` | [`base_automation`](24-sistem.md#base_automation) | `base_automation.id` alanına eşit |
| `ir_model_fields_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## blog_post_blog_tag_rel

Blog yazılarının etiketleri

> Odoo alanı: `blog.tag` modelinde `post_ids`, `blog.post` modelinde `tag_ids`. `website_blog` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `blog_tag_id`, `blog_post_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `blog_tag_id` | integer |  | `blog_tag` kaydının numarası |
| `blog_post_id` | integer |  | `blog_post` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `blog_tag_id` | [`blog_tag`](27-blog-forum.md#blog_tag) | `blog_tag.id` alanına eşit |
| `blog_post_id` | [`blog_post`](27-blog-forum.md#blog_post) | `blog_post.id` alanına eşit |

## calendar_alarm_calendar_event_rel

Toplantıların hatırlatmaları

> Odoo alanı: `calendar.event` modelinde `alarm_ids`. `calendar` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `calendar_event_id`, `calendar_alarm_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `calendar_event_id` | integer |  | `calendar_event` kaydının numarası |
| `calendar_alarm_id` | integer |  | `calendar_alarm` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | `calendar_event.id` alanına eşit |
| `calendar_alarm_id` | [`calendar_alarm`](20-takvim.md#calendar_alarm) | `calendar_alarm.id` alanına eşit |

## card_campaign_card_campaign_tag_rel

Kart kampanyalarının etiketleri

> Odoo alanı: `card.campaign` modelinde `tag_ids`. `marketing_card` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `card_campaign_id`, `card_campaign_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `card_campaign_id` | integer |  | `card_campaign` kaydının numarası |
| `card_campaign_tag_id` | integer |  | `card_campaign_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `card_campaign_id` | [`card_campaign`](23-anket-bulten.md#card_campaign) | `card_campaign.id` alanına eşit |
| `card_campaign_tag_id` | [`card_campaign_tag`](23-anket-bulten.md#card_campaign_tag) | `card_campaign_tag.id` alanına eşit |

## chatbot_script_answer_chatbot_script_step_rel

Sohbet robotu adımını açan yanıtlar

> Odoo alanı: `chatbot.script.step` modelinde `triggering_answer_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `chatbot_script_step_id`, `chatbot_script_answer_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chatbot_script_step_id` | integer |  | `chatbot_script_step` kaydının numarası |
| `chatbot_script_answer_id` | integer |  | `chatbot_script_answer` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chatbot_script_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | `chatbot_script_step.id` alanına eşit |
| `chatbot_script_answer_id` | [`chatbot_script_answer`](29-canli-destek.md#chatbot_script_answer) | `chatbot_script_answer.id` alanına eşit |

## chatbot_script_step_im_livechat_expertise_rel

Aktarma adımında aranan uzmanlıklar

> Odoo alanı: `chatbot.script.step` modelinde `operator_expertise_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `chatbot_script_step_id`, `im_livechat_expertise_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chatbot_script_step_id` | integer |  | `chatbot_script_step` kaydının numarası |
| `im_livechat_expertise_id` | integer |  | `im_livechat_expertise` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chatbot_script_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | `chatbot_script_step.id` alanına eşit |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | `im_livechat_expertise.id` alanına eşit |

## crm_iap_lead_industry_crm_iap_lead_mining_request_rel

Aday aramasında seçilen sektörler

> Odoo alanı: `crm.iap.lead.mining.request` modelinde `industry_ids`. `crm_iap_mine` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_iap_lead_mining_request_id`, `crm_iap_lead_industry_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | `crm_iap_lead_mining_request` kaydının numarası |
| `crm_iap_lead_industry_id` | integer |  | `crm_iap_lead_industry` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | `crm_iap_lead_mining_request.id` alanına eşit |
| `crm_iap_lead_industry_id` | [`crm_iap_lead_industry`](06-crm.md#crm_iap_lead_industry) | `crm_iap_lead_industry.id` alanına eşit |

## crm_iap_lead_industry_crm_reveal_rule_rel

Ziyaretçi kuralında seçilen sektörler

> Odoo alanı: `crm.reveal.rule` modelinde `industry_tag_ids`. `website_crm_iap_reveal` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_reveal_rule_id`, `crm_iap_lead_industry_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | `crm_reveal_rule` kaydının numarası |
| `crm_iap_lead_industry_id` | integer |  | `crm_iap_lead_industry` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | `crm_reveal_rule.id` alanına eşit |
| `crm_iap_lead_industry_id` | [`crm_iap_lead_industry`](06-crm.md#crm_iap_lead_industry) | `crm_iap_lead_industry.id` alanına eşit |

## crm_iap_lead_mining_request_crm_tag_rel

Aday aramasıyla gelenlere verilecek etiketler

> Odoo alanı: `crm.iap.lead.mining.request` modelinde `tag_ids`. `crm_iap_mine` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_iap_lead_mining_request_id`, `crm_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | `crm_iap_lead_mining_request` kaydının numarası |
| `crm_tag_id` | integer |  | `crm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | `crm_iap_lead_mining_request.id` alanına eşit |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | `crm_tag.id` alanına eşit |

## crm_iap_lead_mining_request_res_country_rel

Aday aramasında seçilen ülkeler

> Odoo alanı: `crm.iap.lead.mining.request` modelinde `country_ids`. `crm_iap_mine` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_iap_lead_mining_request_id`, `res_country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | `crm_iap_lead_mining_request` kaydının numarası |
| `res_country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | `crm_iap_lead_mining_request.id` alanına eşit |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## crm_iap_lead_mining_request_res_country_state_rel

Aday aramasında seçilen iller

> Odoo alanı: `crm.iap.lead.mining.request` modelinde `state_ids`. `crm_iap_mine` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_iap_lead_mining_request_id`, `res_country_state_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | `crm_iap_lead_mining_request` kaydının numarası |
| `res_country_state_id` | integer |  | `res_country_state` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | `crm_iap_lead_mining_request.id` alanına eşit |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |

## crm_iap_lead_role_crm_reveal_rule_rel

Ziyaretçi kuralında seçilen diğer görevler

> Odoo alanı: `crm.reveal.rule` modelinde `other_role_ids`. `website_crm_iap_reveal` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_reveal_rule_id`, `crm_iap_lead_role_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | `crm_reveal_rule` kaydının numarası |
| `crm_iap_lead_role_id` | integer |  | `crm_iap_lead_role` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | `crm_reveal_rule.id` alanına eşit |
| `crm_iap_lead_role_id` | [`crm_iap_lead_role`](06-crm.md#crm_iap_lead_role) | `crm_iap_lead_role.id` alanına eşit |

## crm_lead_declined_partner

Fırsatı reddeden iş ortakları

> Odoo alanı: `crm.lead` modelinde `partner_declined_ids`. `website_crm_partner_assign` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `lead_id`, `partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `lead_id` | integer |  | `crm_lead` kaydının numarası |
| `partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## crm_lead_event_registration_rel

Etkinlik katılımından doğan müşteri adayları

> Odoo alanı: `crm.lead` modelinde `registration_ids`, `event.registration` modelinde `lead_ids`. `event_crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_lead_id`, `event_registration_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_lead_id` | integer |  | `crm_lead` kaydının numarası |
| `event_registration_id` | integer |  | `event_registration` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `event_registration_id` | [`event_registration`](22-etkinlik.md#event_registration) | `event_registration.id` alanına eşit |

## crm_lead_website_visitor_rel

Site ziyaretçisinden doğan müşteri adayları

> Odoo alanı: `crm.lead` modelinde `visitor_ids`, `website.visitor` modelinde `lead_ids`. `website_crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_lead_id`, `website_visitor_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_lead_id` | integer |  | `crm_lead` kaydının numarası |
| `website_visitor_id` | integer |  | `website_visitor` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `website_visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | `website_visitor.id` alanına eşit |

## crm_reveal_rule_crm_tag_rel

Ziyaretçi kuralının adaylara verdiği etiketler

> Odoo alanı: `crm.reveal.rule` modelinde `tag_ids`. `website_crm_iap_reveal` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_reveal_rule_id`, `crm_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | `crm_reveal_rule` kaydının numarası |
| `crm_tag_id` | integer |  | `crm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | `crm_reveal_rule.id` alanına eşit |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | `crm_tag.id` alanına eşit |

## crm_reveal_rule_res_country_rel

Ziyaretçi kuralının geçerli olduğu ülkeler

> Odoo alanı: `crm.reveal.rule` modelinde `country_ids`. `website_crm_iap_reveal` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_reveal_rule_id`, `res_country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | `crm_reveal_rule` kaydının numarası |
| `res_country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | `crm_reveal_rule.id` alanına eşit |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## crm_reveal_rule_res_country_state_rel

Ziyaretçi kuralının geçerli olduğu iller

> Odoo alanı: `crm.reveal.rule` modelinde `state_ids`. `website_crm_iap_reveal` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_reveal_rule_id`, `res_country_state_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | `crm_reveal_rule` kaydının numarası |
| `res_country_state_id` | integer |  | `res_country_state` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | `crm_reveal_rule.id` alanına eşit |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |

## crm_stage_crm_team_rel

Fırsat aşamasını kullanan satış ekipleri

> Odoo alanı: `crm.stage` modelinde `team_ids`. `crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `crm_stage_id`, `crm_team_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crm_stage_id` | integer |  | `crm_stage` kaydının numarası |
| `crm_team_id` | integer |  | `crm_team` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `crm_stage_id` | [`crm_stage`](06-crm.md#crm_stage) | `crm_stage.id` alanına eşit |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |

## crm_tag_event_lead_rule_rel

Etkinlik kuralının adaylara verdiği etiketler

> Odoo alanı: `event.lead.rule` modelinde `lead_tag_ids`. `event_crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_lead_rule_id`, `crm_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_lead_rule_id` | integer |  | `event_lead_rule` kaydının numarası |
| `crm_tag_id` | integer |  | `crm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | `event_lead_rule.id` alanına eşit |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | `crm_tag.id` alanına eşit |

## crm_team_sale_order_template_rel

Teklif şablonunu kullanan satış ekipleri

> Odoo alanı: `sale.order.template` modelinde `team_ids`. `sale_management` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_template_id`, `crm_team_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_template_id` | integer |  | `sale_order_template` kaydının numarası |
| `crm_team_id` | integer |  | `crm_team` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_template_id` | [`sale_order_template`](05-satis.md#sale_order_template) | `sale_order_template.id` alanına eşit |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |

## data_recycle_model_res_users_rel

Temizleme kuralının bildirim gönderdiği kullanıcılar

> Odoo alanı: `data_recycle.model` modelinde `notify_user_ids`. `data_recycle` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `data_recycle_model_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `data_recycle_model_id` | integer |  | `data_recycle_model` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `data_recycle_model_id` | [`data_recycle_model`](24-sistem.md#data_recycle_model) | `data_recycle_model.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## delivery_carrier_country_rel

Teslimat yönteminin geçerli olduğu ülkeler

> Odoo alanı: `delivery.carrier` modelinde `country_ids`. `delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `carrier_id`, `country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## delivery_carrier_state_rel

Teslimat yönteminin geçerli olduğu iller

> Odoo alanı: `delivery.carrier` modelinde `state_ids`. `delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `carrier_id`, `state_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `state_id` | integer |  | `res_country_state` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |

## delivery_carrier_stock_warehouse_rel

Mağazadan teslim yapılan depolar

> Odoo alanı: `delivery.carrier` modelinde `warehouse_ids`. `website_sale_collect` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `delivery_carrier_id`, `stock_warehouse_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `stock_warehouse_id` | integer |  | `stock_warehouse` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `stock_warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | `stock_warehouse.id` alanına eşit |

## delivery_zip_prefix_rel

Teslimat yönteminin geçerli olduğu posta kodu ön ekleri

> Odoo alanı: `delivery.carrier` modelinde `zip_prefix_ids`. `delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `carrier_id`, `zip_prefix_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `zip_prefix_id` | integer |  | `delivery_zip_prefix` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `zip_prefix_id` | [`delivery_zip_prefix`](09-stok.md#delivery_zip_prefix) | `delivery_zip_prefix.id` alanına eşit |

## digest_digest_res_users_rel

Özet e-postasını alan kullanıcılar

> Odoo alanı: `res.users` modelinde `digest_ids`, `digest.digest` modelinde `user_ids`. `digest` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_users_id`, `digest_digest_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_users_id` | integer |  | `res_users` kaydının numarası |
| `digest_digest_id` | integer |  | `digest_digest` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `digest_digest_id` | [`digest_digest`](21-mesajlasma.md#digest_digest) | `digest_digest.id` alanına eşit |

## digest_tip_res_users_rel

İpucunu görmüş kullanıcılar

> Odoo alanı: `digest.tip` modelinde `user_ids`. `digest` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `digest_tip_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `digest_tip_id` | integer |  | `digest_tip` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `digest_tip_id` | [`digest_tip`](21-mesajlasma.md#digest_tip) | `digest_tip.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## discuss_call_history_im_livechat_channel_member_history_rel

Canlı destek sesli görüşmelerinin katılımcıları

> Odoo alanı: `discuss.call.history` modelinde `livechat_participant_history_ids`, `im_livechat.channel.member.history` modelinde `call_history_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_call_history_id`, `im_livechat_channel_member_history_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_call_history_id` | integer |  | `discuss_call_history` kaydının numarası |
| `im_livechat_channel_member_history_id` | integer |  | `im_livechat_channel_member_history` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_call_history_id` | [`discuss_call_history`](21-mesajlasma.md#discuss_call_history) | `discuss_call_history.id` alanına eşit |
| `im_livechat_channel_member_history_id` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | `im_livechat_channel_member_history.id` alanına eşit |

## discuss_channel_hr_department_rel

Kanala kendiliğinden üye olan departmanlar

> Odoo alanı: `discuss.channel` modelinde `subscription_department_ids`. `hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `hr_department_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `hr_department_id` | integer |  | `hr_department` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `hr_department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |

## discuss_channel_im_livechat_expertise_rel

Canlı destek görüşmesinde istenen uzmanlıklar

> Odoo alanı: `discuss.channel` modelinde `livechat_expertise_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `im_livechat_expertise_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `im_livechat_expertise_id` | integer |  | `im_livechat_expertise` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | `im_livechat_expertise.id` alanına eşit |

## discuss_channel_res_groups_rel

Kanala kendiliğinden üye olan yetki grupları

> Odoo alanı: `discuss.channel` modelinde `group_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## dock_location_stock_picking_type_rel

İşlem türünün yükleme yerleri

> Odoo alanı: `stock.picking.type` modelinde `dock_ids`. `stock_fleet` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_picking_type_id`, `stock_location_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | `stock_picking_type` kaydının numarası |
| `stock_location_id` | integer |  | `stock_location` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `stock_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |

## email_template_attachment_rel

E-posta şablonlarına eklenen dosyalar

> Odoo alanı: `mail.template` modelinde `attachment_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `email_template_id`, `attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `email_template_id` | integer |  | `mail_template` kaydının numarası |
| `attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## event_allowed_track_tags_rel

Etkinlikte konuşma önerirken seçilebilen etiketler

> Odoo alanı: `event.event` modelinde `allowed_track_tag_ids`. `website_event_track` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_event_id`, `event_track_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_event_id` | integer |  | `event_event` kaydının numarası |
| `event_track_tag_id` | integer |  | `event_track_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | `event_track_tag.id` alanına eşit |

## event_event_event_question_rel

Etkinliklerin kayıt soruları

> Odoo alanı: `event.event` modelinde `question_ids`, `event.event` modelinde `general_question_ids`, `event.event` modelinde `specific_question_ids`, `event.question` modelinde `event_ids`. `event` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_event_id`, `event_question_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_event_id` | integer |  | `event_event` kaydının numarası |
| `event_question_id` | integer |  | `event_question` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `event_question_id` | [`event_question`](22-etkinlik.md#event_question) | `event_question.id` alanına eşit |

## event_event_ticket_product_product_rel

Etkinlik biletiyle birlikte verilen ürünler

> Odoo alanı: `event.event.ticket` modelinde `additional_product_ids`. `event_product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_event_ticket_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_event_ticket_id` | integer |  | `event_event_ticket` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | `event_event_ticket.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## event_lead_request_event_lead_rule_rel

Toplu aday isteğinde çalışan kurallar

> Odoo alanı: `event.lead.request` modelinde `event_lead_rule_ids`. `event_crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_lead_request_id`, `event_lead_rule_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_lead_request_id` | integer |  | `event_lead_request` kaydının numarası |
| `event_lead_rule_id` | integer |  | `event_lead_rule` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_lead_request_id` | [`event_lead_request`](22-etkinlik.md#event_lead_request) | `event_lead_request.id` alanına eşit |
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | `event_lead_rule.id` alanına eşit |

## event_lead_rule_event_type_rel

Aday kuralının geçerli olduğu etkinlik şablonları

> Odoo alanı: `event.lead.rule` modelinde `event_type_ids`. `event_crm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_lead_rule_id`, `event_type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_lead_rule_id` | integer |  | `event_lead_rule` kaydının numarası |
| `event_type_id` | integer |  | `event_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | `event_lead_rule.id` alanına eşit |
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | `event_type.id` alanına eşit |

## event_question_event_type_rel

Etkinlik şablonunun kayıt soruları

> Odoo alanı: `event.type` modelinde `question_ids`, `event.question` modelinde `event_type_ids`. `event` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_type_id`, `event_question_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_type_id` | integer |  | `event_type` kaydının numarası |
| `event_question_id` | integer |  | `event_question` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | `event_type.id` alanına eşit |
| `event_question_id` | [`event_question`](22-etkinlik.md#event_question) | `event_question.id` alanına eşit |

## event_tag_event_type_rel

Etkinlik şablonunun etiketleri

> Odoo alanı: `event.type` modelinde `tag_ids`. `event` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_type_id`, `event_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_type_id` | integer |  | `event_type` kaydının numarası |
| `event_tag_id` | integer |  | `event_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | `event_type.id` alanına eşit |
| `event_tag_id` | [`event_tag`](22-etkinlik.md#event_tag) | `event_tag.id` alanına eşit |

## event_track_event_track_tag_rel

Oturumların etiketleri

> Odoo alanı: `event.track` modelinde `tag_ids`, `event.track.tag` modelinde `track_ids`. `website_event_track` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_track_id`, `event_track_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_track_id` | integer |  | `event_track` kaydının numarası |
| `event_track_tag_id` | integer |  | `event_track_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_track_id` | [`event_track`](22-etkinlik.md#event_track) | `event_track.id` alanına eşit |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | `event_track_tag.id` alanına eşit |

## event_track_tags_rel

Etkinliğin oturumlarında kullanılan etiketler

> Odoo alanı: `event.event` modelinde `tracks_tag_ids`. `website_event_track` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_event_id`, `event_track_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_event_id` | integer |  | `event_event` kaydının numarası |
| `event_track_tag_id` | integer |  | `event_track_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | `event_track_tag.id` alanına eşit |

## event_type_ticket_product_product_rel

Şablon biletiyle birlikte verilen ürünler

> Odoo alanı: `event.type.ticket` modelinde `additional_product_ids`. `event_product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_type_ticket_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_type_ticket_id` | integer |  | `event_type_ticket` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_type_ticket_id` | [`event_type_ticket`](22-etkinlik.md#event_type_ticket) | `event_type_ticket.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## fleet_service_type_fleet_vehicle_log_contract_rel

Araç sözleşmesine dahil hizmetler

> Odoo alanı: `fleet.vehicle.log.contract` modelinde `service_ids`. `fleet` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `fleet_vehicle_log_contract_id`, `fleet_service_type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fleet_vehicle_log_contract_id` | integer |  | `fleet_vehicle_log_contract` kaydının numarası |
| `fleet_service_type_id` | integer |  | `fleet_service_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fleet_vehicle_log_contract_id` | [`fleet_vehicle_log_contract`](12-filo.md#fleet_vehicle_log_contract) | `fleet_vehicle_log_contract.id` alanına eşit |
| `fleet_service_type_id` | [`fleet_service_type`](12-filo.md#fleet_service_type) | `fleet_service_type.id` alanına eşit |

## fleet_vehicle_model_vendors

Araç modelini satan firmalar

> Odoo alanı: `fleet.vehicle.model` modelinde `vendors`. `fleet` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `model_id`, `partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `model_id` | integer |  | `fleet_vehicle_model` kaydının numarası |
| `partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`fleet_vehicle_model`](12-filo.md#fleet_vehicle_model) | `fleet_vehicle_model.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## fleet_vehicle_vehicle_tag_rel

Araçların etiketleri

> Odoo alanı: `fleet.vehicle` modelinde `tag_ids`. `fleet` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `vehicle_tag_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vehicle_tag_id` | integer |  | `fleet_vehicle` kaydının numarası |
| `tag_id` | integer |  | `fleet_vehicle_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vehicle_tag_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | `fleet_vehicle.id` alanına eşit |
| `tag_id` | [`fleet_vehicle_tag`](12-filo.md#fleet_vehicle_tag) | `fleet_vehicle_tag.id` alanına eşit |

## forum_post_follower_rel

Forum yazısını izleyenler

> Odoo alanı: `forum.post` modelinde `follower_ids`. `website_forum` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `forum_post_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `forum_post_id` | integer |  | `forum_post` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | `forum_post.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## forum_post_res_users_rel

Forum yazısını sık kullanılanlara ekleyenler

> Odoo alanı: `forum.post` modelinde `favourite_ids`. `website_forum` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `forum_post_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `forum_post_id` | integer |  | `forum_post` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | `forum_post.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## forum_tag_follower_rel

Forum etiketini izleyenler

> Odoo alanı: `forum.tag` modelinde `follower_ids`. `website_forum` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `forum_tag_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `forum_tag_id` | integer |  | `forum_tag` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_tag_id` | [`forum_tag`](27-blog-forum.md#forum_tag) | `forum_tag.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## forum_tag_rel

Forum yazılarının etiketleri

> Odoo alanı: `forum.post` modelinde `tag_ids`, `forum.tag` modelinde `post_ids`. `website_forum` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `forum_post_id`, `forum_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `forum_post_id` | integer |  | `forum_post` kaydının numarası |
| `forum_tag_id` | integer |  | `forum_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | `forum_post.id` alanına eşit |
| `forum_tag_id` | [`forum_tag`](27-blog-forum.md#forum_tag) | `forum_tag.id` alanına eşit |

## gamification_badge_rule_badge_rel

Rozeti verebilmek için gereken rozetler

> Odoo alanı: `gamification.badge` modelinde `rule_auth_badge_ids`. `gamification` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `badge1_id`, `badge2_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `badge1_id` | integer |  | `gamification_badge` kaydının numarası |
| `badge2_id` | integer |  | `gamification_badge` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `badge1_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | `gamification_badge.id` alanına eşit |
| `badge2_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | `gamification_badge.id` alanına eşit |

## gamification_challenge_users_rel

Yarışmanın katılımcıları

> Odoo alanı: `gamification.challenge` modelinde `user_ids`. `gamification` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gamification_challenge_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gamification_challenge_id` | integer |  | `gamification_challenge` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gamification_challenge_id` | [`gamification_challenge`](30-oyunlastirma.md#gamification_challenge) | `gamification_challenge.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## gamification_invited_user_ids_rel

Yarışmaya önerilen kullanıcılar

> Odoo alanı: `gamification.challenge` modelinde `invited_user_ids`. `gamification` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gamification_challenge_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gamification_challenge_id` | integer |  | `gamification_challenge` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gamification_challenge_id` | [`gamification_challenge`](30-oyunlastirma.md#gamification_challenge) | `gamification_challenge.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## header_footer_quotation_template_rel

Teklif şablonunun kapak ve kapanış sayfaları

> Odoo alanı: `sale.order.template` modelinde `quotation_document_ids`, `quotation.document` modelinde `quotation_template_ids`. `sale_pdf_quote_builder` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_template_id`, `quotation_document_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_template_id` | integer |  | `sale_order_template` kaydının numarası |
| `quotation_document_id` | integer |  | `quotation_document` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_template_id` | [`sale_order_template`](05-satis.md#sale_order_template) | `sale_order_template.id` alanına eşit |
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | `quotation_document.id` alanına eşit |

## hr_applicant_category_hr_talent_pool_rel

Yetenek havuzlarının etiketleri

> Odoo alanı: `hr.talent.pool` modelinde `categ_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_talent_pool_id`, `hr_applicant_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_talent_pool_id` | integer |  | `hr_talent_pool` kaydının numarası |
| `hr_applicant_category_id` | integer |  | `hr_applicant_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_talent_pool_id` | [`hr_talent_pool`](16-ise-alim-yetkinlik.md#hr_talent_pool) | `hr_talent_pool.id` alanına eşit |
| `hr_applicant_category_id` | [`hr_applicant_category`](16-ise-alim-yetkinlik.md#hr_applicant_category) | `hr_applicant_category.id` alanına eşit |

## hr_applicant_hr_skill_rel

Adayların yetkinlikleri (özet)

> Odoo alanı: `hr.applicant` modelinde `skill_ids`. `hr_recruitment_skills` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_applicant_id`, `hr_skill_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_applicant_id` | integer |  | `hr_applicant` kaydının numarası |
| `hr_skill_id` | integer |  | `hr_skill` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | `hr_skill.id` alanına eşit |

## hr_applicant_hr_talent_pool_rel

Yetenek havuzlarındaki adaylar

> Odoo alanı: `hr.applicant` modelinde `talent_pool_ids`, `hr.talent.pool` modelinde `talent_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_applicant_id`, `hr_talent_pool_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_applicant_id` | integer |  | `hr_applicant` kaydının numarası |
| `hr_talent_pool_id` | integer |  | `hr_talent_pool` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |
| `hr_talent_pool_id` | [`hr_talent_pool`](16-ise-alim-yetkinlik.md#hr_talent_pool) | `hr_talent_pool.id` alanına eşit |

## hr_applicant_res_users_interviewers_rel

Başvurunun görüşmecileri

> Odoo alanı: `hr.applicant` modelinde `interviewer_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_applicant_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_applicant_id` | integer |  | `hr_applicant` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## hr_department_hr_leave_mandatory_day_rel

Zorunlu çalışma gününün geçerli olduğu departmanlar

> Odoo alanı: `hr.leave.mandatory.day` modelinde `department_ids`. `hr_holidays` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_leave_mandatory_day_id`, `hr_department_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_leave_mandatory_day_id` | integer |  | `hr_leave_mandatory_day` kaydının numarası |
| `hr_department_id` | integer |  | `hr_department` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_leave_mandatory_day_id` | [`hr_leave_mandatory_day`](15-izin-yoklama.md#hr_leave_mandatory_day) | `hr_leave_mandatory_day.id` alanına eşit |
| `hr_department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |

## hr_employee_hr_skill_rel

Çalışanların yetkinlikleri (özet)

> Odoo alanı: `hr.employee` modelinde `skill_ids`. `hr_skills` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_employee_id`, `hr_skill_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |
| `hr_skill_id` | integer |  | `hr_skill` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | `hr_skill.id` alanına eşit |

## hr_employee_pos_session_rel

Kasa oturumuna girmiş çalışanlar

> Odoo alanı: `pos.session` modelinde `logged_employee_ids`. `pos_hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_session_id`, `hr_employee_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_session_id` | integer |  | `pos_session` kaydının numarası |
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | `pos_session.id` alanına eşit |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## hr_expense_product_job_position_limit_hr_job_rel

Masraf sınırının geçerli olduğu iş pozisyonları

> Odoo alanı: `hr.expense.product.job.position.limit` modelinde `job_ids`. `hr_expense` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_expense_product_job_position_limit_id`, `hr_job_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_expense_product_job_position_limit_id` | integer |  | `hr_expense_product_job_position_limit` kaydının numarası |
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_expense_product_job_position_limit_id` | [`hr_expense_product_job_position_limit`](14-calisan.md#hr_expense_product_job_position_limit) | `hr_expense_product_job_position_limit.id` alanına eşit |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |

## hr_job_extended_interviewer_res_users

Pozisyonun başvurularında görev almış bütün görüşmeciler

> Odoo alanı: `hr.job` modelinde `extended_interviewer_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_job_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## hr_job_hr_job_tag_rel

İş pozisyonlarının etiketleri

> Odoo alanı: `hr.job` modelinde `tag_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_job_id`, `hr_job_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |
| `hr_job_tag_id` | integer |  | `hr_job_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `hr_job_tag_id` | [`hr_job_tag`](14-calisan.md#hr_job_tag) | `hr_job_tag.id` alanına eşit |

## hr_job_hr_leave_mandatory_day_rel

Zorunlu çalışma gününün geçerli olduğu iş pozisyonları

> Odoo alanı: `hr.leave.mandatory.day` modelinde `job_ids`. `hr_holidays` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_leave_mandatory_day_id`, `hr_job_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_leave_mandatory_day_id` | integer |  | `hr_leave_mandatory_day` kaydının numarası |
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_leave_mandatory_day_id` | [`hr_leave_mandatory_day`](15-izin-yoklama.md#hr_leave_mandatory_day) | `hr_leave_mandatory_day.id` alanına eşit |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |

## hr_job_hr_recruitment_stage_rel

İşe alım aşamasının geçerli olduğu pozisyonlar

> Odoo alanı: `hr.recruitment.stage` modelinde `job_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_recruitment_stage_id`, `hr_job_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_recruitment_stage_id` | integer |  | `hr_recruitment_stage` kaydının numarası |
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_recruitment_stage_id` | [`hr_recruitment_stage`](16-ise-alim-yetkinlik.md#hr_recruitment_stage) | `hr_recruitment_stage.id` alanına eşit |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |

## hr_job_hr_skill_rel

Pozisyonda istenen yetkinlikler (özet)

> Odoo alanı: `hr.job` modelinde `skill_ids`. `hr_skills` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_job_id`, `hr_skill_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |
| `hr_skill_id` | integer |  | `hr_skill` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | `hr_skill.id` alanına eşit |

## hr_job_res_users_rel

Pozisyonun görüşmecileri

> Odoo alanı: `hr.job` modelinde `interviewer_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_job_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_job_id` | integer |  | `hr_job` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## hr_time_rule_condition_work_entry_type_rel

Süre kuralının baktığı süre türleri

> Odoo alanı: `hr.time.rule` modelinde `condition_work_entry_type_ids`. `hr_work_entry` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `hr_time_rule_id`, `hr_work_entry_type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hr_time_rule_id` | integer |  | `hr_time_rule` kaydının numarası |
| `hr_work_entry_type_id` | integer |  | `hr_work_entry_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hr_time_rule_id` | [`hr_time_rule`](15-izin-yoklama.md#hr_time_rule) | `hr_time_rule.id` alanına eşit |
| `hr_work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |

## iap_account_res_company_rel

Ücretli hizmet hesabını kullanan şirketler

> Odoo alanı: `iap.account` modelinde `company_ids`. `iap` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `iap_account_id`, `res_company_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `iap_account_id` | integer |  | `iap_account` kaydının numarası |
| `res_company_id` | integer |  | `res_company` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `iap_account_id` | [`iap_account`](24-sistem.md#iap_account) | `iap_account.id` alanına eşit |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## iap_account_res_users_rel

Kredi azalınca uyarılan kullanıcılar

> Odoo alanı: `iap.account` modelinde `warning_user_ids`. `iap` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `iap_account_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `iap_account_id` | integer |  | `iap_account` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `iap_account_id` | [`iap_account`](24-sistem.md#iap_account) | `iap_account.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## im_livechat_channel_country_rel

Canlı destek kuralının geçerli olduğu ülkeler

> Odoo alanı: `im_livechat.channel.rule` modelinde `country_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `channel_id`, `country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | `im_livechat_channel_rule` kaydının numarası |
| `country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`im_livechat_channel_rule`](29-canli-destek.md#im_livechat_channel_rule) | `im_livechat_channel_rule.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## im_livechat_channel_im_user

Canlı destek kanalının temsilcileri

> Odoo alanı: `res.users` modelinde `livechat_channel_ids`, `im_livechat.channel` modelinde `user_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `user_id`, `channel_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | `res_users` kaydının numarası |
| `channel_id` | integer |  | `im_livechat_channel` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | `im_livechat_channel.id` alanına eşit |

## im_livechat_channel_member_history_discuss_channel_agent_rel

Görüşmedeki temsilciler

> Odoo alanı: `discuss.channel` modelinde `livechat_agent_partner_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## im_livechat_channel_member_history_discuss_channel_bot_rel

Görüşmedeki sohbet robotları

> Odoo alanı: `discuss.channel` modelinde `livechat_bot_partner_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## im_livechat_channel_member_history_discuss_channel_customer_rel

Görüşmedeki ziyaretçiler

> Odoo alanı: `discuss.channel` modelinde `livechat_customer_partner_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `discuss_channel_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | `discuss_channel` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## im_livechat_channel_member_history_im_livechat_expertise_rel

Görüşme anında temsilcinin uzmanlıkları

> Odoo alanı: `im_livechat.channel.member.history` modelinde `agent_expertise_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `im_livechat_channel_member_history_id`, `im_livechat_expertise_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `im_livechat_channel_member_history_id` | integer |  | `im_livechat_channel_member_history` kaydının numarası |
| `im_livechat_expertise_id` | integer |  | `im_livechat_expertise` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `im_livechat_channel_member_history_id` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | `im_livechat_channel_member_history.id` alanına eşit |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | `im_livechat_expertise.id` alanına eşit |

## im_livechat_expertise_res_users_settings_rel

Temsilcilerin uzmanlıkları

> Odoo alanı: `res.users.settings` modelinde `livechat_expertise_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_users_settings_id`, `im_livechat_expertise_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_users_settings_id` | integer |  | `res_users_settings` kaydının numarası |
| `im_livechat_expertise_id` | integer |  | `im_livechat_expertise` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_users_settings_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | `res_users_settings.id` alanına eşit |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | `im_livechat_expertise.id` alanına eşit |

## ir_act_report_xml_printer_printer_rel

Raporun gönderildiği yazıcılar

> Odoo alanı: `ir.actions.report` modelinde `printer_ids`, `printer.printer` modelinde `report_ids`. `printer` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_act_report_xml_id`, `printer_printer_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_act_report_xml_id` | integer |  | `ir_act_report_xml` kaydının numarası |
| `printer_printer_id` | integer |  | `printer_printer` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_act_report_xml_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `printer_printer_id` | [`printer_printer`](24-sistem.md#printer_printer) | `printer_printer.id` alanına eşit |

## ir_act_server_mail_message_subtype_rel

İzleyici eklerken seçilen mesaj alt türleri

> Odoo alanı: `ir.actions.server` modelinde `subtype_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_act_server_id`, `mail_message_subtype_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_act_server_id` | integer |  | `ir_act_server` kaydının numarası |
| `mail_message_subtype_id` | integer |  | `mail_message_subtype` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_act_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | `ir_act_server.id` alanına eşit |
| `mail_message_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |

## ir_act_server_res_partner_rel

Sunucu işleminin izleyici eklediği kişiler

> Odoo alanı: `ir.actions.server` modelinde `partner_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_act_server_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_act_server_id` | integer |  | `ir_act_server` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_act_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | `ir_act_server.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## ir_act_server_webhook_field_rel

Web bildirimiyle gönderilen alanlar

> Odoo alanı: `ir.actions.server` modelinde `webhook_field_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `server_id`, `field_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `server_id` | integer |  | `ir_act_server` kaydının numarası |
| `field_id` | integer |  | `ir_model_fields` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | `ir_act_server.id` alanına eşit |
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## ir_act_window_group_rel

Ekran işlemini kullanabilen gruplar

> Odoo alanı: `ir.actions.act_window` modelinde `group_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `act_id`, `gid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `act_id` | integer |  | `ir_act_window` kaydının numarası |
| `gid` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `act_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | `ir_act_window.id` alanına eşit |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## ir_attachment_pos_config_rel

Kiosk açılış görselleri

> Odoo alanı: `pos.config` modelinde `self_ordering_image_home_ids`. `pos_self_order` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `ir_attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `ir_attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## ir_embedded_actions_res_groups_rel

Gömülü işlemi görebilen gruplar

> Odoo alanı: `ir.embedded.actions` modelinde `groups_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_embedded_actions_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_embedded_actions_id` | integer |  | `ir_embedded_actions` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_embedded_actions_id` | [`ir_embedded_actions`](24-sistem.md#ir_embedded_actions) | `ir_embedded_actions.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## ir_exports_res_lang_rel

Dışa aktarma listesinin dilleri

> Odoo alanı: `ir.exports` modelinde `export_language_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_exports_id`, `res_lang_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_exports_id` | integer |  | `ir_exports` kaydının numarası |
| `res_lang_id` | integer |  | `res_lang` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_exports_id` | [`ir_exports`](24-sistem.md#ir_exports) | `ir_exports.id` alanına eşit |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |

## ir_filters_res_users_rel

Kayıtlı aramanın paylaşıldığı kullanıcılar

> Odoo alanı: `ir.filters` modelinde `user_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `ir_filters_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ir_filters_id` | integer |  | `ir_filters` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ir_filters_id` | [`ir_filters`](24-sistem.md#ir_filters) | `ir_filters.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## ir_model_fields_group_rel

Alanı görebilen gruplar

> Odoo alanı: `ir.model.fields` modelinde `groups`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `field_id`, `group_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `field_id` | integer |  | `ir_model_fields` kaydının numarası |
| `group_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## ir_model_spreadsheet_dashboard_rel

Panonun verisini aldığı modeller

> Odoo alanı: `spreadsheet.dashboard` modelinde `main_data_model_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_id`, `ir_model_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | `spreadsheet_dashboard` kaydının numarası |
| `ir_model_id` | integer |  | `ir_model` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |
| `ir_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |

## ir_ui_view_group_rel

Görünümü kullanabilen gruplar

> Odoo alanı: `ir.ui.view` modelinde `group_ids`, `res.groups` modelinde `view_access`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `view_id`, `group_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `view_id` | integer |  | `ir_ui_view` kaydının numarası |
| `group_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## job_favorite_recruiter_rel

Pozisyonu sık kullanılanlara ekleyen işe alımcılar

> Odoo alanı: `hr.job` modelinde `favorite_recruiter_ids`. `hr_recruitment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `job_id`, `recruiter_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `job_id` | integer |  | `hr_job` kaydının numarası |
| `recruiter_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `recruiter_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## loyalty_card_sale_order_rel

Siparişe uygulanan kuponlar

> Odoo alanı: `sale.order` modelinde `applied_coupon_ids`. `sale_loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_id`, `loyalty_card_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_id` | integer |  | `sale_order` kaydının numarası |
| `loyalty_card_id` | integer |  | `loyalty_card` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `loyalty_card_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | `loyalty_card.id` alanına eşit |

## loyalty_program_pos_config_rel

Programın geçerli olduğu kasalar

> Odoo alanı: `loyalty.program` modelinde `pos_config_ids`. `pos_loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `loyalty_program_id`, `pos_config_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loyalty_program_id` | integer |  | `loyalty_program` kaydının numarası |
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | `loyalty_program.id` alanına eşit |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |

## loyalty_program_product_pricelist_rel

Programın geçerli olduğu fiyat listeleri

> Odoo alanı: `loyalty.program` modelinde `pricelist_ids`. `loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `loyalty_program_id`, `product_pricelist_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loyalty_program_id` | integer |  | `loyalty_program` kaydının numarası |
| `product_pricelist_id` | integer |  | `product_pricelist` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | `loyalty_program.id` alanına eşit |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |

## loyalty_program_res_partner_rel

Programın geçerli olduğu cariler

> Odoo alanı: `loyalty.program` modelinde `partner_ids`. `loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `loyalty_program_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loyalty_program_id` | integer |  | `loyalty_program` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | `loyalty_program.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## loyalty_reward_product_product_rel

İndirimin uygulandığı ürünler

> Odoo alanı: `loyalty.reward` modelinde `discount_product_ids`. `loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `loyalty_reward_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `loyalty_reward_id` | integer |  | `loyalty_reward` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `loyalty_reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | `loyalty_reward.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## loyalty_rule_sale_order_rel

Siparişte koduyla açılan kurallar

> Odoo alanı: `sale.order` modelinde `code_enabled_rule_ids`. `sale_loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_id`, `loyalty_rule_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_id` | integer |  | `sale_order` kaydının numarası |
| `loyalty_rule_id` | integer |  | `loyalty_rule` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `loyalty_rule_id` | [`loyalty_rule`](19-sadakat.md#loyalty_rule) | `loyalty_rule.id` alanına eşit |

## lunch_alert_lunch_location_rel

Yemek duyurusunun gösterildiği yerler

> Odoo alanı: `lunch.alert` modelinde `location_ids`. `lunch` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `lunch_alert_id`, `lunch_location_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `lunch_alert_id` | integer |  | `lunch_alert` kaydının numarası |
| `lunch_location_id` | integer |  | `lunch_location` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `lunch_alert_id` | [`lunch_alert`](31-yemek.md#lunch_alert) | `lunch_alert.id` alanına eşit |
| `lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | `lunch_location.id` alanına eşit |

## lunch_location_lunch_supplier_rel

Yemek firmasının hizmet verdiği yerler

> Odoo alanı: `lunch.supplier` modelinde `available_location_ids`. `lunch` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `lunch_supplier_id`, `lunch_location_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `lunch_supplier_id` | integer |  | `lunch_supplier` kaydının numarası |
| `lunch_location_id` | integer |  | `lunch_location` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `lunch_supplier_id` | [`lunch_supplier`](31-yemek.md#lunch_supplier) | `lunch_supplier.id` alanına eşit |
| `lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | `lunch_location.id` alanına eşit |

## lunch_order_topping

Yemek siparişindeki ekstralar

> Odoo alanı: `lunch.order` modelinde `topping_ids_1`, `lunch.order` modelinde `topping_ids_2`, `lunch.order` modelinde `topping_ids_3`. `lunch` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `order_id`, `topping_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_id` | integer |  | `lunch_order` kaydının numarası |
| `topping_id` | integer |  | `lunch_topping` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`lunch_order`](31-yemek.md#lunch_order) | `lunch_order.id` alanına eşit |
| `topping_id` | [`lunch_topping`](31-yemek.md#lunch_topping) | `lunch_topping.id` alanına eşit |

## lunch_product_favorite_user_rel

Kullanıcıların sık kullandığı yemekler

> Odoo alanı: `res.users` modelinde `favorite_lunch_product_ids`, `lunch.product` modelinde `favorite_user_ids`. `lunch` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `user_id`, `product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | `res_users` kaydının numarası |
| `product_id` | integer |  | `lunch_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `product_id` | [`lunch_product`](31-yemek.md#lunch_product) | `lunch_product.id` alanına eşit |

## mail_activity_rel

Bir aktiviteden sonra önerilen aktivite türleri

> Odoo alanı: `mail.activity.type` modelinde `previous_type_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `recommended_id`, `activity_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `recommended_id` | integer |  | `mail_activity_type` kaydının numarası |
| `activity_id` | integer |  | `mail_activity_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `recommended_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `activity_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |

## mail_activity_type_mail_template_rel

Aktivite türünde kullanılan e-posta şablonları

> Odoo alanı: `mail.activity.type` modelinde `mail_template_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_activity_type_id`, `mail_template_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_activity_type_id` | integer |  | `mail_activity_type` kaydının numarası |
| `mail_template_id` | integer |  | `mail_template` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |

## mail_canned_response_res_groups_rel

Hazır yanıtı kullanabilen gruplar

> Odoo alanı: `mail.canned.response` modelinde `group_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_canned_response_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_canned_response_id` | integer |  | `mail_canned_response` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_canned_response_id` | [`mail_canned_response`](21-mesajlasma.md#mail_canned_response) | `mail_canned_response.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## mail_followers_mail_message_subtype_rel

İzleyicinin bildirim aldığı alt türler

> Odoo alanı: `mail.followers` modelinde `subtype_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_followers_id`, `mail_message_subtype_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_followers_id` | integer |  | `mail_followers` kaydının numarası |
| `mail_message_subtype_id` | integer |  | `mail_message_subtype` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_followers_id` | [`mail_followers`](21-mesajlasma.md#mail_followers) | `mail_followers.id` alanına eşit |
| `mail_message_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |

## mail_group_moderator_rel

E-posta grubunun onaylayıcıları

> Odoo alanı: `mail.group` modelinde `moderator_ids`. `mail_group` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_group_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_group_id` | integer |  | `mail_group` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_group_id` | [`mail_group`](21-mesajlasma.md#mail_group) | `mail_group.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## mail_mail_res_partner_cc_rel

Giden e-postanın bilgi alıcıları

> Odoo alanı: `mail.mail` modelinde `recipient_cc_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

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

## mail_mass_mailing_filter_rel

Toplu gönderimde seçilen alıcı süzgeçleri

> Odoo alanı: `mailing.mailing` modelinde `mailing_filter_ids`. `mass_mailing` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mailing_mailing_id`, `mailing_filter_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mailing_mailing_id` | integer |  | `mailing_mailing` kaydının numarası |
| `mailing_filter_id` | integer |  | `mailing_filter` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mailing_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `mailing_filter_id` | [`mailing_filter`](23-anket-bulten.md#mailing_filter) | `mailing_filter.id` alanına eşit |

## mail_mass_mailing_list_rel

Toplu gönderimin bülten listeleri

> Odoo alanı: `mailing.list` modelinde `mailing_ids`, `mailing.mailing` modelinde `contact_list_ids`. `mass_mailing` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mailing_list_id`, `mailing_mailing_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mailing_list_id` | integer |  | `mailing_list` kaydının numarası |
| `mailing_mailing_id` | integer |  | `mailing_mailing` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mailing_list_id` | [`mailing_list`](23-anket-bulten.md#mailing_list) | `mailing_list.id` alanına eşit |
| `mailing_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |

## mail_message_res_partner_bookmarked_rel

Mesajı yer imlerine ekleyenler

> Odoo alanı: `mail.message` modelinde `bookmarked_partner_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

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

## mail_message_res_partner_cc_rel

Mesajın bilgi alıcıları

> Odoo alanı: `mail.message` modelinde `partner_cc_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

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

## mail_scheduled_message_res_partner_cc_rel

İleri tarihli mesajın bilgi alıcıları

> Odoo alanı: `mail.scheduled.message` modelinde `partner_cc_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_scheduled_message_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_scheduled_message_id` | integer |  | `mail_scheduled_message` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | `mail_scheduled_message.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## mail_scheduled_message_res_partner_rel

İleri tarihli mesajın alıcıları

> Odoo alanı: `mail.scheduled.message` modelinde `partner_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_scheduled_message_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_scheduled_message_id` | integer |  | `mail_scheduled_message` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | `mail_scheduled_message.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## mail_template_ir_actions_report_rel

E-posta şablonuna eklenen raporlar

> Odoo alanı: `mail.template` modelinde `report_template_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mail_template_id`, `ir_actions_report_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_template_id` | integer |  | `mail_template` kaydının numarası |
| `ir_actions_report_id` | integer |  | `ir_act_report_xml` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `ir_actions_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |

## mailing_contact_res_partner_category_rel

Bülten kişilerinin etiketleri

> Odoo alanı: `mailing.contact` modelinde `tag_ids`. `mass_mailing` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mailing_contact_id`, `res_partner_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mailing_contact_id` | integer |  | `mailing_contact` kaydının numarası |
| `res_partner_category_id` | integer |  | `res_partner_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mailing_contact_id` | [`mailing_contact`](23-anket-bulten.md#mailing_contact) | `mailing_contact.id` alanına eşit |
| `res_partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | `res_partner_category.id` alanına eşit |

## maintenance_stage_maintenance_team_rel

Bakım aşamasını kullanan ekipler

> Odoo alanı: `maintenance.stage` modelinde `maintenance_team_ids`. `maintenance` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `maintenance_stage_id`, `maintenance_team_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `maintenance_stage_id` | integer |  | `maintenance_stage` kaydının numarası |
| `maintenance_team_id` | integer |  | `maintenance_team` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `maintenance_stage_id` | [`maintenance_stage`](11-onarim-bakim.md#maintenance_stage) | `maintenance_stage.id` alanına eşit |
| `maintenance_team_id` | [`maintenance_team`](11-onarim-bakim.md#maintenance_team) | `maintenance_team.id` alanına eşit |

## maintenance_team_users_rel

Bakım ekiplerinin üyeleri

> Odoo alanı: `maintenance.team` modelinde `member_ids`. `maintenance` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `maintenance_team_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `maintenance_team_id` | integer |  | `maintenance_team` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `maintenance_team_id` | [`maintenance_team`](11-onarim-bakim.md#maintenance_team) | `maintenance_team.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## mass_mailing_ir_attachments_rel

Toplu gönderimin ekleri

> Odoo alanı: `mailing.mailing` modelinde `attachment_ids`. `mass_mailing` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mass_mailing_id`, `attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mass_mailing_id` | integer |  | `mailing_mailing` kaydının numarası |
| `attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## meeting_category_rel

Toplantıların etiketleri

> Odoo alanı: `calendar.event` modelinde `categ_ids`. `calendar` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `event_id`, `type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `event_id` | integer |  | `calendar_event` kaydının numarası |
| `type_id` | integer |  | `calendar_event_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `event_id` | [`calendar_event`](20-takvim.md#calendar_event) | `calendar_event.id` alanına eşit |
| `type_id` | [`calendar_event_type`](20-takvim.md#calendar_event_type) | `calendar_event_type.id` alanına eşit |

## module_country

Modülün ilgili olduğu ülkeler

> Odoo alanı: `ir.module.module` modelinde `country_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `module_id`, `country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `module_id` | integer |  | `ir_module_module` kaydının numarası |
| `country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `module_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | `ir_module_module.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## mrp_bom_byproduct_product_template_attribute_value_rel

Yan ürünün geçerli olduğu varyant değerleri

> Odoo alanı: `mrp.bom.byproduct` modelinde `bom_product_template_attribute_value_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_bom_byproduct_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_bom_byproduct_id` | integer |  | `mrp_bom_byproduct` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_bom_byproduct_id` | [`mrp_bom_byproduct`](10-uretim.md#mrp_bom_byproduct) | `mrp_bom_byproduct.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## mrp_bom_subcontractor

Reçetenin fason üreticileri

> Odoo alanı: `mrp.bom` modelinde `subcontractor_ids`. `mrp_subcontracting` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_bom_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_bom_id` | integer |  | `mrp_bom` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | `mrp_bom.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## mrp_production_stock_landed_cost_rel

Ek maliyetin uygulandığı üretim emirleri

> Odoo alanı: `stock.landed.cost` modelinde `mrp_production_ids`. `mrp_landed_costs` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_landed_cost_id`, `mrp_production_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_landed_cost_id` | integer |  | `stock_landed_cost` kaydının numarası |
| `mrp_production_id` | integer |  | `mrp_production` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_landed_cost_id` | [`stock_landed_cost`](09-stok.md#stock_landed_cost) | `stock_landed_cost.id` alanına eşit |
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |

## mrp_routing_workcenter_dependencies_rel

Birbirini bekleyen operasyonlar

> Odoo alanı: `mrp.routing.workcenter` modelinde `blocked_by_operation_ids`, `mrp.routing.workcenter` modelinde `needed_by_operation_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `operation_id`, `blocked_by_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `operation_id` | integer |  | `mrp_routing_workcenter` kaydının numarası |
| `blocked_by_id` | integer |  | `mrp_routing_workcenter` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `operation_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |
| `blocked_by_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |

## mrp_routing_workcenter_product_template_attribute_value_rel

Operasyonun geçerli olduğu varyant değerleri

> Odoo alanı: `mrp.routing.workcenter` modelinde `bom_product_template_attribute_value_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_routing_workcenter_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_routing_workcenter_id` | integer |  | `mrp_routing_workcenter` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_routing_workcenter_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | `mrp_routing_workcenter.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## mrp_unbuild_stock_lot_rel

Sökülen lot ve seri numaraları

> Odoo alanı: `mrp.unbuild` modelinde `lot_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_unbuild_id`, `stock_lot_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_unbuild_id` | integer |  | `mrp_unbuild` kaydının numarası |
| `stock_lot_id` | integer |  | `stock_lot` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | `mrp_unbuild.id` alanına eşit |
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | `stock_lot.id` alanına eşit |

## mrp_workcenter_alternative_rel

Birbirinin yerine kullanılan iş merkezleri

> Odoo alanı: `mrp.workcenter` modelinde `alternative_workcenter_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `workcenter_id`, `alternative_workcenter_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `workcenter_id` | integer |  | `mrp_workcenter` kaydının numarası |
| `alternative_workcenter_id` | integer |  | `mrp_workcenter` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |
| `alternative_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |

## mrp_workcenter_mrp_workcenter_tag_rel

İş merkezlerinin etiketleri

> Odoo alanı: `mrp.workcenter` modelinde `tag_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_workcenter_id`, `mrp_workcenter_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_workcenter_id` | integer |  | `mrp_workcenter` kaydının numarası |
| `mrp_workcenter_tag_id` | integer |  | `mrp_workcenter_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | `mrp_workcenter.id` alanına eşit |
| `mrp_workcenter_tag_id` | [`mrp_workcenter_tag`](10-uretim.md#mrp_workcenter_tag) | `mrp_workcenter_tag.id` alanına eşit |

## mrp_workorder_mo_analytic_rel

İş emrinin üretim emri analitiğine yazdığı kayıtlar

> Odoo alanı: `mrp.workorder` modelinde `mo_analytic_account_line_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_workorder_id`, `account_analytic_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_workorder_id` | integer |  | `mrp_workorder` kaydının numarası |
| `account_analytic_line_id` | integer |  | `account_analytic_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | `account_analytic_line.id` alanına eşit |

## mrp_workorder_wc_analytic_rel

İş emrinin iş merkezi analitiğine yazdığı kayıtlar

> Odoo alanı: `mrp.workorder` modelinde `wc_analytic_account_line_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `mrp_workorder_id`, `account_analytic_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrp_workorder_id` | integer |  | `mrp_workorder` kaydının numarası |
| `account_analytic_line_id` | integer |  | `account_analytic_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mrp_workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | `mrp_workorder.id` alanına eşit |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | `account_analytic_line.id` alanına eşit |

## onboarding_onboarding_onboarding_onboarding_step_rel

Kurulum panelinin adımları

> Odoo alanı: `onboarding.onboarding` modelinde `step_ids`, `onboarding.onboarding.step` modelinde `onboarding_ids`. `onboarding` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `onboarding_onboarding_id`, `onboarding_onboarding_step_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `onboarding_onboarding_id` | integer |  | `onboarding_onboarding` kaydının numarası |
| `onboarding_onboarding_step_id` | integer |  | `onboarding_onboarding_step` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `onboarding_onboarding_id` | [`onboarding_onboarding`](24-sistem.md#onboarding_onboarding) | `onboarding_onboarding.id` alanına eşit |
| `onboarding_onboarding_step_id` | [`onboarding_onboarding_step`](24-sistem.md#onboarding_onboarding_step) | `onboarding_onboarding_step.id` alanına eşit |

## onboarding_progress_onboarding_progress_step_rel

Kurulum ilerlemesinin adım kayıtları

> Odoo alanı: `onboarding.progress` modelinde `progress_step_ids`, `onboarding.progress.step` modelinde `progress_ids`. `onboarding` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `onboarding_progress_id`, `onboarding_progress_step_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `onboarding_progress_id` | integer |  | `onboarding_progress` kaydının numarası |
| `onboarding_progress_step_id` | integer |  | `onboarding_progress_step` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `onboarding_progress_id` | [`onboarding_progress`](24-sistem.md#onboarding_progress) | `onboarding_progress.id` alanına eşit |
| `onboarding_progress_step_id` | [`onboarding_progress_step`](24-sistem.md#onboarding_progress_step) | `onboarding_progress_step.id` alanına eşit |

## payment_country_rel

Ödeme sağlayıcısının geçerli olduğu ülkeler

> Odoo alanı: `payment.provider` modelinde `available_country_ids`. `payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `payment_id`, `country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `payment_id` | integer |  | `payment_provider` kaydının numarası |
| `country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | `payment_provider.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## payment_currency_rel

Ödeme sağlayıcısının para birimleri

> Odoo alanı: `payment.provider` modelinde `available_currency_ids`. `payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `payment_provider_id`, `currency_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `payment_provider_id` | integer |  | `payment_provider` kaydının numarası |
| `currency_id` | integer |  | `res_currency` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | `payment_provider.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |

## payment_method_res_country_rel

Ödeme yönteminin desteklediği ülkeler

> Odoo alanı: `payment.method` modelinde `supported_country_ids`. `payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `payment_method_id`, `res_country_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `payment_method_id` | integer |  | `payment_method` kaydının numarası |
| `res_country_id` | integer |  | `res_country` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_method_id` | [`payment_method`](04-cevrimici-odeme.md#payment_method) | `payment_method.id` alanına eşit |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## payment_method_res_currency_rel

Ödeme yönteminin desteklediği para birimleri

> Odoo alanı: `payment.method` modelinde `supported_currency_ids`. `payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `payment_method_id`, `res_currency_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `payment_method_id` | integer |  | `payment_method` kaydının numarası |
| `res_currency_id` | integer |  | `res_currency` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_method_id` | [`payment_method`](04-cevrimici-odeme.md#payment_method) | `payment_method.id` alanına eşit |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |

## payment_provider_pos_payment_method_rel

Kasadaki çevrim içi ödemenin sağlayıcıları

> Odoo alanı: `pos.payment.method` modelinde `online_payment_provider_ids`. `pos_online_payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_payment_method_id`, `payment_provider_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_payment_method_id` | integer |  | `pos_payment_method` kaydının numarası |
| `payment_provider_id` | integer |  | `payment_provider` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | `pos_payment_method.id` alanına eşit |
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | `payment_provider.id` alanına eşit |

## payment_provider_product_pricelist_rel

Ödeme sağlayıcısının geçerli olduğu fiyat listeleri

> Odoo alanı: `payment.provider` modelinde `available_pricelist_ids`. `account_payment` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `payment_provider_id`, `product_pricelist_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `payment_provider_id` | integer |  | `payment_provider` kaydının numarası |
| `product_pricelist_id` | integer |  | `product_pricelist` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | `payment_provider.id` alanına eşit |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |

## picking_type_favorite_user_rel

Stok işlem türünü sık kullanılanlara ekleyenler

> Odoo alanı: `stock.picking.type` modelinde `favorite_user_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `picking_type_id`, `user_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `picking_type_id` | integer |  | `stock_picking_type` kaydının numarası |
| `user_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## pos_bill_pos_config_rel

Kasanın banknot ve madeni paraları

> Odoo alanı: `pos.config` modelinde `default_bill_ids`, `pos.bill` modelinde `pos_config_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `pos_bill_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `pos_bill_id` | integer |  | `pos_bill` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `pos_bill_id` | [`pos_bill`](17-satis-noktasi.md#pos_bill) | `pos_bill.id` alanına eşit |

## pos_category_pos_config_rel

Kasada gösterilen ürün kategorileri

> Odoo alanı: `pos.category` modelinde `pos_config_ids`, `pos.config` modelinde `iface_available_categ_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_category_id`, `pos_config_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_category_id` | integer |  | `pos_category` kaydının numarası |
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | `pos_category.id` alanına eşit |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |

## pos_config_pos_note_rel

Kasada kullanılan hazır notlar

> Odoo alanı: `pos.config` modelinde `note_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `pos_note_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `pos_note_id` | integer |  | `pos_note` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `pos_note_id` | [`pos_note`](17-satis-noktasi.md#pos_note) | `pos_note.id` alanına eşit |

## pos_config_pos_preset_rel

Kasada kullanılan sipariş türleri

> Odoo alanı: `pos.config` modelinde `available_preset_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `pos_preset_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `pos_preset_id` | integer |  | `pos_preset` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `pos_preset_id` | [`pos_preset`](17-satis-noktasi.md#pos_preset) | `pos_preset.id` alanına eşit |

## pos_config_pos_self_order_custom_link_rel

Özel bağlantının gösterildiği kasalar

> Odoo alanı: `pos_self_order.custom_link` modelinde `pos_config_ids`. `pos_self_order` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_self_order_custom_link_id`, `pos_config_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_self_order_custom_link_id` | integer |  | `pos_self_order_custom_link` kaydının numarası |
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_self_order_custom_link_id` | [`pos_self_order_custom_link`](17-satis-noktasi.md#pos_self_order_custom_link) | `pos_self_order_custom_link.id` alanına eşit |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |

## pos_config_printer_rel

Kasanın hazırlık yazıcıları

> Odoo alanı: `pos.config` modelinde `preparation_printer_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `config_id`, `printer_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `config_id` | integer |  | `pos_config` kaydının numarası |
| `printer_id` | integer |  | `pos_printer` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | `pos_printer.id` alanına eşit |

## pos_config_product_pricelist_rel

Kasada seçilebilen fiyat listeleri

> Odoo alanı: `pos.config` modelinde `available_pricelist_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `product_pricelist_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `product_pricelist_id` | integer |  | `product_pricelist` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |

## pos_config_receipt_printer_rel

Kasanın fiş yazıcıları

> Odoo alanı: `pos.config` modelinde `receipt_printer_ids`, `pos.printer` modelinde `pos_config_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `config_id`, `printer_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `config_id` | integer |  | `pos_config` kaydının numarası |
| `printer_id` | integer |  | `pos_printer` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | `pos_printer.id` alanına eşit |

## pos_config_res_lang_rel

Kendi siparişi ekranının dilleri

> Odoo alanı: `pos.config` modelinde `self_ordering_available_language_ids`. `pos_self_order` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `res_lang_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `res_lang_id` | integer |  | `res_lang` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |

## pos_config_restaurant_floor_rel

Kasanın salonları

> Odoo alanı: `pos.config` modelinde `floor_ids`, `restaurant.floor` modelinde `pos_config_ids`. `pos_restaurant` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `restaurant_floor_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `restaurant_floor_id` | integer |  | `restaurant_floor` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `restaurant_floor_id` | [`restaurant_floor`](17-satis-noktasi.md#restaurant_floor) | `restaurant_floor.id` alanına eşit |

## pos_config_trust_relation

Açık siparişlerini paylaşan kasalar

> Odoo alanı: `pos.config` modelinde `trusted_config_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `is_trusting`, `is_trusted`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `is_trusting` | integer |  | `pos_config` kaydının numarası |
| `is_trusted` | integer |  | `pos_config` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `is_trusting` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `is_trusted` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |

## pos_hr_cashier_employee_hr_employee

Bütün kasa işlemlerini yapabilen çalışanlar

> Odoo alanı: `pos.config` modelinde `cashier_employee_ids`. `pos_hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `hr_employee_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## pos_hr_manager_employee_hr_employee

Kasada yönetici yetkili çalışanlar

> Odoo alanı: `pos.config` modelinde `manager_employee_ids`. `pos_hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `hr_employee_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## pos_hr_restrictive_employee_hr_employee

Kasada iskonto, iade ve iptal yapamayan çalışanlar

> Odoo alanı: `pos.config` modelinde `restrictive_employee_ids`. `pos_hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `hr_employee_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## pos_hr_supervised_employee_hr_employee

Ödemeyi kapatmak için üst onay gereken kasa çalışanları

> Odoo alanı: `pos.config` modelinde `supervised_employee_ids`. `pos_hr` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `hr_employee_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `hr_employee_id` | integer |  | `hr_employee` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |

## pos_order_line_product_template_attribute_value_rel

Kasa satırında seçilen özellik değerleri

> Odoo alanı: `pos.order.line` modelinde `attribute_value_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_order_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_order_line_id` | integer |  | `pos_order_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | `pos_order_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## pos_payment_method_config_fast_validation_relation

Kasada tek dokunuşla kullanılan ödeme yöntemleri

> Odoo alanı: `pos.config` modelinde `fast_payment_method_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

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

## pos_payment_method_res_currency_rel

Kasa ödeme yönteminin kabul ettiği para birimleri

> Odoo alanı: `pos.payment.method` modelinde `currency_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_payment_method_id`, `res_currency_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_payment_method_id` | integer |  | `pos_payment_method` kaydının numarası |
| `res_currency_id` | integer |  | `res_currency` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | `pos_payment_method.id` alanına eşit |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |

## pos_prep_line_product_template_attribute_value_rel

Hazırlık satırındaki özellik değerleri

> Odoo alanı: `pos.prep.line` modelinde `attribute_value_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_prep_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_prep_line_id` | integer |  | `pos_prep_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_prep_line_id` | [`pos_prep_line`](17-satis-noktasi.md#pos_prep_line) | `pos_prep_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## pos_product_optional_rel

Kasada birlikte önerilen ürünler

> Odoo alanı: `product.template` modelinde `pos_optional_product_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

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

## pos_self_order_background_rels

Kiosk arka plan görselleri

> Odoo alanı: `pos.config` modelinde `self_ordering_image_background_ids`. `pos_self_order` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `pos_config_id`, `ir_attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pos_config_id` | integer |  | `pos_config` kaydının numarası |
| `ir_attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | `pos_config.id` alanına eşit |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## printer_category_rel

Hazırlık yazıcısına giden ürün kategorileri

> Odoo alanı: `pos.printer` modelinde `product_categories_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `printer_id`, `category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `printer_id` | integer |  | `pos_printer` kaydının numarası |
| `category_id` | integer |  | `pos_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | `pos_printer.id` alanına eşit |
| `category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | `pos_category.id` alanına eşit |

## product_attribute_product_template_rel

Özelliği kullanan ürünler

> Odoo alanı: `product.attribute` modelinde `product_tmpl_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_attribute_id`, `product_template_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_attribute_id` | integer |  | `product_attribute` kaydının numarası |
| `product_template_id` | integer |  | `product_template` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_attribute_id` | [`product_attribute`](08-urun.md#product_attribute) | `product_attribute.id` alanına eşit |
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |

## product_category_stock_picking_type_rel

Toplama dalgasının ürün kategorileri

> Odoo alanı: `stock.picking.type` modelinde `wave_category_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_picking_type_id`, `product_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | `stock_picking_type` kaydının numarası |
| `product_category_id` | integer |  | `product_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `product_category_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |

## product_combo_product_template_rel

Kombo ürünün seçenek grupları

> Odoo alanı: `product.template` modelinde `combo_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `product_combo_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `product_combo_id` | integer |  | `product_combo` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_combo_id` | [`product_combo`](08-urun.md#product_combo) | `product_combo.id` alanına eşit |

## product_document_sale_pdf_form_field_rel

Ürün belgesindeki doldurulabilir alanlar

> Odoo alanı: `product.document` modelinde `form_field_ids`, `sale.pdf.form.field` modelinde `product_document_ids`. `sale_pdf_quote_builder` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_document_id`, `sale_pdf_form_field_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_document_id` | integer |  | `product_document` kaydının numarası |
| `sale_pdf_form_field_id` | integer |  | `sale_pdf_form_field` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_document_id` | [`product_document`](08-urun.md#product_document) | `product_document.id` alanına eşit |
| `sale_pdf_form_field_id` | [`sale_pdf_form_field`](05-satis.md#sale_pdf_form_field) | `sale_pdf_form_field.id` alanına eşit |

## product_feed_product_public_category_rel

Ürün listesine giren mağaza kategorileri

> Odoo alanı: `product.feed` modelinde `product_category_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_feed_id`, `product_public_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_feed_id` | integer |  | `product_feed` kaydının numarası |
| `product_public_category_id` | integer |  | `product_public_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_feed_id` | [`product_feed`](18-web-magaza.md#product_feed) | `product_feed.id` alanına eşit |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | `product_public_category.id` alanına eşit |

## product_image_attribute_value_rel

Görselin ait olduğu varyant değerleri

> Odoo alanı: `product.image` modelinde `attribute_value_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_image_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_image_id` | integer |  | `product_image` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_image_id` | [`product_image`](18-web-magaza.md#product_image) | `product_image.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_product_image_rel

Varyantların ek görselleri

> Odoo alanı: `product.product` modelinde `variant_image_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_product_id`, `product_image_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_product_id` | integer |  | `product_product` kaydının numarası |
| `product_image_id` | integer |  | `product_image` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `product_image_id` | [`product_image`](18-web-magaza.md#product_image) | `product_image.id` alanına eşit |

## product_product_product_template_rel

Ek maliyet kaleminin varsayılan olarak dağıtıldığı ürünler

> Odoo alanı: `product.template` modelinde `landed_cost_on_product_ids`. `stock_landed_costs` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## product_product_stock_landed_cost_lines_rel

Ek maliyet satırının dağıtıldığı ürünler

> Odoo alanı: `stock.landed.cost.lines` modelinde `apply_on_product_ids`. `stock_landed_costs` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_landed_cost_lines_id`, `product_product_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_landed_cost_lines_id` | integer |  | `stock_landed_cost_lines` kaydının numarası |
| `product_product_id` | integer |  | `product_product` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_landed_cost_lines_id` | [`stock_landed_cost_lines`](09-stok.md#stock_landed_cost_lines) | `stock_landed_cost_lines.id` alanına eşit |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

## product_product_uom_uom_rel

Varyantın ek ölçü birimleri

> Odoo alanı: `product.product` modelinde `extra_uom_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_product_id`, `uom_uom_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_product_id` | integer |  | `product_product` kaydının numarası |
| `uom_uom_id` | integer |  | `uom_uom` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## product_public_category_website_rel

Sitede satışı kapalı mağaza kategorileri

> Odoo alanı: `website` modelinde `prevent_sale_for_categories`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `website_id`, `product_public_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `website_id` | integer |  | `website` kaydının numarası |
| `product_public_category_id` | integer |  | `product_public_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | `product_public_category.id` alanına eşit |

## product_tag_delivery_carrier_excluded_rel

Teslimat yöntemini kapatan ürün etiketleri

> Odoo alanı: `delivery.carrier` modelinde `excluded_tag_ids`. `delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `delivery_carrier_id`, `product_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `product_tag_id` | integer |  | `product_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |

## product_tag_delivery_carrier_must_have_rel

Teslimat yöntemi için gereken ürün etiketleri

> Odoo alanı: `delivery.carrier` modelinde `must_have_tag_ids`. `delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `delivery_carrier_id`, `product_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | `delivery_carrier` kaydının numarası |
| `product_tag_id` | integer |  | `product_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | `product_tag.id` alanına eşit |

## product_template_attribute_excluded_value_ids_rel

Birlikte seçilemeyen özellik değerleri

> Odoo alanı: `product.template.attribute.value` modelinde `excluded_value_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_attribute_value_id`, `excluded_product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |
| `excluded_product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |
| `excluded_product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_template_attribute_value_purchase_order_line_rel

Satınalma satırında varyant oluşturmayan özellik değerleri

> Odoo alanı: `purchase.order.line` modelinde `product_no_variant_attribute_value_ids`. `purchase` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `purchase_order_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `purchase_order_line_id` | integer |  | `purchase_order_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `purchase_order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_template_attribute_value_sale_order_line_rel

Satış satırında varyant oluşturmayan özellik değerleri

> Odoo alanı: `sale.order.line` modelinde `product_no_variant_attribute_value_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_line_id` | integer |  | `sale_order_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_template_attribute_value_sale_order_template_line_rel

Teklif şablonu satırında varyant oluşturmayan özellik değerleri

> Odoo alanı: `sale.order.template.line` modelinde `product_no_variant_attribute_value_ids`. `sale_management` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_template_line_id`, `product_template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_template_line_id` | integer |  | `sale_order_template_line` kaydının numarası |
| `product_template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | `sale_order_template_line.id` alanına eşit |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## product_template_uom_uom_rel

Ürünün satılabildiği diğer ölçü birimleri

> Odoo alanı: `product.template` modelinde `uom_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `product_template_id`, `uom_uom_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_template_id` | integer |  | `product_template` kaydının numarası |
| `uom_uom_id` | integer |  | `uom_uom` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | `product_template.id` alanına eşit |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## project_allowed_internal_users_rel

Projeyi görebilen çalışanlar

> Odoo alanı: `project.project` modelinde `allowed_internal_user_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `project_project_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `project_project_id` | integer |  | `project_project` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## project_favorite_user_rel

Projeyi sık kullanılanlara ekleyenler

> Odoo alanı: `res.users` modelinde `favorite_project_ids`, `project.project` modelinde `favorite_user_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `user_id`, `project_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | `res_users` kaydının numarası |
| `project_id` | integer |  | `project_project` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |

## project_project_project_tags_rel

Projelerin etiketleri

> Odoo alanı: `project.project` modelinde `tag_ids`, `project.tags` modelinde `project_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `project_project_id`, `project_tags_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `project_project_id` | integer |  | `project_project` kaydının numarası |
| `project_tags_id` | integer |  | `project_tags` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `project_tags_id` | [`project_tags`](13-proje.md#project_tags) | `project_tags.id` alanına eşit |

## project_role_project_task_rel

Görevin rolleri

> Odoo alanı: `project.task` modelinde `role_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `project_task_id`, `project_role_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `project_task_id` | integer |  | `project_task` kaydının numarası |
| `project_role_id` | integer |  | `project_role` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `project_role_id` | [`project_role`](13-proje.md#project_role) | `project_role.id` alanına eşit |

## project_role_res_users_rel

Kullanıcıların proje rolleri

> Odoo alanı: `res.users` modelinde `project_role_ids`, `project.role` modelinde `user_ids`. `project` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_users_id`, `project_role_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_users_id` | integer |  | `res_users` kaydının numarası |
| `project_role_id` | integer |  | `project_role` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `project_role_id` | [`project_role`](13-proje.md#project_role) | `project_role.id` alanına eşit |

## purchase_order_line_accrual_move_rel

Satınalma satırının tahakkuk fişleri

> Odoo alanı: `purchase.order.line` modelinde `accrual_move_ids`. `purchase` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `order_line_id`, `move_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_line_id` | integer |  | `purchase_order_line` kaydının numarası |
| `move_id` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## quotation_document_sale_order_rel

Teklife eklenen kapak ve kapanış sayfaları

> Odoo alanı: `sale.order` modelinde `quotation_document_ids`. `sale_pdf_quote_builder` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_id`, `quotation_document_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_id` | integer |  | `sale_order` kaydının numarası |
| `quotation_document_id` | integer |  | `quotation_document` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | `quotation_document.id` alanına eşit |

## quotation_document_sale_pdf_form_field_rel

Kapak ve kapanış sayfasındaki doldurulabilir alanlar

> Odoo alanı: `quotation.document` modelinde `form_field_ids`, `sale.pdf.form.field` modelinde `quotation_document_ids`. `sale_pdf_quote_builder` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `quotation_document_id`, `sale_pdf_form_field_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `quotation_document_id` | integer |  | `quotation_document` kaydının numarası |
| `sale_pdf_form_field_id` | integer |  | `sale_pdf_form_field` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | `quotation_document.id` alanına eşit |
| `sale_pdf_form_field_id` | [`sale_pdf_form_field`](05-satis.md#sale_pdf_form_field) | `sale_pdf_form_field.id` alanına eşit |

## refunded_invoices

Kasa iade faturası ile asıl fatura

> Odoo alanı: `account.move` modelinde `pos_refunded_invoice_ids`. `point_of_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `refund_account_move`, `original_account_move`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `refund_account_move` | integer |  | `account_move` kaydının numarası |
| `original_account_move` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `refund_account_move` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `original_account_move` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## rel_badge_auth_users

Rozeti verebilen kullanıcılar

> Odoo alanı: `gamification.badge` modelinde `rule_auth_user_ids`. `gamification` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `gamification_badge_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gamification_badge_id` | integer |  | `gamification_badge` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gamification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | `gamification_badge.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## rel_slide_tag

Kurs içeriklerinin etiketleri

> Odoo alanı: `slide.slide` modelinde `tag_ids`. `website_slides` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `slide_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `slide_id` | integer |  | `slide_slide` kaydının numarası |
| `tag_id` | integer |  | `slide_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `slide_id` | [`slide_slide`](28-e-ogrenme.md#slide_slide) | `slide_slide.id` alanına eşit |
| `tag_id` | [`slide_tag`](28-e-ogrenme.md#slide_tag) | `slide_tag.id` alanına eşit |

## rel_upload_groups

Kursa içerik yükleyebilen gruplar

> Odoo alanı: `slide.channel` modelinde `upload_group_ids`. `website_slides` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `channel_id`, `group_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | `slide_channel` kaydının numarası |
| `group_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## repair_order_repair_tags_rel

Onarım emirlerinin etiketleri

> Odoo alanı: `repair.order` modelinde `tag_ids`. `repair` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `repair_order_id`, `repair_tags_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `repair_order_id` | integer |  | `repair_order` kaydının numarası |
| `repair_tags_id` | integer |  | `repair_tags` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `repair_order_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | `repair_order.id` alanına eşit |
| `repair_tags_id` | [`repair_tags`](11-onarim-bakim.md#repair_tags) | `repair_tags.id` alanına eşit |

## res_company_spreadsheet_dashboard_rel

Panonun geçerli olduğu şirketler

> Odoo alanı: `spreadsheet.dashboard` modelinde `company_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_id`, `res_company_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | `spreadsheet_dashboard` kaydının numarası |
| `res_company_id` | integer |  | `res_company` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## res_country_group_pricelist_rel

Fiyat listesinin geçerli olduğu ülke grupları

> Odoo alanı: `res.country.group` modelinde `pricelist_ids`, `product.pricelist` modelinde `country_group_ids`. `product` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_country_group_id`, `pricelist_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_country_group_id` | integer |  | `res_country_group` kaydının numarası |
| `pricelist_id` | integer |  | `product_pricelist` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | `res_country_group.id` alanına eşit |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | `product_pricelist.id` alanına eşit |

## res_country_group_res_country_state_rel

Ülke grubundan hariç tutulan iller

> Odoo alanı: `res.country.group` modelinde `exclude_state_ids`. `account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_country_group_id`, `res_country_state_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_country_group_id` | integer |  | `res_country_group` kaydının numarası |
| `res_country_state_id` | integer |  | `res_country_state` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | `res_country_group.id` alanına eşit |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |

## res_groups_report_rel

Raporu yazdırabilen gruplar

> Odoo alanı: `ir.actions.report` modelinde `group_ids`. `base` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `uid`, `gid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `uid` | integer |  | `ir_act_report_xml` kaydının numarası |
| `gid` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `uid` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## res_groups_slide_channel_rel

Üyeleri kursa kendiliğinden katılan gruplar

> Odoo alanı: `slide.channel` modelinde `enroll_group_ids`. `website_slides` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `slide_channel_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `slide_channel_id` | integer |  | `slide_channel` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## res_groups_spreadsheet_dashboard_rel

Panoyu görebilen gruplar

> Odoo alanı: `spreadsheet.dashboard` modelinde `group_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | `spreadsheet_dashboard` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## res_groups_website_menu_rel

Site menüsünü görebilen gruplar

> Odoo alanı: `website.menu` modelinde `group_ids`. `website` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `website_menu_id`, `res_groups_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `website_menu_id` | integer |  | `website_menu` kaydının numarası |
| `res_groups_id` | integer |  | `res_groups` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | `website_menu.id` alanına eşit |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

## res_lang_res_users_settings_rel

Canlı destek temsilcisinin konuştuğu diller

> Odoo alanı: `res.users.settings` modelinde `livechat_lang_ids`. `im_livechat` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_users_settings_id`, `res_lang_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_users_settings_id` | integer |  | `res_users_settings` kaydının numarası |
| `res_lang_id` | integer |  | `res_lang` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_users_settings_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | `res_users_settings.id` alanına eşit |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |

## res_lang_survey_survey_rel

Anketin dilleri

> Odoo alanı: `survey.survey` modelinde `lang_ids`. `survey` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `survey_survey_id`, `res_lang_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `survey_survey_id` | integer |  | `survey_survey` kaydının numarası |
| `res_lang_id` | integer |  | `res_lang` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `survey_survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |

## res_partner_res_partner_tag_rel

Kişilerin web sitesi etiketleri

> Odoo alanı: `res.partner` modelinde `website_tag_ids`, `res.partner.tag` modelinde `partner_ids`. `website_customer` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `partner_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | `res_partner` kaydının numarası |
| `tag_id` | integer |  | `res_partner_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `tag_id` | [`res_partner_tag`](01-kisi-sirket-kullanici.md#res_partner_tag) | `res_partner_tag.id` alanına eşit |

## res_partner_stock_lot_rel

Lotla ilişkili cariler

> Odoo alanı: `stock.lot` modelinde `partner_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_lot_id`, `res_partner_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_lot_id` | integer |  | `stock_lot` kaydının numarası |
| `res_partner_id` | integer |  | `res_partner` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | `stock_lot.id` alanına eşit |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## res_role_res_users_rel

Kullanıcıların mesajlaşma rolleri

> Odoo alanı: `res.users` modelinde `role_ids`, `res.role` modelinde `user_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `res_users_id`, `res_role_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_users_id` | integer |  | `res_users` kaydının numarası |
| `res_role_id` | integer |  | `res_role` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `res_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | `res_role.id` alanına eşit |

## res_users_spreadsheet_dashboard_favorite_filters_rel

Kayıtlı pano süzgecinin sahipleri

> Odoo alanı: `spreadsheet.dashboard.favorite.filters` modelinde `user_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_favorite_filters_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_favorite_filters_id` | integer |  | `spreadsheet_dashboard_favorite_filters` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_favorite_filters_id` | [`spreadsheet_dashboard_favorite_filters`](32-pano.md#spreadsheet_dashboard_favorite_filters) | `spreadsheet_dashboard_favorite_filters.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## res_users_spreadsheet_dashboard_rel

Panoyu sık kullanılanlara ekleyenler

> Odoo alanı: `spreadsheet.dashboard` modelinde `favorite_user_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | `spreadsheet_dashboard` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## res_users_survey_survey_rel

Anketi yönetebilen kullanıcılar

> Odoo alanı: `survey.survey` modelinde `restrict_user_ids`. `survey` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `survey_survey_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `survey_survey_id` | integer |  | `survey_survey` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `survey_survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## res_users_web_tour_tour_rel

Turu tamamlayan kullanıcılar

> Odoo alanı: `web_tour.tour` modelinde `user_consumed_ids`. `web_tour` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `web_tour_tour_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `web_tour_tour_id` | integer |  | `web_tour_tour` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `web_tour_tour_id` | [`web_tour_tour`](24-sistem.md#web_tour_tour) | `web_tour_tour.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## sale_order_disabled_auto_rewards_rel

Siparişte elle kaldırılan otomatik ödüller

> Odoo alanı: `sale.order` modelinde `disabled_auto_rewards`. `website_sale_loyalty` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_id`, `loyalty_reward_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_id` | integer |  | `sale_order` kaydının numarası |
| `loyalty_reward_id` | integer |  | `loyalty_reward` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `loyalty_reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | `loyalty_reward.id` alanına eşit |

## sale_order_line_accrual_move_rel

Satış satırının tahakkuk fişleri

> Odoo alanı: `sale.order.line` modelinde `accrual_move_ids`. `sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `order_line_id`, `move_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `order_line_id` | integer |  | `sale_order_line` kaydının numarası |
| `move_id` | integer |  | `account_move` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |

## sale_order_line_product_document_rel

Teklife eklenen ürün belgeleri

> Odoo alanı: `sale.order.line` modelinde `product_document_ids`. `sale_pdf_quote_builder` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_line_id`, `product_document_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_line_id` | integer |  | `sale_order_line` kaydının numarası |
| `product_document_id` | integer |  | `product_document` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `product_document_id` | [`product_document`](08-urun.md#product_document) | `product_document.id` alanına eşit |

## sale_order_line_stock_route_rel

Satış satırının stok rotaları

> Odoo alanı: `sale.order.line` modelinde `route_ids`. `sale_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `sale_order_line_id`, `stock_route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sale_order_line_id` | integer |  | `sale_order_line` kaydının numarası |
| `stock_route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `stock_route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## scheduled_message_attachment_rel

İleri tarihli mesajın dosyaları

> Odoo alanı: `mail.scheduled.message` modelinde `attachment_ids`. `mail` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `scheduled_message_id`, `attachment_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `scheduled_message_id` | integer |  | `mail_scheduled_message` kaydının numarası |
| `attachment_id` | integer |  | `ir_attachment` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | `mail_scheduled_message.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## slide_channel_prerequisite_slide_channel_rel

Kurstan önce bitirilmesi önerilen kurslar

> Odoo alanı: `slide.channel` modelinde `prerequisite_channel_ids`, `slide.channel` modelinde `prerequisite_of_channel_ids`. `website_slides` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `channel_id`, `prerequisite_channel_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | `slide_channel` kaydının numarası |
| `prerequisite_channel_id` | integer |  | `slide_channel` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `prerequisite_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |

## slide_channel_tag_rel

Kursların etiketleri

> Odoo alanı: `slide.channel` modelinde `tag_ids`, `slide.channel.tag` modelinde `channel_ids`. `website_slides` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `channel_id`, `tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | `slide_channel` kaydının numarası |
| `tag_id` | integer |  | `slide_channel_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `tag_id` | [`slide_channel_tag`](28-e-ogrenme.md#slide_channel_tag) | `slide_channel_tag.id` alanına eşit |

## spreadsheet_dashboard_allowed_users_rel

Panoyu görebilen kullanıcılar

> Odoo alanı: `spreadsheet.dashboard` modelinde `allowed_user_ids`. `spreadsheet_dashboard` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `spreadsheet_dashboard_id`, `res_users_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | `spreadsheet_dashboard` kaydının numarası |
| `res_users_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## stock_location_stock_picking_type_rel

Toplama dalgasının konumları

> Odoo alanı: `stock.picking.type` modelinde `wave_location_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_picking_type_id`, `stock_location_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | `stock_picking_type` kaydının numarası |
| `stock_location_id` | integer |  | `stock_location` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | `stock_picking_type.id` alanına eşit |
| `stock_location_id` | [`stock_location`](09-stok.md#stock_location) | `stock_location.id` alanına eşit |

## stock_move_created_purchase_line_rel

Stok ihtiyacı için açılan satınalma satırları

> Odoo alanı: `stock.move` modelinde `created_purchase_line_ids`, `purchase.order.line` modelinde `move_dest_ids`. `purchase_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `created_purchase_line_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `stock_move` kaydının numarası |
| `created_purchase_line_id` | integer |  | `purchase_order_line` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `created_purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | `purchase_order_line.id` alanına eşit |

## stock_move_stock_scrap_reason_tag_rel

Hurda hareketinin nedenleri

> Odoo alanı: `stock.move` modelinde `scrap_reason_tag_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_move_id`, `stock_scrap_reason_tag_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_move_id` | integer |  | `stock_move` kaydının numarası |
| `stock_scrap_reason_tag_id` | integer |  | `stock_scrap_reason_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `stock_scrap_reason_tag_id` | [`stock_scrap_reason_tag`](09-stok.md#stock_scrap_reason_tag) | `stock_scrap_reason_tag.id` alanına eşit |

## stock_package_history_stock_picking_rel

Paket geçmişinin transferleri

> Odoo alanı: `stock.package.history` modelinde `picking_ids`, `stock.picking` modelinde `package_history_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_package_history_id`, `stock_picking_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_package_history_id` | integer |  | `stock_package_history` kaydının numarası |
| `stock_picking_id` | integer |  | `stock_picking` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_package_history_id` | [`stock_package_history`](09-stok.md#stock_package_history) | `stock_package_history.id` alanına eşit |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | `stock_picking.id` alanına eşit |

## stock_package_type_stock_putaway_rule_rel

Yerleştirme kuralının paket türleri

> Odoo alanı: `stock.putaway.rule` modelinde `package_type_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_putaway_rule_id`, `stock_package_type_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_putaway_rule_id` | integer |  | `stock_putaway_rule` kaydının numarası |
| `stock_package_type_id` | integer |  | `stock_package_type` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_putaway_rule_id` | [`stock_putaway_rule`](09-stok.md#stock_putaway_rule) | `stock_putaway_rule.id` alanına eşit |
| `stock_package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | `stock_package_type.id` alanına eşit |

## stock_package_type_stock_route_rel

Paket türünün stok rotaları

> Odoo alanı: `stock.package.type` modelinde `route_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `stock_package_type_id`, `stock_route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stock_package_type_id` | integer |  | `stock_package_type` kaydının numarası |
| `stock_route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stock_package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | `stock_package_type.id` alanına eşit |
| `stock_route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## stock_reference_pos_order_rel

Stok referanslarının kasa siparişleri

> Odoo alanı: `stock.reference` modelinde `pos_order_ids`, `pos.order` modelinde `stock_reference_ids`. `pos_stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `reference_id`, `pos_order_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `reference_id` | integer |  | `stock_reference` kaydının numarası |
| `pos_order_id` | integer |  | `pos_order` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | `pos_order.id` alanına eşit |

## stock_reference_repair_rel

Stok referanslarının onarım emirleri

> Odoo alanı: `repair.order` modelinde `reference_ids`. `repair` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `repair_id`, `reference_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `repair_id` | integer |  | `repair_order` kaydının numarası |
| `reference_id` | integer |  | `stock_reference` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `repair_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | `repair_order.id` alanına eşit |
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | `stock_reference.id` alanına eşit |

## stock_route_move

Stok hareketinde öncelik verilen rotalar

> Odoo alanı: `stock.move` modelinde `route_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `stock_move` kaydının numarası |
| `route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## stock_route_shipping

Teslimat yönteminin stok rotaları

> Odoo alanı: `delivery.carrier` modelinde `route_ids`. `stock_delivery` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `shipping_id`, `route_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `shipping_id` | integer |  | `delivery_carrier` kaydının numarası |
| `route_id` | integer |  | `stock_route` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `shipping_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | `delivery_carrier.id` alanına eşit |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | `stock_route.id` alanına eşit |

## survey_question_survey_question_answer_rel

Koşullu soruyu açan yanıtlar

> Odoo alanı: `survey.question` modelinde `triggering_answer_ids`. `survey` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `survey_question_id`, `survey_question_answer_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `survey_question_id` | integer |  | `survey_question` kaydının numarası |
| `survey_question_answer_id` | integer |  | `survey_question_answer` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `survey_question_id` | [`survey_question`](23-anket-bulten.md#survey_question) | `survey_question.id` alanına eşit |
| `survey_question_answer_id` | [`survey_question_answer`](23-anket-bulten.md#survey_question_answer) | `survey_question_answer.id` alanına eşit |

## survey_question_survey_user_input_rel

Katılımcıya sorulan sorular

> Odoo alanı: `survey.user_input` modelinde `predefined_question_ids`. `survey` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `survey_user_input_id`, `survey_question_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `survey_user_input_id` | integer |  | `survey_user_input` kaydının numarası |
| `survey_question_id` | integer |  | `survey_question` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `survey_user_input_id` | [`survey_user_input`](23-anket-bulten.md#survey_user_input) | `survey_user_input.id` alanına eşit |
| `survey_question_id` | [`survey_question`](23-anket-bulten.md#survey_question) | `survey_question.id` alanına eşit |

## team_favorite_user_rel

Satış ekibini sık kullanılanlara ekleyenler

> Odoo alanı: `crm.team` modelinde `favorite_user_ids`. `sales_team` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `team_id`, `user_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `team_id` | integer |  | `crm_team` kaydının numarası |
| `user_id` | integer |  | `res_users` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## template_attribute_value_mrp_production_rel

Üretim emrinde varyant oluşturmayan özellik değerleri

> Odoo alanı: `mrp.production` modelinde `never_product_template_attribute_value_ids`. `mrp` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `production_id`, `template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `production_id` | integer |  | `mrp_production` kaydının numarası |
| `template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
| `template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## template_attribute_value_stock_move_rel

Stok hareketinde varyant oluşturmayan özellik değerleri

> Odoo alanı: `stock.move` modelinde `never_product_template_attribute_value_ids`. `stock` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `template_attribute_value_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `stock_move` kaydının numarası |
| `template_attribute_value_id` | integer |  | `product_template_attribute_value` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | `stock_move.id` alanına eşit |
| `template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | `product_template_attribute_value.id` alanına eşit |

## uom_uom_website_rel

Sitede kısıtlanan ölçü birimleri

> Odoo alanı: `website` modelinde `restricted_uom_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `website_id`, `uom_uom_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `website_id` | integer |  | `website` kaydının numarası |
| `uom_uom_id` | integer |  | `uom_uom` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## utm_tag_rel

Kampanyaların etiketleri

> Odoo alanı: `utm.campaign` modelinde `tag_ids`. `utm` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `tag_id`, `campaign_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tag_id` | integer |  | `utm_campaign` kaydının numarası |
| `campaign_id` | integer |  | `utm_tag` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tag_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `campaign_id` | [`utm_tag`](06-crm.md#utm_tag) | `utm_tag.id` alanına eşit |

## website_extra_step_category_rel

Ödemede ek bilgi adımı isteyen mağaza kategorileri

> Odoo alanı: `website` modelinde `extra_step_category_ids`. `website_sale` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `website_id`, `product_public_category_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `website_id` | integer |  | `website` kaydının numarası |
| `product_public_category_id` | integer |  | `product_public_category` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | `product_public_category.id` alanına eşit |

## website_lang_rel

Sitenin dilleri

> Odoo alanı: `website` modelinde `language_ids`. `website` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `website_id`, `lang_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `website_id` | integer |  | `website` kaydının numarası |
| `lang_id` | integer |  | `res_lang` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |

## wip_move_production_rel

Yarı mamul fişinin üretim emirleri

> Odoo alanı: `account.move` modelinde `wip_production_ids`, `mrp.production` modelinde `wip_move_ids`. `mrp_account` modülüyle gelir. Sistem alanları yoktur.

**Birincil anahtar:** `move_id`, `production_id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `move_id` | integer |  | `account_move` kaydının numarası |
| `production_id` | integer |  | `mrp_production` kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | `mrp_production.id` alanına eşit |
