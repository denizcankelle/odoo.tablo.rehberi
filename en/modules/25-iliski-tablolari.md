# Many2many Relation Tables

[← Home](../README.md) · [Türkçe](../../moduller/25-iliski-tablolari.md) · 328 tables

| Table | Description |
|---|---|
| [`sale_order_line_invoice_rel`](#sale_order_line_invoice_rel) | Mapping of sales order lines to invoice lines |
| [`account_move_line_account_tax_rel`](#account_move_line_account_tax_rel) | Taxes applied to invoice lines |
| [`account_tax_sale_order_line_rel`](#account_tax_sale_order_line_rel) | Taxes on sales order lines |
| [`account_tax_purchase_order_line_rel`](#account_tax_purchase_order_line_rel) | Taxes on purchase order lines |
| [`account_tax_pos_order_line_rel`](#account_tax_pos_order_line_rel) | Taxes on POS order lines |
| [`expense_tax`](#expense_tax) | Taxes on expenses |
| [`account_tax_filiation_rel`](#account_tax_filiation_rel) | Group taxes and their child taxes |
| [`product_taxes_rel`](#product_taxes_rel) | Sales taxes of the product |
| [`product_supplier_taxes_rel`](#product_supplier_taxes_rel) | Purchase taxes of the product |
| [`account_account_tax_default_rel`](#account_account_tax_default_rel) | Default taxes of the account |
| [`account_account_account_tag`](#account_account_account_tag) | Account tags |
| [`account_account_tag_account_move_line_rel`](#account_account_tag_account_move_line_rel) | Tax report tags of journal items |
| [`account_account_tag_account_tax_repartition_line_rel`](#account_account_tag_account_tax_repartition_line_rel) | Tags of tax distribution lines |
| [`account_account_res_company_rel`](#account_account_res_company_rel) | Companies where accounts are valid |
| [`account_fiscal_position_account_tax_rel`](#account_fiscal_position_account_tax_rel) | Taxes valid in fiscal positions |
| [`account_move__account_payment`](#account_move__account_payment) | Mapping of documents to payments; the reconciliation itself is in `account_partial_reconcile` |
| [`account_payment_account_bank_statement_line_rel`](#account_payment_account_bank_statement_line_rel) | Mapping of bank transactions to payments |
| [`account_invoice_transaction_rel`](#account_invoice_transaction_rel) | Invoices and online payment transactions |
| [`sale_order_transaction_rel`](#sale_order_transaction_rel) | Sales orders and online payment transactions |
| [`account_move_purchase_order_rel`](#account_move_purchase_order_rel) | Purchase orders and vendor bills |
| [`purchase_order_stock_picking_rel`](#purchase_order_stock_picking_rel) | Purchase orders and receipts |
| [`sale_order_tag_rel`](#sale_order_tag_rel) | Tags of sales orders |
| [`crm_tag_rel`](#crm_tag_rel) | Tags of opportunities |
| [`res_partner_res_partner_category_rel`](#res_partner_res_partner_category_rel) | Tags of contacts |
| [`res_groups_users_rel`](#res_groups_users_rel) | Access groups of users |
| [`res_groups_implied_rel`](#res_groups_implied_rel) | Other groups that a group implies automatically |
| [`res_company_users_rel`](#res_company_users_rel) | Companies the user can access |
| [`res_country_res_country_group_rel`](#res_country_res_country_group_rel) | Countries of country groups |
| [`product_variant_combination`](#product_variant_combination) | Attribute values that form the variant |
| [`product_attribute_value_product_template_attribute_line_rel`](#product_attribute_value_product_template_attribute_line_rel) | Attribute values selected on the product |
| [`product_tag_product_template_rel`](#product_tag_product_template_rel) | Tags of product templates |
| [`product_tag_product_product_rel`](#product_tag_product_product_rel) | Tags added to variants |
| [`product_optional_rel`](#product_optional_rel) | Optional products suggested with the product |
| [`product_accessory_rel`](#product_accessory_rel) | Accessories suggested in the shop |
| [`product_alternative_rel`](#product_alternative_rel) | Similar products suggested in the shop |
| [`product_public_category_product_template_rel`](#product_public_category_product_template_rel) | Shop categories of products |
| [`pos_category_product_template_rel`](#pos_category_product_template_rel) | POS categories of products |
| [`stock_move_move_rel`](#stock_move_move_rel) | Consecutive stock moves (chain) |
| [`stock_move_line_consume_rel`](#stock_move_line_consume_rel) | Link between the consumed lot and the produced lot (traceability) |
| [`stock_reference_move_rel`](#stock_reference_move_rel) | Moves of stock references |
| [`stock_reference_sale_rel`](#stock_reference_sale_rel) | Sales orders of stock references |
| [`stock_reference_purchase_rel`](#stock_reference_purchase_rel) | Purchase orders of stock references |
| [`stock_reference_production_rel`](#stock_reference_production_rel) | Manufacturing orders of stock references |
| [`stock_route_product`](#stock_route_product) | Stock routes of products |
| [`stock_route_categ`](#stock_route_categ) | Stock routes of product categories |
| [`stock_route_warehouse`](#stock_route_warehouse) | Stock routes of warehouses |
| [`stock_wh_resupply_table`](#stock_wh_resupply_table) | Warehouses that resupply each other |
| [`stock_landed_cost_stock_picking_rel`](#stock_landed_cost_stock_picking_rel) | Transfers the landed cost was applied to |
| [`mrp_production_stock_lot_rel`](#mrp_production_stock_lot_rel) | Lot and serial numbers produced by the manufacturing order |
| [`mrp_production_group_rel`](#mrp_production_group_rel) | Manufacturing order groups that trigger each other |
| [`mrp_workorder_dependencies_rel`](#mrp_workorder_dependencies_rel) | Work orders waiting for each other |
| [`mrp_bom_line_product_template_attribute_value_rel`](#mrp_bom_line_product_template_attribute_value_rel) | Variant values the bill of materials line applies to |
| [`maintenance_request_res_users_rel`](#maintenance_request_res_users_rel) | Technicians assigned to the maintenance request |
| [`project_task_type_rel`](#project_task_type_rel) | Task stages used in projects |
| [`project_tags_project_task_rel`](#project_tags_project_task_rel) | Tags of tasks |
| [`task_dependencies_rel`](#task_dependencies_rel) | Other tasks the task is waiting for |
| [`employee_category_rel`](#employee_category_rel) | Tags of employees |
| [`employee_bank_account_rel`](#employee_bank_account_rel) | Bank accounts of employees |
| [`hr_applicant_hr_applicant_category_rel`](#hr_applicant_hr_applicant_category_rel) | Tags of applications |
| [`calendar_event_res_partner_rel`](#calendar_event_res_partner_rel) | People invited to the meeting |
| [`message_attachment_rel`](#message_attachment_rel) | Files attached to messages |
| [`mail_message_res_partner_rel`](#mail_message_res_partner_rel) | Recipients of the message |
| [`mail_mail_res_partner_rel`](#mail_mail_res_partner_rel) | Recipients of the outgoing email |
| [`pos_config_pos_payment_method_rel`](#pos_config_pos_payment_method_rel) | Payment methods used at the register |
| [`loyalty_rule_product_product_rel`](#loyalty_rule_product_product_rel) | Products the point rule applies to |
| [`event_event_event_tag_rel`](#event_event_event_tag_rel) | Tags of events |
| [`ir_act_server_group_rel`](#ir_act_server_group_rel) | Groups allowed to use the server action |
| [`ir_ui_menu_group_rel`](#ir_ui_menu_group_rel) | Groups that can see the menu |
| [`account_account_tag_product_template_rel`](#account_account_tag_product_template_rel) | Account tags of products |
| [`account_analytic_account_mrp_bom_rel`](#account_analytic_account_mrp_bom_rel) | Bills of materials linked to the analytic account |
| [`account_analytic_account_mrp_production_rel`](#account_analytic_account_mrp_production_rel) | Manufacturing orders linked to the analytic account |
| [`account_analytic_account_mrp_workcenter_rel`](#account_analytic_account_mrp_workcenter_rel) | Analytic accounts where the work center cost is recorded |
| [`account_analytic_line_stock_move_rel`](#account_analytic_line_stock_move_rel) | Analytic items created from stock moves |
| [`account_bank_statement_ir_attachment_rel`](#account_bank_statement_ir_attachment_rel) | Files attached to bank statements |
| [`account_cash_rounding_account_payment_method_line_rel`](#account_cash_rounding_account_payment_method_line_rel) | Payment methods the cash rounding applies to |
| [`account_cash_rounding_res_currency_rel`](#account_cash_rounding_res_currency_rel) | Currencies the cash rounding applies to |
| [`account_cash_rounding_res_partner_category_rel`](#account_cash_rounding_res_partner_category_rel) | Contact tags the cash rounding applies to |
| [`account_edi_format_account_journal_rel`](#account_edi_format_account_journal_rel) | Electronic document formats used on journals |
| [`account_fiscal_position_pos_config_rel`](#account_fiscal_position_pos_config_rel) | Fiscal positions that can be selected at the register |
| [`account_fiscal_position_res_country_state_rel`](#account_fiscal_position_res_country_state_rel) | States the fiscal position applies to |
| [`account_journal_account_reconcile_model_rel`](#account_journal_account_reconcile_model_rel) | Journals the reconciliation rule applies to |
| [`account_payment_method_line_res_company_rel`](#account_payment_method_line_res_company_rel) | Payment methods available for company expenses |
| [`account_reconcile_model_line_account_tax_rel`](#account_reconcile_model_line_account_tax_rel) | Taxes on the reconciliation counterpart line |
| [`account_reconcile_model_res_partner_rel`](#account_reconcile_model_res_partner_rel) | Contacts the reconciliation rule applies to |
| [`account_report_section_rel`](#account_report_section_rel) | Sub-reports of the composite financial report |
| [`account_tax_alternatives`](#account_tax_alternatives) | Taxes that replace each other in a fiscal position |
| [`account_tax_sale_order_template_line_rel`](#account_tax_sale_order_template_line_rel) | Taxes on quotation template lines |
| [`activity_attachment_rel`](#activity_attachment_rel) | Files attached to activities |
| [`adjusting_entries__account_move`](#adjusting_entries__account_move) | Adjusting (cut-off) entries and their original documents |
| [`badge_unlocked_definition_rel`](#badge_unlocked_definition_rel) | Goal definitions of the badge |
| [`base_automation_ir_model_fields_rel`](#base_automation_ir_model_fields_rel) | Fields that trigger the automation |
| [`base_automation_onchange_fields_rel`](#base_automation_onchange_fields_rel) | Fields that run the automation when changed on screen |
| [`blog_post_blog_tag_rel`](#blog_post_blog_tag_rel) | Tags of blog posts |
| [`calendar_alarm_calendar_event_rel`](#calendar_alarm_calendar_event_rel) | Reminders of meetings |
| [`card_campaign_card_campaign_tag_rel`](#card_campaign_card_campaign_tag_rel) | Tags of card campaigns |
| [`chatbot_script_answer_chatbot_script_step_rel`](#chatbot_script_answer_chatbot_script_step_rel) | Answers that open the chatbot step |
| [`chatbot_script_step_im_livechat_expertise_rel`](#chatbot_script_step_im_livechat_expertise_rel) | Expertise required in the forwarding step |
| [`crm_iap_lead_industry_crm_iap_lead_mining_request_rel`](#crm_iap_lead_industry_crm_iap_lead_mining_request_rel) | Industries selected in the lead search |
| [`crm_iap_lead_industry_crm_reveal_rule_rel`](#crm_iap_lead_industry_crm_reveal_rule_rel) | Industries selected in the visitor rule |
| [`crm_iap_lead_mining_request_crm_tag_rel`](#crm_iap_lead_mining_request_crm_tag_rel) | Tags given to leads coming from the search |
| [`crm_iap_lead_mining_request_res_country_rel`](#crm_iap_lead_mining_request_res_country_rel) | Countries selected in the lead search |
| [`crm_iap_lead_mining_request_res_country_state_rel`](#crm_iap_lead_mining_request_res_country_state_rel) | States selected in the lead search |
| [`crm_iap_lead_role_crm_reveal_rule_rel`](#crm_iap_lead_role_crm_reveal_rule_rel) | Other roles selected in the visitor rule |
| [`crm_lead_declined_partner`](#crm_lead_declined_partner) | Partners that declined the opportunity |
| [`crm_lead_event_registration_rel`](#crm_lead_event_registration_rel) | Leads created from event registrations |
| [`crm_lead_website_visitor_rel`](#crm_lead_website_visitor_rel) | Leads created from website visitors |
| [`crm_reveal_rule_crm_tag_rel`](#crm_reveal_rule_crm_tag_rel) | Tags the visitor rule gives to leads |
| [`crm_reveal_rule_res_country_rel`](#crm_reveal_rule_res_country_rel) | Countries the visitor rule applies to |
| [`crm_reveal_rule_res_country_state_rel`](#crm_reveal_rule_res_country_state_rel) | States the visitor rule applies to |
| [`crm_stage_crm_team_rel`](#crm_stage_crm_team_rel) | Sales teams that use the opportunity stage |
| [`crm_tag_event_lead_rule_rel`](#crm_tag_event_lead_rule_rel) | Tags the event rule gives to leads |
| [`crm_team_sale_order_template_rel`](#crm_team_sale_order_template_rel) | Sales teams that use the quotation template |
| [`data_recycle_model_res_users_rel`](#data_recycle_model_res_users_rel) | Users notified by the cleanup rule |
| [`delivery_carrier_country_rel`](#delivery_carrier_country_rel) | Countries the delivery method applies to |
| [`delivery_carrier_state_rel`](#delivery_carrier_state_rel) | States the delivery method applies to |
| [`delivery_carrier_stock_warehouse_rel`](#delivery_carrier_stock_warehouse_rel) | Warehouses offering in-store pickup |
| [`delivery_zip_prefix_rel`](#delivery_zip_prefix_rel) | ZIP code prefixes the delivery method applies to |
| [`digest_digest_res_users_rel`](#digest_digest_res_users_rel) | Users who receive the digest email |
| [`digest_tip_res_users_rel`](#digest_tip_res_users_rel) | Users who have seen the tip |
| [`discuss_call_history_im_livechat_channel_member_history_rel`](#discuss_call_history_im_livechat_channel_member_history_rel) | Participants of live chat voice calls |
| [`discuss_channel_hr_department_rel`](#discuss_channel_hr_department_rel) | Departments whose members join the channel automatically |
| [`discuss_channel_im_livechat_expertise_rel`](#discuss_channel_im_livechat_expertise_rel) | Expertise requested in the live chat session |
| [`discuss_channel_res_groups_rel`](#discuss_channel_res_groups_rel) | Access groups whose members join the channel automatically |
| [`dock_location_stock_picking_type_rel`](#dock_location_stock_picking_type_rel) | Loading docks of the operation type |
| [`email_template_attachment_rel`](#email_template_attachment_rel) | Files attached to email templates |
| [`event_allowed_track_tags_rel`](#event_allowed_track_tags_rel) | Tags that can be selected when proposing a talk at the event |
| [`event_event_event_question_rel`](#event_event_event_question_rel) | Registration questions of events |
| [`event_event_ticket_product_product_rel`](#event_event_ticket_product_product_rel) | Products given with the event ticket |
| [`event_lead_request_event_lead_rule_rel`](#event_lead_request_event_lead_rule_rel) | Rules run in the batch lead request |
| [`event_lead_rule_event_type_rel`](#event_lead_rule_event_type_rel) | Event templates the lead rule applies to |
| [`event_question_event_type_rel`](#event_question_event_type_rel) | Registration questions of the event template |
| [`event_tag_event_type_rel`](#event_tag_event_type_rel) | Tags of the event template |
| [`event_track_event_track_tag_rel`](#event_track_event_track_tag_rel) | Tags of talks |
| [`event_track_tags_rel`](#event_track_tags_rel) | Tags used in the talks of the event |
| [`event_type_ticket_product_product_rel`](#event_type_ticket_product_product_rel) | Products given with the template ticket |
| [`fleet_service_type_fleet_vehicle_log_contract_rel`](#fleet_service_type_fleet_vehicle_log_contract_rel) | Services included in the vehicle contract |
| [`fleet_vehicle_model_vendors`](#fleet_vehicle_model_vendors) | Vendors that sell the vehicle model |
| [`fleet_vehicle_vehicle_tag_rel`](#fleet_vehicle_vehicle_tag_rel) | Tags of vehicles |
| [`forum_post_follower_rel`](#forum_post_follower_rel) | Followers of the forum post |
| [`forum_post_res_users_rel`](#forum_post_res_users_rel) | Users who added the forum post to their favorites |
| [`forum_tag_follower_rel`](#forum_tag_follower_rel) | Followers of the forum tag |
| [`forum_tag_rel`](#forum_tag_rel) | Tags of forum posts |
| [`gamification_badge_rule_badge_rel`](#gamification_badge_rule_badge_rel) | Badges required to be able to grant the badge |
| [`gamification_challenge_users_rel`](#gamification_challenge_users_rel) | Participants of the challenge |
| [`gamification_invited_user_ids_rel`](#gamification_invited_user_ids_rel) | Users suggested for the challenge |
| [`header_footer_quotation_template_rel`](#header_footer_quotation_template_rel) | Header and footer pages of the quotation template |
| [`hr_applicant_category_hr_talent_pool_rel`](#hr_applicant_category_hr_talent_pool_rel) | Tags of talent pools |
| [`hr_applicant_hr_skill_rel`](#hr_applicant_hr_skill_rel) | Skills of applicants (summary) |
| [`hr_applicant_hr_talent_pool_rel`](#hr_applicant_hr_talent_pool_rel) | Applicants in talent pools |
| [`hr_applicant_res_users_interviewers_rel`](#hr_applicant_res_users_interviewers_rel) | Interviewers of the application |
| [`hr_department_hr_leave_mandatory_day_rel`](#hr_department_hr_leave_mandatory_day_rel) | Departments the mandatory day applies to |
| [`hr_employee_hr_skill_rel`](#hr_employee_hr_skill_rel) | Skills of employees (summary) |
| [`hr_employee_pos_session_rel`](#hr_employee_pos_session_rel) | Employees who logged in to the POS session |
| [`hr_expense_product_job_position_limit_hr_job_rel`](#hr_expense_product_job_position_limit_hr_job_rel) | Job positions the expense limit applies to |
| [`hr_job_extended_interviewer_res_users`](#hr_job_extended_interviewer_res_users) | All interviewers who took part in the applications for the position |
| [`hr_job_hr_job_tag_rel`](#hr_job_hr_job_tag_rel) | Tags of job positions |
| [`hr_job_hr_leave_mandatory_day_rel`](#hr_job_hr_leave_mandatory_day_rel) | Job positions the mandatory day applies to |
| [`hr_job_hr_recruitment_stage_rel`](#hr_job_hr_recruitment_stage_rel) | Positions the recruitment stage applies to |
| [`hr_job_hr_skill_rel`](#hr_job_hr_skill_rel) | Skills required for the position (summary) |
| [`hr_job_res_users_rel`](#hr_job_res_users_rel) | Interviewers of the position |
| [`hr_time_rule_condition_work_entry_type_rel`](#hr_time_rule_condition_work_entry_type_rel) | Work entry types the time rule looks at |
| [`iap_account_res_company_rel`](#iap_account_res_company_rel) | Companies that use the paid service account |
| [`iap_account_res_users_rel`](#iap_account_res_users_rel) | Users warned when credits run low |
| [`im_livechat_channel_country_rel`](#im_livechat_channel_country_rel) | Countries the live chat rule applies to |
| [`im_livechat_channel_im_user`](#im_livechat_channel_im_user) | Agents of the live chat channel |
| [`im_livechat_channel_member_history_discuss_channel_agent_rel`](#im_livechat_channel_member_history_discuss_channel_agent_rel) | Agents in the session |
| [`im_livechat_channel_member_history_discuss_channel_bot_rel`](#im_livechat_channel_member_history_discuss_channel_bot_rel) | Chatbots in the session |
| [`im_livechat_channel_member_history_discuss_channel_customer_rel`](#im_livechat_channel_member_history_discuss_channel_customer_rel) | Visitors in the session |
| [`im_livechat_channel_member_history_im_livechat_expertise_rel`](#im_livechat_channel_member_history_im_livechat_expertise_rel) | Agent's expertise at the time of the session |
| [`im_livechat_expertise_res_users_settings_rel`](#im_livechat_expertise_res_users_settings_rel) | Expertise of agents |
| [`ir_act_report_xml_printer_printer_rel`](#ir_act_report_xml_printer_printer_rel) | Printers the report is sent to |
| [`ir_act_server_mail_message_subtype_rel`](#ir_act_server_mail_message_subtype_rel) | Message subtypes selected when adding followers |
| [`ir_act_server_res_partner_rel`](#ir_act_server_res_partner_rel) | People added as followers by the server action |
| [`ir_act_server_webhook_field_rel`](#ir_act_server_webhook_field_rel) | Fields sent with the webhook |
| [`ir_act_window_group_rel`](#ir_act_window_group_rel) | Groups allowed to use the window action |
| [`ir_attachment_pos_config_rel`](#ir_attachment_pos_config_rel) | Kiosk splash images |
| [`ir_embedded_actions_res_groups_rel`](#ir_embedded_actions_res_groups_rel) | Groups that can see the embedded action |
| [`ir_exports_res_lang_rel`](#ir_exports_res_lang_rel) | Languages of the export list |
| [`ir_filters_res_users_rel`](#ir_filters_res_users_rel) | Users the saved search is shared with |
| [`ir_model_fields_group_rel`](#ir_model_fields_group_rel) | Groups that can see the field |
| [`ir_model_spreadsheet_dashboard_rel`](#ir_model_spreadsheet_dashboard_rel) | Models the dashboard takes its data from |
| [`ir_ui_view_group_rel`](#ir_ui_view_group_rel) | Groups that can use the view |
| [`job_favorite_recruiter_rel`](#job_favorite_recruiter_rel) | Recruiters who added the position to their favorites |
| [`loyalty_card_sale_order_rel`](#loyalty_card_sale_order_rel) | Coupons applied to the order |
| [`loyalty_program_pos_config_rel`](#loyalty_program_pos_config_rel) | Points of sale where the program is valid |
| [`loyalty_program_product_pricelist_rel`](#loyalty_program_product_pricelist_rel) | Pricelists the program is valid for |
| [`loyalty_program_res_partner_rel`](#loyalty_program_res_partner_rel) | Contacts the program is valid for |
| [`loyalty_reward_product_product_rel`](#loyalty_reward_product_product_rel) | Products the discount applies to |
| [`loyalty_rule_sale_order_rel`](#loyalty_rule_sale_order_rel) | Rules unlocked on the order with a code |
| [`lunch_alert_lunch_location_rel`](#lunch_alert_lunch_location_rel) | Locations where the lunch alert is shown |
| [`lunch_location_lunch_supplier_rel`](#lunch_location_lunch_supplier_rel) | Locations served by the lunch vendor |
| [`lunch_order_topping`](#lunch_order_topping) | Extras on the lunch order |
| [`lunch_product_favorite_user_rel`](#lunch_product_favorite_user_rel) | Users' favorite dishes |
| [`mail_activity_rel`](#mail_activity_rel) | Activity types suggested after an activity |
| [`mail_activity_type_mail_template_rel`](#mail_activity_type_mail_template_rel) | Email templates used in the activity type |
| [`mail_canned_response_res_groups_rel`](#mail_canned_response_res_groups_rel) | Groups that can use the canned response |
| [`mail_followers_mail_message_subtype_rel`](#mail_followers_mail_message_subtype_rel) | Subtypes the follower is notified about |
| [`mail_group_moderator_rel`](#mail_group_moderator_rel) | Moderators of the mail group |
| [`mail_mail_res_partner_cc_rel`](#mail_mail_res_partner_cc_rel) | CC recipients of the outgoing email |
| [`mail_mass_mailing_filter_rel`](#mail_mass_mailing_filter_rel) | Recipient filters selected in the mass mailing |
| [`mail_mass_mailing_list_rel`](#mail_mass_mailing_list_rel) | Newsletter lists of the mass mailing |
| [`mail_message_res_partner_bookmarked_rel`](#mail_message_res_partner_bookmarked_rel) | People who bookmarked the message |
| [`mail_message_res_partner_cc_rel`](#mail_message_res_partner_cc_rel) | CC recipients of the message |
| [`mail_scheduled_message_res_partner_cc_rel`](#mail_scheduled_message_res_partner_cc_rel) | CC recipients of the scheduled message |
| [`mail_scheduled_message_res_partner_rel`](#mail_scheduled_message_res_partner_rel) | Recipients of the scheduled message |
| [`mail_template_ir_actions_report_rel`](#mail_template_ir_actions_report_rel) | Reports attached to the email template |
| [`mailing_contact_res_partner_category_rel`](#mailing_contact_res_partner_category_rel) | Tags of newsletter contacts |
| [`maintenance_stage_maintenance_team_rel`](#maintenance_stage_maintenance_team_rel) | Teams that use the maintenance stage |
| [`maintenance_team_users_rel`](#maintenance_team_users_rel) | Members of maintenance teams |
| [`mass_mailing_ir_attachments_rel`](#mass_mailing_ir_attachments_rel) | Attachments of the mass mailing |
| [`meeting_category_rel`](#meeting_category_rel) | Tags of meetings |
| [`module_country`](#module_country) | Countries the module relates to |
| [`mrp_bom_byproduct_product_template_attribute_value_rel`](#mrp_bom_byproduct_product_template_attribute_value_rel) | Variant values the by-product applies to |
| [`mrp_bom_subcontractor`](#mrp_bom_subcontractor) | Subcontractors of the bill of materials |
| [`mrp_production_stock_landed_cost_rel`](#mrp_production_stock_landed_cost_rel) | Manufacturing orders the landed cost was applied to |
| [`mrp_routing_workcenter_dependencies_rel`](#mrp_routing_workcenter_dependencies_rel) | Operations waiting for each other |
| [`mrp_routing_workcenter_product_template_attribute_value_rel`](#mrp_routing_workcenter_product_template_attribute_value_rel) | Variant values the operation applies to |
| [`mrp_unbuild_stock_lot_rel`](#mrp_unbuild_stock_lot_rel) | Lot and serial numbers unbuilt |
| [`mrp_workcenter_alternative_rel`](#mrp_workcenter_alternative_rel) | Work centers that can replace each other |
| [`mrp_workcenter_mrp_workcenter_tag_rel`](#mrp_workcenter_mrp_workcenter_tag_rel) | Tags of work centers |
| [`mrp_workorder_mo_analytic_rel`](#mrp_workorder_mo_analytic_rel) | Analytic items the work order writes for the manufacturing order |
| [`mrp_workorder_wc_analytic_rel`](#mrp_workorder_wc_analytic_rel) | Analytic items the work order writes for the work center |
| [`onboarding_onboarding_onboarding_onboarding_step_rel`](#onboarding_onboarding_onboarding_onboarding_step_rel) | Steps of the onboarding panel |
| [`onboarding_progress_onboarding_progress_step_rel`](#onboarding_progress_onboarding_progress_step_rel) | Step records of the onboarding progress |
| [`payment_country_rel`](#payment_country_rel) | Countries the payment provider is available in |
| [`payment_currency_rel`](#payment_currency_rel) | Currencies of the payment provider |
| [`payment_method_res_country_rel`](#payment_method_res_country_rel) | Countries supported by the payment method |
| [`payment_method_res_currency_rel`](#payment_method_res_currency_rel) | Currencies supported by the payment method |
| [`payment_provider_pos_payment_method_rel`](#payment_provider_pos_payment_method_rel) | Providers of the online payment at the register |
| [`payment_provider_product_pricelist_rel`](#payment_provider_product_pricelist_rel) | Pricelists the payment provider is available for |
| [`picking_type_favorite_user_rel`](#picking_type_favorite_user_rel) | Users who added the stock operation type to their favorites |
| [`pos_bill_pos_config_rel`](#pos_bill_pos_config_rel) | Bills and coins of the register |
| [`pos_category_pos_config_rel`](#pos_category_pos_config_rel) | Product categories shown at the register |
| [`pos_config_pos_note_rel`](#pos_config_pos_note_rel) | Predefined notes used at the register |
| [`pos_config_pos_preset_rel`](#pos_config_pos_preset_rel) | Order types used at the register |
| [`pos_config_pos_self_order_custom_link_rel`](#pos_config_pos_self_order_custom_link_rel) | Points of sale where the custom link is shown |
| [`pos_config_printer_rel`](#pos_config_printer_rel) | Preparation printers of the register |
| [`pos_config_product_pricelist_rel`](#pos_config_product_pricelist_rel) | Pricelists that can be selected at the register |
| [`pos_config_receipt_printer_rel`](#pos_config_receipt_printer_rel) | Receipt printers of the register |
| [`pos_config_res_lang_rel`](#pos_config_res_lang_rel) | Languages of the self-ordering screen |
| [`pos_config_restaurant_floor_rel`](#pos_config_restaurant_floor_rel) | Floors of the point of sale |
| [`pos_config_trust_relation`](#pos_config_trust_relation) | Points of sale that share their open orders |
| [`pos_hr_cashier_employee_hr_employee`](#pos_hr_cashier_employee_hr_employee) | Employees who can perform all POS operations |
| [`pos_hr_manager_employee_hr_employee`](#pos_hr_manager_employee_hr_employee) | Employees with manager rights at the POS |
| [`pos_hr_restrictive_employee_hr_employee`](#pos_hr_restrictive_employee_hr_employee) | Employees who cannot give discounts, refund or cancel at the POS |
| [`pos_hr_supervised_employee_hr_employee`](#pos_hr_supervised_employee_hr_employee) | POS employees who need a supervisor's approval to complete the payment |
| [`pos_order_line_product_template_attribute_value_rel`](#pos_order_line_product_template_attribute_value_rel) | Attribute values selected on the POS line |
| [`pos_payment_method_config_fast_validation_relation`](#pos_payment_method_config_fast_validation_relation) | Payment methods used with one tap at the register |
| [`pos_payment_method_res_currency_rel`](#pos_payment_method_res_currency_rel) | Currencies accepted by the POS payment method |
| [`pos_prep_line_product_template_attribute_value_rel`](#pos_prep_line_product_template_attribute_value_rel) | Attribute values on the preparation line |
| [`pos_product_optional_rel`](#pos_product_optional_rel) | Products suggested together at the POS |
| [`pos_self_order_background_rels`](#pos_self_order_background_rels) | Kiosk background images |
| [`printer_category_rel`](#printer_category_rel) | Product categories sent to the preparation printer |
| [`product_attribute_product_template_rel`](#product_attribute_product_template_rel) | Products that use the attribute |
| [`product_category_stock_picking_type_rel`](#product_category_stock_picking_type_rel) | Product categories of the wave |
| [`product_combo_product_template_rel`](#product_combo_product_template_rel) | Choice groups of the combo product |
| [`product_document_sale_pdf_form_field_rel`](#product_document_sale_pdf_form_field_rel) | Fillable fields in the product document |
| [`product_feed_product_public_category_rel`](#product_feed_product_public_category_rel) | Shop categories included in the product feed |
| [`product_image_attribute_value_rel`](#product_image_attribute_value_rel) | Variant values the image belongs to |
| [`product_product_image_rel`](#product_product_image_rel) | Extra images of variants |
| [`product_product_product_template_rel`](#product_product_product_template_rel) | Products the landed cost item is split over by default |
| [`product_product_stock_landed_cost_lines_rel`](#product_product_stock_landed_cost_lines_rel) | Products the landed cost line is split over |
| [`product_product_uom_uom_rel`](#product_product_uom_uom_rel) | Additional units of measure of the variant |
| [`product_public_category_website_rel`](#product_public_category_website_rel) | Shop categories whose sale is turned off on the website |
| [`product_tag_delivery_carrier_excluded_rel`](#product_tag_delivery_carrier_excluded_rel) | Product tags that disable the delivery method |
| [`product_tag_delivery_carrier_must_have_rel`](#product_tag_delivery_carrier_must_have_rel) | Product tags required for the delivery method |
| [`product_template_attribute_excluded_value_ids_rel`](#product_template_attribute_excluded_value_ids_rel) | Attribute values that cannot be selected together |
| [`product_template_attribute_value_purchase_order_line_rel`](#product_template_attribute_value_purchase_order_line_rel) | Attribute values on the purchase line that do not create a variant |
| [`product_template_attribute_value_sale_order_line_rel`](#product_template_attribute_value_sale_order_line_rel) | Attribute values on the sales order line that do not create a variant |
| [`product_template_attribute_value_sale_order_template_line_rel`](#product_template_attribute_value_sale_order_template_line_rel) | Attribute values on the quotation template line that do not create a variant |
| [`product_template_uom_uom_rel`](#product_template_uom_uom_rel) | Other units of measure the product can be sold in |
| [`project_allowed_internal_users_rel`](#project_allowed_internal_users_rel) | Employees who can see the project |
| [`project_favorite_user_rel`](#project_favorite_user_rel) | Users who added the project to their favorites |
| [`project_project_project_tags_rel`](#project_project_project_tags_rel) | Tags of projects |
| [`project_role_project_task_rel`](#project_role_project_task_rel) | Roles of the task |
| [`project_role_res_users_rel`](#project_role_res_users_rel) | Project roles of users |
| [`purchase_order_line_accrual_move_rel`](#purchase_order_line_accrual_move_rel) | Accrual entries of the purchase line |
| [`quotation_document_sale_order_rel`](#quotation_document_sale_order_rel) | Header and footer pages added to the quotation |
| [`quotation_document_sale_pdf_form_field_rel`](#quotation_document_sale_pdf_form_field_rel) | Fillable fields in the header or footer page |
| [`refunded_invoices`](#refunded_invoices) | POS refund invoices and their original invoices |
| [`rel_badge_auth_users`](#rel_badge_auth_users) | Users who can grant the badge |
| [`rel_slide_tag`](#rel_slide_tag) | Tags of course contents |
| [`rel_upload_groups`](#rel_upload_groups) | Groups that can upload content to the course |
| [`repair_order_repair_tags_rel`](#repair_order_repair_tags_rel) | Tags of repair orders |
| [`res_company_spreadsheet_dashboard_rel`](#res_company_spreadsheet_dashboard_rel) | Companies the dashboard is valid for |
| [`res_country_group_pricelist_rel`](#res_country_group_pricelist_rel) | Country groups the pricelist is valid for |
| [`res_country_group_res_country_state_rel`](#res_country_group_res_country_state_rel) | States excluded from the country group |
| [`res_groups_report_rel`](#res_groups_report_rel) | Groups that can print the report |
| [`res_groups_slide_channel_rel`](#res_groups_slide_channel_rel) | Groups whose members join the course automatically |
| [`res_groups_spreadsheet_dashboard_rel`](#res_groups_spreadsheet_dashboard_rel) | Groups that can see the dashboard |
| [`res_groups_website_menu_rel`](#res_groups_website_menu_rel) | Groups that can see the website menu |
| [`res_lang_res_users_settings_rel`](#res_lang_res_users_settings_rel) | Languages spoken by the live chat agent |
| [`res_lang_survey_survey_rel`](#res_lang_survey_survey_rel) | Languages of the survey |
| [`res_partner_res_partner_tag_rel`](#res_partner_res_partner_tag_rel) | Website tags of contacts |
| [`res_partner_stock_lot_rel`](#res_partner_stock_lot_rel) | Contacts related to the lot |
| [`res_role_res_users_rel`](#res_role_res_users_rel) | Messaging roles of users |
| [`res_users_spreadsheet_dashboard_favorite_filters_rel`](#res_users_spreadsheet_dashboard_favorite_filters_rel) | Owners of the saved dashboard filter |
| [`res_users_spreadsheet_dashboard_rel`](#res_users_spreadsheet_dashboard_rel) | Users who added the dashboard to their favorites |
| [`res_users_survey_survey_rel`](#res_users_survey_survey_rel) | Users who can manage the survey |
| [`res_users_web_tour_tour_rel`](#res_users_web_tour_tour_rel) | Users who completed the tour |
| [`sale_order_disabled_auto_rewards_rel`](#sale_order_disabled_auto_rewards_rel) | Automatic rewards removed manually from the order |
| [`sale_order_line_accrual_move_rel`](#sale_order_line_accrual_move_rel) | Accrual entries of the sales order line |
| [`sale_order_line_product_document_rel`](#sale_order_line_product_document_rel) | Product documents added to the quotation |
| [`sale_order_line_stock_route_rel`](#sale_order_line_stock_route_rel) | Stock routes of the sales order line |
| [`scheduled_message_attachment_rel`](#scheduled_message_attachment_rel) | Files of the scheduled message |
| [`slide_channel_prerequisite_slide_channel_rel`](#slide_channel_prerequisite_slide_channel_rel) | Courses recommended to be completed before the course |
| [`slide_channel_tag_rel`](#slide_channel_tag_rel) | Tags of courses |
| [`spreadsheet_dashboard_allowed_users_rel`](#spreadsheet_dashboard_allowed_users_rel) | Users who can see the dashboard |
| [`stock_location_stock_picking_type_rel`](#stock_location_stock_picking_type_rel) | Locations of the wave |
| [`stock_move_created_purchase_line_rel`](#stock_move_created_purchase_line_rel) | Purchase lines created for the stock need |
| [`stock_move_stock_scrap_reason_tag_rel`](#stock_move_stock_scrap_reason_tag_rel) | Reasons for the scrap move |
| [`stock_package_history_stock_picking_rel`](#stock_package_history_stock_picking_rel) | Transfers of the package history |
| [`stock_package_type_stock_putaway_rule_rel`](#stock_package_type_stock_putaway_rule_rel) | Package types of the putaway rule |
| [`stock_package_type_stock_route_rel`](#stock_package_type_stock_route_rel) | Stock routes of the package type |
| [`stock_reference_pos_order_rel`](#stock_reference_pos_order_rel) | POS orders of stock references |
| [`stock_reference_repair_rel`](#stock_reference_repair_rel) | Repair orders of stock references |
| [`stock_route_move`](#stock_route_move) | Routes given priority on the stock move |
| [`stock_route_shipping`](#stock_route_shipping) | Stock routes of the delivery method |
| [`survey_question_survey_question_answer_rel`](#survey_question_survey_question_answer_rel) | Answers that open the conditional question |
| [`survey_question_survey_user_input_rel`](#survey_question_survey_user_input_rel) | Questions asked to the participant |
| [`team_favorite_user_rel`](#team_favorite_user_rel) | Users who added the sales team to their favorites |
| [`template_attribute_value_mrp_production_rel`](#template_attribute_value_mrp_production_rel) | Attribute values on the manufacturing order that do not create a variant |
| [`template_attribute_value_stock_move_rel`](#template_attribute_value_stock_move_rel) | Attribute values on the stock move that do not create a variant |
| [`uom_uom_website_rel`](#uom_uom_website_rel) | Units of measure restricted on the website |
| [`utm_tag_rel`](#utm_tag_rel) | Tags of campaigns |
| [`website_extra_step_category_rel`](#website_extra_step_category_rel) | Shop categories that require the extra information step at checkout |
| [`website_lang_rel`](#website_lang_rel) | Languages of the website |
| [`wip_move_production_rel`](#wip_move_production_rel) | Manufacturing orders of the work in progress entry |

## sale_order_line_invoice_rel

Mapping of sales order lines to invoice lines

> Odoo fields: `sale_line_ids` on `account.move.line`, `invoice_lines` on `sale.order.line`. Added by the `sale` module. Has no system fields.

**Primary key:** `invoice_line_id, order_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `invoice_line_id` | integer |  | Number of the `account_move_line` record |
| `order_line_id` | integer |  | Number of the `sale_order_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `invoice_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |
| `order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |

## account_move_line_account_tax_rel

Taxes applied to invoice lines

> Odoo fields: `account_move_line_ids` on `account.tax`, `tax_ids` on `account.move.line`. Added by the `account` module. Has no system fields.

**Primary key:** `account_tax_id, account_move_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_tax_id` | integer |  | Number of the `account_tax` record |
| `account_move_line_id` | integer |  | Number of the `account_move_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |

## account_tax_sale_order_line_rel

Taxes on sales order lines

> Odoo field: `tax_ids` on `sale.order.line`. Added by the `sale` module. Has no system fields.

**Primary key:** `sale_order_line_id, account_tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_line_id` | integer |  | Number of the `sale_order_line` record |
| `account_tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## account_tax_purchase_order_line_rel

Taxes on purchase order lines

> Odoo fields: `purchase_order_line_ids` on `account.tax`, `tax_ids` on `purchase.order.line`. Added by the `purchase` module. Has no system fields.

**Primary key:** `account_tax_id, purchase_order_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_tax_id` | integer |  | Number of the `account_tax` record |
| `purchase_order_line_id` | integer |  | Number of the `purchase_order_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `purchase_order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |

## account_tax_pos_order_line_rel

Taxes on POS order lines

> Odoo fields: `pos_order_line_ids` on `account.tax`, `tax_ids` on `pos.order.line`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `account_tax_id, pos_order_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_tax_id` | integer |  | Number of the `account_tax` record |
| `pos_order_line_id` | integer |  | Number of the `pos_order_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | Equals pos_order_line.id |

## expense_tax

Taxes on expenses

> Odoo fields: `hr_expense_ids` on `account.tax`, `tax_ids` on `hr.expense`. Added by the `hr_expense` module. Has no system fields.

**Primary key:** `tax_id, expense_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tax_id` | integer |  | Number of the `account_tax` record |
| `expense_id` | integer |  | Number of the `hr_expense` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `expense_id` | [`hr_expense`](14-calisan.md#hr_expense) | Equals hr_expense.id |

## account_tax_filiation_rel

Group taxes and their child taxes

> Odoo field: `children_tax_ids` on `account.tax`. Added by the `account` module. Has no system fields.

**Primary key:** `parent_tax, child_tax`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `parent_tax` | integer |  | Number of the `account_tax` record |
| `child_tax` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_tax` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `child_tax` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## product_taxes_rel

Sales taxes of the product

> Odoo field: `taxes_id` on `product.template`. Added by the `account` module. Has no system fields.

**Primary key:** `prod_id, tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prod_id` | integer |  | Number of the `product_template` record |
| `tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `prod_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## product_supplier_taxes_rel

Purchase taxes of the product

> Odoo field: `supplier_taxes_id` on `product.template`. Added by the `account` module. Has no system fields.

**Primary key:** `prod_id, tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prod_id` | integer |  | Number of the `product_template` record |
| `tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `prod_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## account_account_tax_default_rel

Default taxes of the account

> Odoo field: `tax_ids` on `account.account`. Added by the `account` module. Has no system fields.

**Primary key:** `account_id, tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_id` | integer |  | Number of the `account_account` record |
| `tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## account_account_account_tag

Account tags

> Odoo field: `tag_ids` on `account.account`. Added by the `account` module. Has no system fields.

**Primary key:** `account_account_id, account_account_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_account_id` | integer |  | Number of the `account_account` record |
| `account_account_tag_id` | integer |  | Number of the `account_account_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | Equals account_account_tag.id |

## account_account_tag_account_move_line_rel

Tax report tags of journal items

> Odoo field: `tax_tag_ids` on `account.move.line`. Added by the `account` module. Has no system fields.

**Primary key:** `account_move_line_id, account_account_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_move_line_id` | integer |  | Number of the `account_move_line` record |
| `account_account_tag_id` | integer |  | Number of the `account_account_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | Equals account_account_tag.id |

## account_account_tag_account_tax_repartition_line_rel

Tags of tax distribution lines

> Odoo field: `tag_ids` on `account.tax.repartition.line`. Added by the `account` module. Has no system fields.

**Primary key:** `account_tax_repartition_line_id, account_account_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_tax_repartition_line_id` | integer |  | Number of the `account_tax_repartition_line` record |
| `account_account_tag_id` | integer |  | Number of the `account_account_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_tax_repartition_line_id` | [`account_tax_repartition_line`](02-muhasebe.md#account_tax_repartition_line) | Equals account_tax_repartition_line.id |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | Equals account_account_tag.id |

## account_account_res_company_rel

Companies where accounts are valid

> Odoo field: `company_ids` on `account.account`. Added by the `account` module. Has no system fields.

**Primary key:** `account_account_id, res_company_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_account_id` | integer |  | Number of the `account_account` record |
| `res_company_id` | integer |  | Number of the `res_company` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_fiscal_position_account_tax_rel

Taxes valid in fiscal positions

> Odoo fields: `tax_ids` on `account.fiscal.position`, `fiscal_position_ids` on `account.tax`. Added by the `account` module. Has no system fields.

**Primary key:** `account_fiscal_position_id, account_tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_fiscal_position_id` | integer |  | Number of the `account_fiscal_position` record |
| `account_tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## account_move__account_payment

Mapping of documents to payments; the reconciliation itself is in `account_partial_reconcile`

> Odoo fields: `matched_payment_ids` on `account.move`, `invoice_ids` on `account.payment`. Added by the `account` module. Has no system fields.

**Primary key:** `invoice_id, payment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `invoice_id` | integer |  | Number of the `account_move` record |
| `payment_id` | integer |  | Number of the `account_payment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `invoice_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | Equals account_payment.id |

## account_payment_account_bank_statement_line_rel

Mapping of bank transactions to payments

> Odoo field: `payment_ids` on `account.bank.statement.line`. Added by the `account` module. Has no system fields.

**Primary key:** `account_bank_statement_line_id, account_payment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_bank_statement_line_id` | integer |  | Number of the `account_bank_statement_line` record |
| `account_payment_id` | integer |  | Number of the `account_payment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_bank_statement_line_id` | [`account_bank_statement_line`](02-muhasebe.md#account_bank_statement_line) | Equals account_bank_statement_line.id |
| `account_payment_id` | [`account_payment`](02-muhasebe.md#account_payment) | Equals account_payment.id |

## account_invoice_transaction_rel

Invoices and online payment transactions

> Odoo fields: `invoice_ids` on `payment.transaction`, `transaction_ids` on `account.move`. Added by the `account_payment` module. Has no system fields.

**Primary key:** `transaction_id, invoice_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `transaction_id` | integer |  | Number of the `payment_transaction` record |
| `invoice_id` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | Equals payment_transaction.id |
| `invoice_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## sale_order_transaction_rel

Sales orders and online payment transactions

> Odoo fields: `sale_order_ids` on `payment.transaction`, `transaction_ids` on `sale.order`. Added by the `sale` module. Has no system fields.

**Primary key:** `transaction_id, sale_order_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `transaction_id` | integer |  | Number of the `payment_transaction` record |
| `sale_order_id` | integer |  | Number of the `sale_order` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transaction_id` | [`payment_transaction`](04-cevrimici-odeme.md#payment_transaction) | Equals payment_transaction.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |

## account_move_purchase_order_rel

Purchase orders and vendor bills

> Odoo field: `invoice_ids` on `purchase.order`. Added by the `purchase` module. Has no system fields.

**Primary key:** `purchase_order_id, account_move_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `purchase_order_id` | integer |  | Number of the `purchase_order` record |
| `account_move_id` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `purchase_order_id` | [`purchase_order`](07-satinalma.md#purchase_order) | Equals purchase_order.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## purchase_order_stock_picking_rel

Purchase orders and receipts

> Odoo field: `picking_ids` on `purchase.order`. Added by the `purchase_stock` module. Has no system fields.

**Primary key:** `purchase_order_id, stock_picking_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `purchase_order_id` | integer |  | Number of the `purchase_order` record |
| `stock_picking_id` | integer |  | Number of the `stock_picking` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `purchase_order_id` | [`purchase_order`](07-satinalma.md#purchase_order) | Equals purchase_order.id |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | Equals stock_picking.id |

## sale_order_tag_rel

Tags of sales orders

> Odoo field: `tag_ids` on `sale.order`. Added by the `sale` module. Has no system fields.

**Primary key:** `order_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_id` | integer |  | Number of the `sale_order` record |
| `tag_id` | integer |  | Number of the `crm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `tag_id` | [`crm_tag`](05-satis.md#crm_tag) | Equals crm_tag.id |

## crm_tag_rel

Tags of opportunities

> Odoo field: `tag_ids` on `crm.lead`. Added by the `crm` module. Has no system fields.

**Primary key:** `lead_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `lead_id` | integer |  | Number of the `crm_lead` record |
| `tag_id` | integer |  | Number of the `crm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `tag_id` | [`crm_tag`](05-satis.md#crm_tag) | Equals crm_tag.id |

## res_partner_res_partner_category_rel

Tags of contacts

> Odoo fields: `partner_ids` on `res.partner.category`, `category_id` on `res.partner`. Added by the `base` module. Has no system fields.

**Primary key:** `category_id, partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `category_id` | integer |  | Number of the `res_partner_category` record |
| `partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | Equals res_partner_category.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## res_groups_users_rel

Access groups of users

> Odoo fields: `user_ids` on `res.groups`, `group_ids` on `res.users`. Added by the `base` module. Has no system fields.

**Primary key:** `gid, uid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gid` | integer |  | Number of the `res_groups` record |
| `uid` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## res_groups_implied_rel

Other groups that a group implies automatically

> Odoo fields: `implied_ids` on `res.groups`, `implied_by_ids` on `res.groups`. Added by the `base` module. Has no system fields.

**Primary key:** `gid, hid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gid` | integer |  | Number of the `res_groups` record |
| `hid` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `hid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## res_company_users_rel

Companies the user can access

> Odoo fields: `user_ids` on `res.company`, `company_ids` on `res.users`. Added by the `base` module. Has no system fields.

**Primary key:** `cid, user_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cid` | integer |  | Number of the `res_company` record |
| `user_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cid` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## res_country_res_country_group_rel

Countries of country groups

> Odoo fields: `country_group_ids` on `res.country`, `country_ids` on `res.country.group`. Added by the `base` module. Has no system fields.

**Primary key:** `res_country_id, res_country_group_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_country_id` | integer |  | Number of the `res_country` record |
| `res_country_group_id` | integer |  | Number of the `res_country_group` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | Equals res_country_group.id |

## product_variant_combination

Attribute values that form the variant

> Odoo fields: `product_template_attribute_value_ids` on `product.product`, `product_template_variant_value_ids` on `product.product`, `ptav_product_variant_ids` on `product.template.attribute.value`. Added by the `product` module. Has no system fields.

**Primary key:** `product_product_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_product_id` | integer |  | Number of the `product_product` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_attribute_value_product_template_attribute_line_rel

Attribute values selected on the product

> Odoo fields: `pav_attribute_line_ids` on `product.attribute.value`, `value_ids` on `product.template.attribute.line`. Added by the `product` module. Has no system fields.

**Primary key:** `product_attribute_value_id, product_template_attribute_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_attribute_value_id` | integer |  | Number of the `product_attribute_value` record |
| `product_template_attribute_line_id` | integer |  | Number of the `product_template_attribute_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_attribute_value_id` | [`product_attribute_value`](08-urun.md#product_attribute_value) | Equals product_attribute_value.id |
| `product_template_attribute_line_id` | [`product_template_attribute_line`](08-urun.md#product_template_attribute_line) | Equals product_template_attribute_line.id |

## product_tag_product_template_rel

Tags of product templates

> Odoo fields: `product_tag_ids` on `product.template`, `product_template_ids` on `product.tag`. Added by the `product` module. Has no system fields.

**Primary key:** `product_template_id, product_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `product_tag_id` | integer |  | Number of the `product_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |

## product_tag_product_product_rel

Tags added to variants

> Odoo fields: `additional_product_tag_ids` on `product.product`, `product_product_ids` on `product.tag`. Added by the `product` module. Has no system fields.

**Primary key:** `product_product_id, product_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_product_id` | integer |  | Number of the `product_product` record |
| `product_tag_id` | integer |  | Number of the `product_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |

## product_optional_rel

Optional products suggested with the product

> Odoo field: `optional_product_ids` on `product.template`. Added by the `sale` module. Has no system fields.

**Primary key:** `src_id, dest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `src_id` | integer |  | Number of the `product_template` record |
| `dest_id` | integer |  | Number of the `product_template` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `dest_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |

## product_accessory_rel

Accessories suggested in the shop

> Odoo field: `accessory_product_ids` on `product.template`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `src_id, dest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `src_id` | integer |  | Number of the `product_template` record |
| `dest_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `dest_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## product_alternative_rel

Similar products suggested in the shop

> Odoo field: `alternative_product_ids` on `product.template`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `src_id, dest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `src_id` | integer |  | Number of the `product_template` record |
| `dest_id` | integer |  | Number of the `product_template` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `dest_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |

## product_public_category_product_template_rel

Shop categories of products

> Odoo fields: `public_categ_ids` on `product.template`, `product_tmpl_ids` on `product.public.category`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `product_template_id, product_public_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `product_public_category_id` | integer |  | Number of the `product_public_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | Equals product_public_category.id |

## pos_category_product_template_rel

POS categories of products

> Odoo field: `pos_categ_ids` on `product.template`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `product_template_id, pos_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `pos_category_id` | integer |  | Number of the `pos_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `pos_category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | Equals pos_category.id |

## stock_move_move_rel

Consecutive stock moves (chain)

> Odoo fields: `move_dest_ids` on `stock.move`, `move_orig_ids` on `stock.move`. Added by the `stock` module. Has no system fields.

**Primary key:** `move_orig_id, move_dest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_orig_id` | integer |  | Number of the `stock_move` record |
| `move_dest_id` | integer |  | Number of the `stock_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_orig_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `move_dest_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |

## stock_move_line_consume_rel

Link between the consumed lot and the produced lot (traceability)

> Odoo fields: `consume_line_ids` on `stock.move.line`, `produce_line_ids` on `stock.move.line`. Added by the `stock` module. Has no system fields.

**Primary key:** `consume_line_id, produce_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `consume_line_id` | integer |  | Number of the `stock_move_line` record |
| `produce_line_id` | integer |  | Number of the `stock_move_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `consume_line_id` | [`stock_move_line`](09-stok.md#stock_move_line) | Equals stock_move_line.id |
| `produce_line_id` | [`stock_move_line`](09-stok.md#stock_move_line) | Equals stock_move_line.id |

## stock_reference_move_rel

Moves of stock references

> Odoo fields: `reference_ids` on `stock.move`, `move_ids` on `stock.reference`. Added by the `stock` module. Has no system fields.

**Primary key:** `move_id, reference_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `stock_move` record |
| `reference_id` | integer |  | Number of the `stock_reference` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |

## stock_reference_sale_rel

Sales orders of stock references

> Odoo fields: `sale_ids` on `stock.reference`, `stock_reference_ids` on `sale.order`. Added by the `sale_stock` module. Has no system fields.

**Primary key:** `reference_id, sale_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference_id` | integer |  | Number of the `stock_reference` record |
| `sale_id` | integer |  | Number of the `sale_order` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |
| `sale_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |

## stock_reference_purchase_rel

Purchase orders of stock references

> Odoo fields: `purchase_ids` on `stock.reference`, `reference_ids` on `purchase.order`. Added by the `purchase_stock` module. Has no system fields.

**Primary key:** `reference_id, purchase_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference_id` | integer |  | Number of the `stock_reference` record |
| `purchase_id` | integer |  | Number of the `purchase_order` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |
| `purchase_id` | [`purchase_order`](07-satinalma.md#purchase_order) | Equals purchase_order.id |

## stock_reference_production_rel

Manufacturing orders of stock references

> Odoo fields: `production_ids` on `stock.reference`, `reference_ids` on `mrp.production`. Added by the `mrp` module. Has no system fields.

**Primary key:** `reference_id, production_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference_id` | integer |  | Number of the `stock_reference` record |
| `production_id` | integer |  | Number of the `mrp_production` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |

## stock_route_product

Stock routes of products

> Odoo fields: `route_ids` on `product.template`, `product_ids` on `stock.route`. Added by the `stock` module. Has no system fields.

**Primary key:** `product_id, route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Number of the `product_template` record |
| `route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## stock_route_categ

Stock routes of product categories

> Odoo fields: `route_ids` on `product.category`, `categ_ids` on `stock.route`. Added by the `stock` module. Has no system fields.

**Primary key:** `categ_id, route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `categ_id` | integer |  | Number of the `product_category` record |
| `route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `categ_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## stock_route_warehouse

Stock routes of warehouses

> Odoo fields: `warehouse_ids` on `stock.route`, `route_ids` on `stock.warehouse`. Added by the `stock` module. Has no system fields.

**Primary key:** `route_id, warehouse_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `route_id` | integer |  | Number of the `stock_route` record |
| `warehouse_id` | integer |  | Number of the `stock_warehouse` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |

## stock_wh_resupply_table

Warehouses that resupply each other

> Odoo field: `resupply_wh_ids` on `stock.warehouse`. Added by the `stock` module. Has no system fields.

**Primary key:** `supplied_wh_id, supplier_wh_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `supplied_wh_id` | integer |  | Number of the `stock_warehouse` record |
| `supplier_wh_id` | integer |  | Number of the `stock_warehouse` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplied_wh_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `supplier_wh_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |

## stock_landed_cost_stock_picking_rel

Transfers the landed cost was applied to

> Odoo field: `picking_ids` on `stock.landed.cost`. Added by the `stock_landed_costs` module. Has no system fields.

**Primary key:** `stock_landed_cost_id, stock_picking_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_landed_cost_id` | integer |  | Number of the `stock_landed_cost` record |
| `stock_picking_id` | integer |  | Number of the `stock_picking` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_landed_cost_id` | [`stock_landed_cost`](09-stok.md#stock_landed_cost) | Equals stock_landed_cost.id |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | Equals stock_picking.id |

## mrp_production_stock_lot_rel

Lot and serial numbers produced by the manufacturing order

> Odoo field: `lot_producing_ids` on `mrp.production`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_production_id, stock_lot_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_production_id` | integer |  | Number of the `mrp_production` record |
| `stock_lot_id` | integer |  | Number of the `stock_lot` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | Equals stock_lot.id |

## mrp_production_group_rel

Manufacturing order groups that trigger each other

> Odoo fields: `child_ids` on `mrp.production.group`, `parent_ids` on `mrp.production.group`. Added by the `mrp` module. Has no system fields.

**Primary key:** `parent_group_id, child_group_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `parent_group_id` | integer |  | Number of the `mrp_production_group` record |
| `child_group_id` | integer |  | Number of the `mrp_production_group` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | Equals mrp_production_group.id |
| `child_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | Equals mrp_production_group.id |

## mrp_workorder_dependencies_rel

Work orders waiting for each other

> Odoo fields: `blocked_by_workorder_ids` on `mrp.workorder`, `needed_by_workorder_ids` on `mrp.workorder`. Added by the `mrp` module. Has no system fields.

**Primary key:** `workorder_id, blocked_by_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `workorder_id` | integer |  | Number of the `mrp_workorder` record |
| `blocked_by_id` | integer |  | Number of the `mrp_workorder` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |
| `blocked_by_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |

## mrp_bom_line_product_template_attribute_value_rel

Variant values the bill of materials line applies to

> Odoo field: `bom_product_template_attribute_value_ids` on `mrp.bom.line`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_bom_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_bom_line_id` | integer |  | Number of the `mrp_bom_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_bom_line_id` | [`mrp_bom_line`](10-uretim.md#mrp_bom_line) | Equals mrp_bom_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## maintenance_request_res_users_rel

Technicians assigned to the maintenance request

> Odoo field: `user_ids` on `maintenance.request`. Added by the `maintenance` module. Has no system fields.

**Primary key:** `maintenance_request_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `maintenance_request_id` | integer |  | Number of the `maintenance_request` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `maintenance_request_id` | [`maintenance_request`](11-onarim-bakim.md#maintenance_request) | Equals maintenance_request.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## project_task_type_rel

Task stages used in projects

> Odoo fields: `type_ids` on `project.project`, `project_ids` on `project.task.type`. Added by the `project` module. Has no system fields.

**Primary key:** `project_id, type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `project_id` | integer |  | Number of the `project_project` record |
| `type_id` | integer |  | Number of the `project_task_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `type_id` | [`project_task_type`](13-proje.md#project_task_type) | Equals project_task_type.id |

## project_tags_project_task_rel

Tags of tasks

> Odoo fields: `tag_ids` on `project.task`, `task_ids` on `project.tags`. Added by the `project` module. Has no system fields.

**Primary key:** `project_task_id, project_tags_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `project_task_id` | integer |  | Number of the `project_task` record |
| `project_tags_id` | integer |  | Number of the `project_tags` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `project_tags_id` | [`project_tags`](13-proje.md#project_tags) | Equals project_tags.id |

## task_dependencies_rel

Other tasks the task is waiting for

> Odoo fields: `depend_on_ids` on `project.task`, `dependent_ids` on `project.task`. Added by the `project` module. Has no system fields.

**Primary key:** `task_id, depends_on_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `task_id` | integer |  | Number of the `project_task` record |
| `depends_on_id` | integer |  | Number of the `project_task` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `depends_on_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |

## employee_category_rel

Tags of employees

> Odoo fields: `category_ids` on `hr.employee`, `employee_ids` on `hr.employee.category`. Added by the `hr` module. Has no system fields.

**Primary key:** `employee_id, category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Number of the `hr_employee` record |
| `category_id` | integer |  | Number of the `hr_employee_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `category_id` | [`hr_employee_category`](14-calisan.md#hr_employee_category) | Equals hr_employee_category.id |

## employee_bank_account_rel

Bank accounts of employees

> Odoo field: `bank_account_ids` on `hr.employee`. Added by the `hr` module. Has no system fields.

**Primary key:** `employee_id, bank_account_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Number of the `hr_employee` record |
| `bank_account_id` | integer |  | Number of the `res_partner_bank` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `bank_account_id` | [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank) | Equals res_partner_bank.id |

## hr_applicant_hr_applicant_category_rel

Tags of applications

> Odoo field: `categ_ids` on `hr.applicant`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_applicant_id, hr_applicant_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_applicant_id` | integer |  | Number of the `hr_applicant` record |
| `hr_applicant_category_id` | integer |  | Number of the `hr_applicant_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |
| `hr_applicant_category_id` | [`hr_applicant_category`](16-ise-alim-yetkinlik.md#hr_applicant_category) | Equals hr_applicant_category.id |

## calendar_event_res_partner_rel

People invited to the meeting

> Odoo fields: `meeting_ids` on `res.partner`, `partner_ids` on `calendar.event`. Added by the `calendar` module. Has no system fields.

**Primary key:** `res_partner_id, calendar_event_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_partner_id` | integer |  | Number of the `res_partner` record |
| `calendar_event_id` | integer |  | Number of the `calendar_event` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | Equals calendar_event.id |

## message_attachment_rel

Files attached to messages

> Odoo field: `attachment_ids` on `mail.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `message_id, attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `message_id` | integer |  | Number of the `mail_message` record |
| `attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | Equals mail_message.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## mail_message_res_partner_rel

Recipients of the message

> Odoo field: `partner_ids` on `mail.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_message_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_message_id` | integer |  | Number of the `mail_message` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | Equals mail_message.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_mail_res_partner_rel

Recipients of the outgoing email

> Odoo field: `recipient_ids` on `mail.mail`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_mail_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_mail_id` | integer |  | Number of the `mail_mail` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_mail_id` | [`mail_mail`](21-mesajlasma.md#mail_mail) | Equals mail_mail.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## pos_config_pos_payment_method_rel

Payment methods used at the register

> Odoo fields: `payment_method_ids` on `pos.config`, `config_ids` on `pos.payment.method`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, pos_payment_method_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `pos_payment_method_id` | integer |  | Number of the `pos_payment_method` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | Equals pos_payment_method.id |

## loyalty_rule_product_product_rel

Products the point rule applies to

> Odoo field: `product_ids` on `loyalty.rule`. Added by the `loyalty` module. Has no system fields.

**Primary key:** `loyalty_rule_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loyalty_rule_id` | integer |  | Number of the `loyalty_rule` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_rule_id` | [`loyalty_rule`](19-sadakat.md#loyalty_rule) | Equals loyalty_rule.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## event_event_event_tag_rel

Tags of events

> Odoo field: `tag_ids` on `event.event`. Added by the `event` module. Has no system fields.

**Primary key:** `event_event_id, event_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_event_id` | integer |  | Number of the `event_event` record |
| `event_tag_id` | integer |  | Number of the `event_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `event_tag_id` | [`event_tag`](22-etkinlik.md#event_tag) | Equals event_tag.id |

## ir_act_server_group_rel

Groups allowed to use the server action

> Odoo field: `group_ids` on `ir.actions.server`. Added by the `base` module. Has no system fields.

**Primary key:** `act_id, gid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `act_id` | integer |  | Number of the `ir_act_server` record |
| `gid` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `act_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | Equals ir_act_server.id |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## ir_ui_menu_group_rel

Groups that can see the menu

> Odoo fields: `group_ids` on `ir.ui.menu`, `menu_access` on `res.groups`. Added by the `base` module. Has no system fields.

**Primary key:** `menu_id, gid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `menu_id` | integer |  | Number of the `ir_ui_menu` record |
| `gid` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `menu_id` | [`ir_ui_menu`](24-sistem.md#ir_ui_menu) | Equals ir_ui_menu.id |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## account_account_tag_product_template_rel

Account tags of products

> Odoo field: `account_tag_ids` on `product.template`. Added by the `account` module. Has no system fields.

**Primary key:** `product_template_id, account_account_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `account_account_tag_id` | integer |  | Number of the `account_account_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `account_account_tag_id` | [`account_account_tag`](02-muhasebe.md#account_account_tag) | Equals account_account_tag.id |

## account_analytic_account_mrp_bom_rel

Bills of materials linked to the analytic account

> Odoo field: `bom_ids` on `account.analytic.account`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `account_analytic_account_id, mrp_bom_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | Number of the `account_analytic_account` record |
| `mrp_bom_id` | integer |  | Number of the `mrp_bom` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | Equals account_analytic_account.id |
| `mrp_bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | Equals mrp_bom.id |

## account_analytic_account_mrp_production_rel

Manufacturing orders linked to the analytic account

> Odoo field: `production_ids` on `account.analytic.account`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `account_analytic_account_id, mrp_production_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | Number of the `account_analytic_account` record |
| `mrp_production_id` | integer |  | Number of the `mrp_production` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | Equals account_analytic_account.id |
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |

## account_analytic_account_mrp_workcenter_rel

Analytic accounts where the work center cost is recorded

> Odoo fields: `workcenter_ids` on `account.analytic.account`, `costs_hour_account_ids` on `mrp.workcenter`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `account_analytic_account_id, mrp_workcenter_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_analytic_account_id` | integer |  | Number of the `account_analytic_account` record |
| `mrp_workcenter_id` | integer |  | Number of the `mrp_workcenter` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_analytic_account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | Equals account_analytic_account.id |
| `mrp_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | Equals mrp_workcenter.id |

## account_analytic_line_stock_move_rel

Analytic items created from stock moves

> Odoo field: `analytic_account_line_ids` on `stock.move`. Added by the `stock_account` module. Has no system fields.

**Primary key:** `stock_move_id, account_analytic_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_move_id` | integer |  | Number of the `stock_move` record |
| `account_analytic_line_id` | integer |  | Number of the `account_analytic_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | Equals account_analytic_line.id |

## account_bank_statement_ir_attachment_rel

Files attached to bank statements

> Odoo field: `attachment_ids` on `account.bank.statement`. Added by the `account` module. Has no system fields.

**Primary key:** `account_bank_statement_id, ir_attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_bank_statement_id` | integer |  | Number of the `account_bank_statement` record |
| `ir_attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_bank_statement_id` | [`account_bank_statement`](02-muhasebe.md#account_bank_statement) | Equals account_bank_statement.id |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## account_cash_rounding_account_payment_method_line_rel

Payment methods the cash rounding applies to

> Odoo field: `payment_method_line_ids` on `account.cash.rounding`. Added by the `account` module. Has no system fields.

**Primary key:** `account_cash_rounding_id, account_payment_method_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | Number of the `account_cash_rounding` record |
| `account_payment_method_line_id` | integer |  | Number of the `account_payment_method_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | Equals account_cash_rounding.id |
| `account_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Equals account_payment_method_line.id |

## account_cash_rounding_res_currency_rel

Currencies the cash rounding applies to

> Odoo field: `currency_ids` on `account.cash.rounding`. Added by the `account` module. Has no system fields.

**Primary key:** `account_cash_rounding_id, res_currency_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | Number of the `account_cash_rounding` record |
| `res_currency_id` | integer |  | Number of the `res_currency` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | Equals account_cash_rounding.id |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |

## account_cash_rounding_res_partner_category_rel

Contact tags the cash rounding applies to

> Odoo field: `partner_category_ids` on `account.cash.rounding`. Added by the `account` module. Has no system fields.

**Primary key:** `account_cash_rounding_id, res_partner_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_cash_rounding_id` | integer |  | Number of the `account_cash_rounding` record |
| `res_partner_category_id` | integer |  | Number of the `res_partner_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_cash_rounding_id` | [`account_cash_rounding`](02-muhasebe.md#account_cash_rounding) | Equals account_cash_rounding.id |
| `res_partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | Equals res_partner_category.id |

## account_edi_format_account_journal_rel

Electronic document formats used on journals

> Odoo field: `edi_format_ids` on `account.journal`. Added by the `account_edi` module. Has no system fields.

**Primary key:** `account_journal_id, account_edi_format_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_journal_id` | integer |  | Number of the `account_journal` record |
| `account_edi_format_id` | integer |  | Number of the `account_edi_format` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `account_edi_format_id` | [`account_edi_format`](02-muhasebe.md#account_edi_format) | Equals account_edi_format.id |

## account_fiscal_position_pos_config_rel

Fiscal positions that can be selected at the register

> Odoo field: `fiscal_position_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, account_fiscal_position_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `account_fiscal_position_id` | integer |  | Number of the `account_fiscal_position` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |

## account_fiscal_position_res_country_state_rel

States the fiscal position applies to

> Odoo field: `state_ids` on `account.fiscal.position`. Added by the `account` module. Has no system fields.

**Primary key:** `account_fiscal_position_id, res_country_state_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_fiscal_position_id` | integer |  | Number of the `account_fiscal_position` record |
| `res_country_state_id` | integer |  | Number of the `res_country_state` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_fiscal_position_id` | [`account_fiscal_position`](02-muhasebe.md#account_fiscal_position) | Equals account_fiscal_position.id |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |

## account_journal_account_reconcile_model_rel

Journals the reconciliation rule applies to

> Odoo field: `match_journal_ids` on `account.reconcile.model`. Added by the `account` module. Has no system fields.

**Primary key:** `account_reconcile_model_id, account_journal_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_reconcile_model_id` | integer |  | Number of the `account_reconcile_model` record |
| `account_journal_id` | integer |  | Number of the `account_journal` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_reconcile_model_id` | [`account_reconcile_model`](02-muhasebe.md#account_reconcile_model) | Equals account_reconcile_model.id |
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |

## account_payment_method_line_res_company_rel

Payment methods available for company expenses

> Odoo field: `company_expense_allowed_payment_method_line_ids` on `res.company`. Added by the `hr_expense` module. Has no system fields.

**Primary key:** `res_company_id, account_payment_method_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_company_id` | integer |  | Number of the `res_company` record |
| `account_payment_method_line_id` | integer |  | Number of the `account_payment_method_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `account_payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Equals account_payment_method_line.id |

## account_reconcile_model_line_account_tax_rel

Taxes on the reconciliation counterpart line

> Odoo fields: `account_reconcile_model_line_ids` on `account.tax`, `tax_ids` on `account.reconcile.model.line`. Added by the `account` module. Has no system fields.

**Primary key:** `account_tax_id, account_reconcile_model_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_tax_id` | integer |  | Number of the `account_tax` record |
| `account_reconcile_model_line_id` | integer |  | Number of the `account_reconcile_model_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `account_reconcile_model_line_id` | [`account_reconcile_model_line`](02-muhasebe.md#account_reconcile_model_line) | Equals account_reconcile_model_line.id |

## account_reconcile_model_res_partner_rel

Contacts the reconciliation rule applies to

> Odoo field: `match_partner_ids` on `account.reconcile.model`. Added by the `account` module. Has no system fields.

**Primary key:** `account_reconcile_model_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `account_reconcile_model_id` | integer |  | Number of the `account_reconcile_model` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_reconcile_model_id` | [`account_reconcile_model`](02-muhasebe.md#account_reconcile_model) | Equals account_reconcile_model.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## account_report_section_rel

Sub-reports of the composite financial report

> Odoo fields: `section_report_ids` on `account.report`, `section_main_report_ids` on `account.report`. Added by the `account` module. Has no system fields.

**Primary key:** `main_report_id, sub_report_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `main_report_id` | integer |  | Number of the `account_report` record |
| `sub_report_id` | integer |  | Number of the `account_report` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `main_report_id` | [`account_report`](02-muhasebe.md#account_report) | Equals account_report.id |
| `sub_report_id` | [`account_report`](02-muhasebe.md#account_report) | Equals account_report.id |

## account_tax_alternatives

Taxes that replace each other in a fiscal position

> Odoo fields: `original_tax_ids` on `account.tax`, `replacing_tax_ids` on `account.tax`. Added by the `account` module. Has no system fields.

**Primary key:** `dest_tax_id, src_tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dest_tax_id` | integer |  | Number of the `account_tax` record |
| `src_tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dest_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |
| `src_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## account_tax_sale_order_template_line_rel

Taxes on quotation template lines

> Odoo field: `tax_ids` on `sale.order.template.line`. Added by the `sale_management` module. Has no system fields.

**Primary key:** `sale_order_template_line_id, account_tax_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_template_line_id` | integer |  | Number of the `sale_order_template_line` record |
| `account_tax_id` | integer |  | Number of the `account_tax` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | Equals sale_order_template_line.id |
| `account_tax_id` | [`account_tax`](02-muhasebe.md#account_tax) | Equals account_tax.id |

## activity_attachment_rel

Files attached to activities

> Odoo field: `attachment_ids` on `mail.activity`. Added by the `mail` module. Has no system fields.

**Primary key:** `activity_id, attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `activity_id` | integer |  | Number of the `mail_activity` record |
| `attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `activity_id` | [`mail_activity`](21-mesajlasma.md#mail_activity) | Equals mail_activity.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## adjusting_entries__account_move

Adjusting (cut-off) entries and their original documents

> Odoo fields: `adjusting_entry_origin_move_ids` on `account.move`, `adjusting_entries_move_ids` on `account.move`. Added by the `account` module. Has no system fields.

**Primary key:** `move_id, adjusting_entry_move_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `account_move` record |
| `adjusting_entry_move_id` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `adjusting_entry_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## badge_unlocked_definition_rel

Goal definitions of the badge

> Odoo field: `goal_definition_ids` on `gamification.badge`. Added by the `gamification` module. Has no system fields.

**Primary key:** `gamification_badge_id, gamification_goal_definition_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gamification_badge_id` | integer |  | Number of the `gamification_badge` record |
| `gamification_goal_definition_id` | integer |  | Number of the `gamification_goal_definition` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gamification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | Equals gamification_badge.id |
| `gamification_goal_definition_id` | [`gamification_goal_definition`](30-oyunlastirma.md#gamification_goal_definition) | Equals gamification_goal_definition.id |

## base_automation_ir_model_fields_rel

Fields that trigger the automation

> Odoo field: `trigger_field_ids` on `base.automation`. Added by the `base_automation` module. Has no system fields.

**Primary key:** `base_automation_id, ir_model_fields_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `base_automation_id` | integer |  | Number of the `base_automation` record |
| `ir_model_fields_id` | integer |  | Number of the `ir_model_fields` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `base_automation_id` | [`base_automation`](24-sistem.md#base_automation) | Equals base_automation.id |
| `ir_model_fields_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |

## base_automation_onchange_fields_rel

Fields that run the automation when changed on screen

> Odoo field: `on_change_field_ids` on `base.automation`. Added by the `base_automation` module. Has no system fields.

**Primary key:** `base_automation_id, ir_model_fields_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `base_automation_id` | integer |  | Number of the `base_automation` record |
| `ir_model_fields_id` | integer |  | Number of the `ir_model_fields` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `base_automation_id` | [`base_automation`](24-sistem.md#base_automation) | Equals base_automation.id |
| `ir_model_fields_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |

## blog_post_blog_tag_rel

Tags of blog posts

> Odoo fields: `post_ids` on `blog.tag`, `tag_ids` on `blog.post`. Added by the `website_blog` module. Has no system fields.

**Primary key:** `blog_tag_id, blog_post_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `blog_tag_id` | integer |  | Number of the `blog_tag` record |
| `blog_post_id` | integer |  | Number of the `blog_post` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `blog_tag_id` | [`blog_tag`](27-blog-forum.md#blog_tag) | Equals blog_tag.id |
| `blog_post_id` | [`blog_post`](27-blog-forum.md#blog_post) | Equals blog_post.id |

## calendar_alarm_calendar_event_rel

Reminders of meetings

> Odoo field: `alarm_ids` on `calendar.event`. Added by the `calendar` module. Has no system fields.

**Primary key:** `calendar_event_id, calendar_alarm_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `calendar_event_id` | integer |  | Number of the `calendar_event` record |
| `calendar_alarm_id` | integer |  | Number of the `calendar_alarm` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | Equals calendar_event.id |
| `calendar_alarm_id` | [`calendar_alarm`](20-takvim.md#calendar_alarm) | Equals calendar_alarm.id |

## card_campaign_card_campaign_tag_rel

Tags of card campaigns

> Odoo field: `tag_ids` on `card.campaign`. Added by the `marketing_card` module. Has no system fields.

**Primary key:** `card_campaign_id, card_campaign_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `card_campaign_id` | integer |  | Number of the `card_campaign` record |
| `card_campaign_tag_id` | integer |  | Number of the `card_campaign_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `card_campaign_id` | [`card_campaign`](23-anket-bulten.md#card_campaign) | Equals card_campaign.id |
| `card_campaign_tag_id` | [`card_campaign_tag`](23-anket-bulten.md#card_campaign_tag) | Equals card_campaign_tag.id |

## chatbot_script_answer_chatbot_script_step_rel

Answers that open the chatbot step

> Odoo field: `triggering_answer_ids` on `chatbot.script.step`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `chatbot_script_step_id, chatbot_script_answer_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chatbot_script_step_id` | integer |  | Number of the `chatbot_script_step` record |
| `chatbot_script_answer_id` | integer |  | Number of the `chatbot_script_answer` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chatbot_script_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | Equals chatbot_script_step.id |
| `chatbot_script_answer_id` | [`chatbot_script_answer`](29-canli-destek.md#chatbot_script_answer) | Equals chatbot_script_answer.id |

## chatbot_script_step_im_livechat_expertise_rel

Expertise required in the forwarding step

> Odoo field: `operator_expertise_ids` on `chatbot.script.step`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `chatbot_script_step_id, im_livechat_expertise_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chatbot_script_step_id` | integer |  | Number of the `chatbot_script_step` record |
| `im_livechat_expertise_id` | integer |  | Number of the `im_livechat_expertise` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chatbot_script_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | Equals chatbot_script_step.id |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | Equals im_livechat_expertise.id |

## crm_iap_lead_industry_crm_iap_lead_mining_request_rel

Industries selected in the lead search

> Odoo field: `industry_ids` on `crm.iap.lead.mining.request`. Added by the `crm_iap_mine` module. Has no system fields.

**Primary key:** `crm_iap_lead_mining_request_id, crm_iap_lead_industry_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | Number of the `crm_iap_lead_mining_request` record |
| `crm_iap_lead_industry_id` | integer |  | Number of the `crm_iap_lead_industry` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | Equals crm_iap_lead_mining_request.id |
| `crm_iap_lead_industry_id` | [`crm_iap_lead_industry`](06-crm.md#crm_iap_lead_industry) | Equals crm_iap_lead_industry.id |

## crm_iap_lead_industry_crm_reveal_rule_rel

Industries selected in the visitor rule

> Odoo field: `industry_tag_ids` on `crm.reveal.rule`. Added by the `website_crm_iap_reveal` module. Has no system fields.

**Primary key:** `crm_reveal_rule_id, crm_iap_lead_industry_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | Number of the `crm_reveal_rule` record |
| `crm_iap_lead_industry_id` | integer |  | Number of the `crm_iap_lead_industry` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `crm_iap_lead_industry_id` | [`crm_iap_lead_industry`](06-crm.md#crm_iap_lead_industry) | Equals crm_iap_lead_industry.id |

## crm_iap_lead_mining_request_crm_tag_rel

Tags given to leads coming from the search

> Odoo field: `tag_ids` on `crm.iap.lead.mining.request`. Added by the `crm_iap_mine` module. Has no system fields.

**Primary key:** `crm_iap_lead_mining_request_id, crm_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | Number of the `crm_iap_lead_mining_request` record |
| `crm_tag_id` | integer |  | Number of the `crm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | Equals crm_iap_lead_mining_request.id |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | Equals crm_tag.id |

## crm_iap_lead_mining_request_res_country_rel

Countries selected in the lead search

> Odoo field: `country_ids` on `crm.iap.lead.mining.request`. Added by the `crm_iap_mine` module. Has no system fields.

**Primary key:** `crm_iap_lead_mining_request_id, res_country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | Number of the `crm_iap_lead_mining_request` record |
| `res_country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | Equals crm_iap_lead_mining_request.id |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## crm_iap_lead_mining_request_res_country_state_rel

States selected in the lead search

> Odoo field: `state_ids` on `crm.iap.lead.mining.request`. Added by the `crm_iap_mine` module. Has no system fields.

**Primary key:** `crm_iap_lead_mining_request_id, res_country_state_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_iap_lead_mining_request_id` | integer |  | Number of the `crm_iap_lead_mining_request` record |
| `res_country_state_id` | integer |  | Number of the `res_country_state` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_iap_lead_mining_request_id` | [`crm_iap_lead_mining_request`](06-crm.md#crm_iap_lead_mining_request) | Equals crm_iap_lead_mining_request.id |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |

## crm_iap_lead_role_crm_reveal_rule_rel

Other roles selected in the visitor rule

> Odoo field: `other_role_ids` on `crm.reveal.rule`. Added by the `website_crm_iap_reveal` module. Has no system fields.

**Primary key:** `crm_reveal_rule_id, crm_iap_lead_role_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | Number of the `crm_reveal_rule` record |
| `crm_iap_lead_role_id` | integer |  | Number of the `crm_iap_lead_role` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `crm_iap_lead_role_id` | [`crm_iap_lead_role`](06-crm.md#crm_iap_lead_role) | Equals crm_iap_lead_role.id |

## crm_lead_declined_partner

Partners that declined the opportunity

> Odoo field: `partner_declined_ids` on `crm.lead`. Added by the `website_crm_partner_assign` module. Has no system fields.

**Primary key:** `lead_id, partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `lead_id` | integer |  | Number of the `crm_lead` record |
| `partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## crm_lead_event_registration_rel

Leads created from event registrations

> Odoo fields: `registration_ids` on `crm.lead`, `lead_ids` on `event.registration`. Added by the `event_crm` module. Has no system fields.

**Primary key:** `crm_lead_id, event_registration_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_lead_id` | integer |  | Number of the `crm_lead` record |
| `event_registration_id` | integer |  | Number of the `event_registration` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `event_registration_id` | [`event_registration`](22-etkinlik.md#event_registration) | Equals event_registration.id |

## crm_lead_website_visitor_rel

Leads created from website visitors

> Odoo fields: `visitor_ids` on `crm.lead`, `lead_ids` on `website.visitor`. Added by the `website_crm` module. Has no system fields.

**Primary key:** `crm_lead_id, website_visitor_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_lead_id` | integer |  | Number of the `crm_lead` record |
| `website_visitor_id` | integer |  | Number of the `website_visitor` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `website_visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | Equals website_visitor.id |

## crm_reveal_rule_crm_tag_rel

Tags the visitor rule gives to leads

> Odoo field: `tag_ids` on `crm.reveal.rule`. Added by the `website_crm_iap_reveal` module. Has no system fields.

**Primary key:** `crm_reveal_rule_id, crm_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | Number of the `crm_reveal_rule` record |
| `crm_tag_id` | integer |  | Number of the `crm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | Equals crm_tag.id |

## crm_reveal_rule_res_country_rel

Countries the visitor rule applies to

> Odoo field: `country_ids` on `crm.reveal.rule`. Added by the `website_crm_iap_reveal` module. Has no system fields.

**Primary key:** `crm_reveal_rule_id, res_country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | Number of the `crm_reveal_rule` record |
| `res_country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## crm_reveal_rule_res_country_state_rel

States the visitor rule applies to

> Odoo field: `state_ids` on `crm.reveal.rule`. Added by the `website_crm_iap_reveal` module. Has no system fields.

**Primary key:** `crm_reveal_rule_id, res_country_state_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_reveal_rule_id` | integer |  | Number of the `crm_reveal_rule` record |
| `res_country_state_id` | integer |  | Number of the `res_country_state` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_reveal_rule_id` | [`crm_reveal_rule`](06-crm.md#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |

## crm_stage_crm_team_rel

Sales teams that use the opportunity stage

> Odoo field: `team_ids` on `crm.stage`. Added by the `crm` module. Has no system fields.

**Primary key:** `crm_stage_id, crm_team_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crm_stage_id` | integer |  | Number of the `crm_stage` record |
| `crm_team_id` | integer |  | Number of the `crm_team` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `crm_stage_id` | [`crm_stage`](06-crm.md#crm_stage) | Equals crm_stage.id |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## crm_tag_event_lead_rule_rel

Tags the event rule gives to leads

> Odoo field: `lead_tag_ids` on `event.lead.rule`. Added by the `event_crm` module. Has no system fields.

**Primary key:** `event_lead_rule_id, crm_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_lead_rule_id` | integer |  | Number of the `event_lead_rule` record |
| `crm_tag_id` | integer |  | Number of the `crm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | Equals event_lead_rule.id |
| `crm_tag_id` | [`crm_tag`](05-satis.md#crm_tag) | Equals crm_tag.id |

## crm_team_sale_order_template_rel

Sales teams that use the quotation template

> Odoo field: `team_ids` on `sale.order.template`. Added by the `sale_management` module. Has no system fields.

**Primary key:** `sale_order_template_id, crm_team_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_template_id` | integer |  | Number of the `sale_order_template` record |
| `crm_team_id` | integer |  | Number of the `crm_team` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_template_id` | [`sale_order_template`](05-satis.md#sale_order_template) | Equals sale_order_template.id |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## data_recycle_model_res_users_rel

Users notified by the cleanup rule

> Odoo field: `notify_user_ids` on `data_recycle.model`. Added by the `data_recycle` module. Has no system fields.

**Primary key:** `data_recycle_model_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `data_recycle_model_id` | integer |  | Number of the `data_recycle_model` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `data_recycle_model_id` | [`data_recycle_model`](24-sistem.md#data_recycle_model) | Equals data_recycle_model.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## delivery_carrier_country_rel

Countries the delivery method applies to

> Odoo field: `country_ids` on `delivery.carrier`. Added by the `delivery` module. Has no system fields.

**Primary key:** `carrier_id, country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## delivery_carrier_state_rel

States the delivery method applies to

> Odoo field: `state_ids` on `delivery.carrier`. Added by the `delivery` module. Has no system fields.

**Primary key:** `carrier_id, state_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `state_id` | integer |  | Number of the `res_country_state` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |

## delivery_carrier_stock_warehouse_rel

Warehouses offering in-store pickup

> Odoo field: `warehouse_ids` on `delivery.carrier`. Added by the `website_sale_collect` module. Has no system fields.

**Primary key:** `delivery_carrier_id, stock_warehouse_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `stock_warehouse_id` | integer |  | Number of the `stock_warehouse` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `stock_warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |

## delivery_zip_prefix_rel

ZIP code prefixes the delivery method applies to

> Odoo field: `zip_prefix_ids` on `delivery.carrier`. Added by the `delivery` module. Has no system fields.

**Primary key:** `carrier_id, zip_prefix_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `zip_prefix_id` | integer |  | Number of the `delivery_zip_prefix` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `zip_prefix_id` | [`delivery_zip_prefix`](09-stok.md#delivery_zip_prefix) | Equals delivery_zip_prefix.id |

## digest_digest_res_users_rel

Users who receive the digest email

> Odoo fields: `digest_ids` on `res.users`, `user_ids` on `digest.digest`. Added by the `digest` module. Has no system fields.

**Primary key:** `res_users_id, digest_digest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_users_id` | integer |  | Number of the `res_users` record |
| `digest_digest_id` | integer |  | Number of the `digest_digest` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `digest_digest_id` | [`digest_digest`](21-mesajlasma.md#digest_digest) | Equals digest_digest.id |

## digest_tip_res_users_rel

Users who have seen the tip

> Odoo field: `user_ids` on `digest.tip`. Added by the `digest` module. Has no system fields.

**Primary key:** `digest_tip_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `digest_tip_id` | integer |  | Number of the `digest_tip` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `digest_tip_id` | [`digest_tip`](21-mesajlasma.md#digest_tip) | Equals digest_tip.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## discuss_call_history_im_livechat_channel_member_history_rel

Participants of live chat voice calls

> Odoo fields: `livechat_participant_history_ids` on `discuss.call.history`, `call_history_ids` on `im_livechat.channel.member.history`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `discuss_call_history_id, im_livechat_channel_member_history_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_call_history_id` | integer |  | Number of the `discuss_call_history` record |
| `im_livechat_channel_member_history_id` | integer |  | Number of the `im_livechat_channel_member_history` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_call_history_id` | [`discuss_call_history`](21-mesajlasma.md#discuss_call_history) | Equals discuss_call_history.id |
| `im_livechat_channel_member_history_id` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | Equals im_livechat_channel_member_history.id |

## discuss_channel_hr_department_rel

Departments whose members join the channel automatically

> Odoo field: `subscription_department_ids` on `discuss.channel`. Added by the `hr` module. Has no system fields.

**Primary key:** `discuss_channel_id, hr_department_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `hr_department_id` | integer |  | Number of the `hr_department` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `hr_department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |

## discuss_channel_im_livechat_expertise_rel

Expertise requested in the live chat session

> Odoo field: `livechat_expertise_ids` on `discuss.channel`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `discuss_channel_id, im_livechat_expertise_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `im_livechat_expertise_id` | integer |  | Number of the `im_livechat_expertise` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | Equals im_livechat_expertise.id |

## discuss_channel_res_groups_rel

Access groups whose members join the channel automatically

> Odoo field: `group_ids` on `discuss.channel`. Added by the `mail` module. Has no system fields.

**Primary key:** `discuss_channel_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## dock_location_stock_picking_type_rel

Loading docks of the operation type

> Odoo field: `dock_ids` on `stock.picking.type`. Added by the `stock_fleet` module. Has no system fields.

**Primary key:** `stock_picking_type_id, stock_location_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | Number of the `stock_picking_type` record |
| `stock_location_id` | integer |  | Number of the `stock_location` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `stock_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |

## email_template_attachment_rel

Files attached to email templates

> Odoo field: `attachment_ids` on `mail.template`. Added by the `mail` module. Has no system fields.

**Primary key:** `email_template_id, attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `email_template_id` | integer |  | Number of the `mail_template` record |
| `attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## event_allowed_track_tags_rel

Tags that can be selected when proposing a talk at the event

> Odoo field: `allowed_track_tag_ids` on `event.event`. Added by the `website_event_track` module. Has no system fields.

**Primary key:** `event_event_id, event_track_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_event_id` | integer |  | Number of the `event_event` record |
| `event_track_tag_id` | integer |  | Number of the `event_track_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | Equals event_track_tag.id |

## event_event_event_question_rel

Registration questions of events

> Odoo fields: `question_ids` on `event.event`, `general_question_ids` on `event.event`, `specific_question_ids` on `event.event`, `event_ids` on `event.question`. Added by the `event` module. Has no system fields.

**Primary key:** `event_event_id, event_question_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_event_id` | integer |  | Number of the `event_event` record |
| `event_question_id` | integer |  | Number of the `event_question` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `event_question_id` | [`event_question`](22-etkinlik.md#event_question) | Equals event_question.id |

## event_event_ticket_product_product_rel

Products given with the event ticket

> Odoo field: `additional_product_ids` on `event.event.ticket`. Added by the `event_product` module. Has no system fields.

**Primary key:** `event_event_ticket_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_event_ticket_id` | integer |  | Number of the `event_event_ticket` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_event_ticket_id` | [`event_event_ticket`](22-etkinlik.md#event_event_ticket) | Equals event_event_ticket.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## event_lead_request_event_lead_rule_rel

Rules run in the batch lead request

> Odoo field: `event_lead_rule_ids` on `event.lead.request`. Added by the `event_crm` module. Has no system fields.

**Primary key:** `event_lead_request_id, event_lead_rule_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_lead_request_id` | integer |  | Number of the `event_lead_request` record |
| `event_lead_rule_id` | integer |  | Number of the `event_lead_rule` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_lead_request_id` | [`event_lead_request`](22-etkinlik.md#event_lead_request) | Equals event_lead_request.id |
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | Equals event_lead_rule.id |

## event_lead_rule_event_type_rel

Event templates the lead rule applies to

> Odoo field: `event_type_ids` on `event.lead.rule`. Added by the `event_crm` module. Has no system fields.

**Primary key:** `event_lead_rule_id, event_type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_lead_rule_id` | integer |  | Number of the `event_lead_rule` record |
| `event_type_id` | integer |  | Number of the `event_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | Equals event_lead_rule.id |
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | Equals event_type.id |

## event_question_event_type_rel

Registration questions of the event template

> Odoo fields: `question_ids` on `event.type`, `event_type_ids` on `event.question`. Added by the `event` module. Has no system fields.

**Primary key:** `event_type_id, event_question_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_type_id` | integer |  | Number of the `event_type` record |
| `event_question_id` | integer |  | Number of the `event_question` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | Equals event_type.id |
| `event_question_id` | [`event_question`](22-etkinlik.md#event_question) | Equals event_question.id |

## event_tag_event_type_rel

Tags of the event template

> Odoo field: `tag_ids` on `event.type`. Added by the `event` module. Has no system fields.

**Primary key:** `event_type_id, event_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_type_id` | integer |  | Number of the `event_type` record |
| `event_tag_id` | integer |  | Number of the `event_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_type_id` | [`event_type`](22-etkinlik.md#event_type) | Equals event_type.id |
| `event_tag_id` | [`event_tag`](22-etkinlik.md#event_tag) | Equals event_tag.id |

## event_track_event_track_tag_rel

Tags of talks

> Odoo fields: `tag_ids` on `event.track`, `track_ids` on `event.track.tag`. Added by the `website_event_track` module. Has no system fields.

**Primary key:** `event_track_id, event_track_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_track_id` | integer |  | Number of the `event_track` record |
| `event_track_tag_id` | integer |  | Number of the `event_track_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_track_id` | [`event_track`](22-etkinlik.md#event_track) | Equals event_track.id |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | Equals event_track_tag.id |

## event_track_tags_rel

Tags used in the talks of the event

> Odoo field: `tracks_tag_ids` on `event.event`. Added by the `website_event_track` module. Has no system fields.

**Primary key:** `event_event_id, event_track_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_event_id` | integer |  | Number of the `event_event` record |
| `event_track_tag_id` | integer |  | Number of the `event_track_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `event_track_tag_id` | [`event_track_tag`](22-etkinlik.md#event_track_tag) | Equals event_track_tag.id |

## event_type_ticket_product_product_rel

Products given with the template ticket

> Odoo field: `additional_product_ids` on `event.type.ticket`. Added by the `event_product` module. Has no system fields.

**Primary key:** `event_type_ticket_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_type_ticket_id` | integer |  | Number of the `event_type_ticket` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_type_ticket_id` | [`event_type_ticket`](22-etkinlik.md#event_type_ticket) | Equals event_type_ticket.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## fleet_service_type_fleet_vehicle_log_contract_rel

Services included in the vehicle contract

> Odoo field: `service_ids` on `fleet.vehicle.log.contract`. Added by the `fleet` module. Has no system fields.

**Primary key:** `fleet_vehicle_log_contract_id, fleet_service_type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fleet_vehicle_log_contract_id` | integer |  | Number of the `fleet_vehicle_log_contract` record |
| `fleet_service_type_id` | integer |  | Number of the `fleet_service_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fleet_vehicle_log_contract_id` | [`fleet_vehicle_log_contract`](12-filo.md#fleet_vehicle_log_contract) | Equals fleet_vehicle_log_contract.id |
| `fleet_service_type_id` | [`fleet_service_type`](12-filo.md#fleet_service_type) | Equals fleet_service_type.id |

## fleet_vehicle_model_vendors

Vendors that sell the vehicle model

> Odoo field: `vendors` on `fleet.vehicle.model`. Added by the `fleet` module. Has no system fields.

**Primary key:** `model_id, partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `model_id` | integer |  | Number of the `fleet_vehicle_model` record |
| `partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`fleet_vehicle_model`](12-filo.md#fleet_vehicle_model) | Equals fleet_vehicle_model.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## fleet_vehicle_vehicle_tag_rel

Tags of vehicles

> Odoo field: `tag_ids` on `fleet.vehicle`. Added by the `fleet` module. Has no system fields.

**Primary key:** `vehicle_tag_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vehicle_tag_id` | integer |  | Number of the `fleet_vehicle` record |
| `tag_id` | integer |  | Number of the `fleet_vehicle_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vehicle_tag_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | Equals fleet_vehicle.id |
| `tag_id` | [`fleet_vehicle_tag`](12-filo.md#fleet_vehicle_tag) | Equals fleet_vehicle_tag.id |

## forum_post_follower_rel

Followers of the forum post

> Odoo field: `follower_ids` on `forum.post`. Added by the `website_forum` module. Has no system fields.

**Primary key:** `forum_post_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `forum_post_id` | integer |  | Number of the `forum_post` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | Equals forum_post.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## forum_post_res_users_rel

Users who added the forum post to their favorites

> Odoo field: `favourite_ids` on `forum.post`. Added by the `website_forum` module. Has no system fields.

**Primary key:** `forum_post_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `forum_post_id` | integer |  | Number of the `forum_post` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | Equals forum_post.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## forum_tag_follower_rel

Followers of the forum tag

> Odoo field: `follower_ids` on `forum.tag`. Added by the `website_forum` module. Has no system fields.

**Primary key:** `forum_tag_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `forum_tag_id` | integer |  | Number of the `forum_tag` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_tag_id` | [`forum_tag`](27-blog-forum.md#forum_tag) | Equals forum_tag.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## forum_tag_rel

Tags of forum posts

> Odoo fields: `tag_ids` on `forum.post`, `post_ids` on `forum.tag`. Added by the `website_forum` module. Has no system fields.

**Primary key:** `forum_post_id, forum_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `forum_post_id` | integer |  | Number of the `forum_post` record |
| `forum_tag_id` | integer |  | Number of the `forum_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_post_id` | [`forum_post`](27-blog-forum.md#forum_post) | Equals forum_post.id |
| `forum_tag_id` | [`forum_tag`](27-blog-forum.md#forum_tag) | Equals forum_tag.id |

## gamification_badge_rule_badge_rel

Badges required to be able to grant the badge

> Odoo field: `rule_auth_badge_ids` on `gamification.badge`. Added by the `gamification` module. Has no system fields.

**Primary key:** `badge1_id, badge2_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `badge1_id` | integer |  | Number of the `gamification_badge` record |
| `badge2_id` | integer |  | Number of the `gamification_badge` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `badge1_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | Equals gamification_badge.id |
| `badge2_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | Equals gamification_badge.id |

## gamification_challenge_users_rel

Participants of the challenge

> Odoo field: `user_ids` on `gamification.challenge`. Added by the `gamification` module. Has no system fields.

**Primary key:** `gamification_challenge_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gamification_challenge_id` | integer |  | Number of the `gamification_challenge` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gamification_challenge_id` | [`gamification_challenge`](30-oyunlastirma.md#gamification_challenge) | Equals gamification_challenge.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## gamification_invited_user_ids_rel

Users suggested for the challenge

> Odoo field: `invited_user_ids` on `gamification.challenge`. Added by the `gamification` module. Has no system fields.

**Primary key:** `gamification_challenge_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gamification_challenge_id` | integer |  | Number of the `gamification_challenge` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gamification_challenge_id` | [`gamification_challenge`](30-oyunlastirma.md#gamification_challenge) | Equals gamification_challenge.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## header_footer_quotation_template_rel

Header and footer pages of the quotation template

> Odoo fields: `quotation_document_ids` on `sale.order.template`, `quotation_template_ids` on `quotation.document`. Added by the `sale_pdf_quote_builder` module. Has no system fields.

**Primary key:** `sale_order_template_id, quotation_document_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_template_id` | integer |  | Number of the `sale_order_template` record |
| `quotation_document_id` | integer |  | Number of the `quotation_document` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_template_id` | [`sale_order_template`](05-satis.md#sale_order_template) | Equals sale_order_template.id |
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | Equals quotation_document.id |

## hr_applicant_category_hr_talent_pool_rel

Tags of talent pools

> Odoo field: `categ_ids` on `hr.talent.pool`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_talent_pool_id, hr_applicant_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_talent_pool_id` | integer |  | Number of the `hr_talent_pool` record |
| `hr_applicant_category_id` | integer |  | Number of the `hr_applicant_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_talent_pool_id` | [`hr_talent_pool`](16-ise-alim-yetkinlik.md#hr_talent_pool) | Equals hr_talent_pool.id |
| `hr_applicant_category_id` | [`hr_applicant_category`](16-ise-alim-yetkinlik.md#hr_applicant_category) | Equals hr_applicant_category.id |

## hr_applicant_hr_skill_rel

Skills of applicants (summary)

> Odoo field: `skill_ids` on `hr.applicant`. Added by the `hr_recruitment_skills` module. Has no system fields.

**Primary key:** `hr_applicant_id, hr_skill_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_applicant_id` | integer |  | Number of the `hr_applicant` record |
| `hr_skill_id` | integer |  | Number of the `hr_skill` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | Equals hr_skill.id |

## hr_applicant_hr_talent_pool_rel

Applicants in talent pools

> Odoo fields: `talent_pool_ids` on `hr.applicant`, `talent_ids` on `hr.talent.pool`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_applicant_id, hr_talent_pool_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_applicant_id` | integer |  | Number of the `hr_applicant` record |
| `hr_talent_pool_id` | integer |  | Number of the `hr_talent_pool` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |
| `hr_talent_pool_id` | [`hr_talent_pool`](16-ise-alim-yetkinlik.md#hr_talent_pool) | Equals hr_talent_pool.id |

## hr_applicant_res_users_interviewers_rel

Interviewers of the application

> Odoo field: `interviewer_ids` on `hr.applicant`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_applicant_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_applicant_id` | integer |  | Number of the `hr_applicant` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## hr_department_hr_leave_mandatory_day_rel

Departments the mandatory day applies to

> Odoo field: `department_ids` on `hr.leave.mandatory.day`. Added by the `hr_holidays` module. Has no system fields.

**Primary key:** `hr_leave_mandatory_day_id, hr_department_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_leave_mandatory_day_id` | integer |  | Number of the `hr_leave_mandatory_day` record |
| `hr_department_id` | integer |  | Number of the `hr_department` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_leave_mandatory_day_id` | [`hr_leave_mandatory_day`](15-izin-yoklama.md#hr_leave_mandatory_day) | Equals hr_leave_mandatory_day.id |
| `hr_department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |

## hr_employee_hr_skill_rel

Skills of employees (summary)

> Odoo field: `skill_ids` on `hr.employee`. Added by the `hr_skills` module. Has no system fields.

**Primary key:** `hr_employee_id, hr_skill_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |
| `hr_skill_id` | integer |  | Number of the `hr_skill` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | Equals hr_skill.id |

## hr_employee_pos_session_rel

Employees who logged in to the POS session

> Odoo field: `logged_employee_ids` on `pos.session`. Added by the `pos_hr` module. Has no system fields.

**Primary key:** `pos_session_id, hr_employee_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_session_id` | integer |  | Number of the `pos_session` record |
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## hr_expense_product_job_position_limit_hr_job_rel

Job positions the expense limit applies to

> Odoo field: `job_ids` on `hr.expense.product.job.position.limit`. Added by the `hr_expense` module. Has no system fields.

**Primary key:** `hr_expense_product_job_position_limit_id, hr_job_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_expense_product_job_position_limit_id` | integer |  | Number of the `hr_expense_product_job_position_limit` record |
| `hr_job_id` | integer |  | Number of the `hr_job` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_expense_product_job_position_limit_id` | [`hr_expense_product_job_position_limit`](14-calisan.md#hr_expense_product_job_position_limit) | Equals hr_expense_product_job_position_limit.id |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |

## hr_job_extended_interviewer_res_users

All interviewers who took part in the applications for the position

> Odoo field: `extended_interviewer_ids` on `hr.job`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_job_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_job_id` | integer |  | Number of the `hr_job` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## hr_job_hr_job_tag_rel

Tags of job positions

> Odoo field: `tag_ids` on `hr.job`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_job_id, hr_job_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_job_id` | integer |  | Number of the `hr_job` record |
| `hr_job_tag_id` | integer |  | Number of the `hr_job_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `hr_job_tag_id` | [`hr_job_tag`](14-calisan.md#hr_job_tag) | Equals hr_job_tag.id |

## hr_job_hr_leave_mandatory_day_rel

Job positions the mandatory day applies to

> Odoo field: `job_ids` on `hr.leave.mandatory.day`. Added by the `hr_holidays` module. Has no system fields.

**Primary key:** `hr_leave_mandatory_day_id, hr_job_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_leave_mandatory_day_id` | integer |  | Number of the `hr_leave_mandatory_day` record |
| `hr_job_id` | integer |  | Number of the `hr_job` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_leave_mandatory_day_id` | [`hr_leave_mandatory_day`](15-izin-yoklama.md#hr_leave_mandatory_day) | Equals hr_leave_mandatory_day.id |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |

## hr_job_hr_recruitment_stage_rel

Positions the recruitment stage applies to

> Odoo field: `job_ids` on `hr.recruitment.stage`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_recruitment_stage_id, hr_job_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_recruitment_stage_id` | integer |  | Number of the `hr_recruitment_stage` record |
| `hr_job_id` | integer |  | Number of the `hr_job` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_recruitment_stage_id` | [`hr_recruitment_stage`](16-ise-alim-yetkinlik.md#hr_recruitment_stage) | Equals hr_recruitment_stage.id |
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |

## hr_job_hr_skill_rel

Skills required for the position (summary)

> Odoo field: `skill_ids` on `hr.job`. Added by the `hr_skills` module. Has no system fields.

**Primary key:** `hr_job_id, hr_skill_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_job_id` | integer |  | Number of the `hr_job` record |
| `hr_skill_id` | integer |  | Number of the `hr_skill` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `hr_skill_id` | [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill) | Equals hr_skill.id |

## hr_job_res_users_rel

Interviewers of the position

> Odoo field: `interviewer_ids` on `hr.job`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `hr_job_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_job_id` | integer |  | Number of the `hr_job` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## hr_time_rule_condition_work_entry_type_rel

Work entry types the time rule looks at

> Odoo field: `condition_work_entry_type_ids` on `hr.time.rule`. Added by the `hr_work_entry` module. Has no system fields.

**Primary key:** `hr_time_rule_id, hr_work_entry_type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hr_time_rule_id` | integer |  | Number of the `hr_time_rule` record |
| `hr_work_entry_type_id` | integer |  | Number of the `hr_work_entry_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hr_time_rule_id` | [`hr_time_rule`](15-izin-yoklama.md#hr_time_rule) | Equals hr_time_rule.id |
| `hr_work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | Equals hr_work_entry_type.id |

## iap_account_res_company_rel

Companies that use the paid service account

> Odoo field: `company_ids` on `iap.account`. Added by the `iap` module. Has no system fields.

**Primary key:** `iap_account_id, res_company_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `iap_account_id` | integer |  | Number of the `iap_account` record |
| `res_company_id` | integer |  | Number of the `res_company` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `iap_account_id` | [`iap_account`](24-sistem.md#iap_account) | Equals iap_account.id |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## iap_account_res_users_rel

Users warned when credits run low

> Odoo field: `warning_user_ids` on `iap.account`. Added by the `iap` module. Has no system fields.

**Primary key:** `iap_account_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `iap_account_id` | integer |  | Number of the `iap_account` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `iap_account_id` | [`iap_account`](24-sistem.md#iap_account) | Equals iap_account.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## im_livechat_channel_country_rel

Countries the live chat rule applies to

> Odoo field: `country_ids` on `im_livechat.channel.rule`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `channel_id, country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Number of the `im_livechat_channel_rule` record |
| `country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`im_livechat_channel_rule`](29-canli-destek.md#im_livechat_channel_rule) | Equals im_livechat_channel_rule.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## im_livechat_channel_im_user

Agents of the live chat channel

> Odoo fields: `livechat_channel_ids` on `res.users`, `user_ids` on `im_livechat.channel`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `user_id, channel_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Number of the `res_users` record |
| `channel_id` | integer |  | Number of the `im_livechat_channel` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | Equals im_livechat_channel.id |

## im_livechat_channel_member_history_discuss_channel_agent_rel

Agents in the session

> Odoo field: `livechat_agent_partner_ids` on `discuss.channel`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `discuss_channel_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## im_livechat_channel_member_history_discuss_channel_bot_rel

Chatbots in the session

> Odoo field: `livechat_bot_partner_ids` on `discuss.channel`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `discuss_channel_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## im_livechat_channel_member_history_discuss_channel_customer_rel

Visitors in the session

> Odoo field: `livechat_customer_partner_ids` on `discuss.channel`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `discuss_channel_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Number of the `discuss_channel` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## im_livechat_channel_member_history_im_livechat_expertise_rel

Agent's expertise at the time of the session

> Odoo field: `agent_expertise_ids` on `im_livechat.channel.member.history`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `im_livechat_channel_member_history_id, im_livechat_expertise_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `im_livechat_channel_member_history_id` | integer |  | Number of the `im_livechat_channel_member_history` record |
| `im_livechat_expertise_id` | integer |  | Number of the `im_livechat_expertise` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `im_livechat_channel_member_history_id` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | Equals im_livechat_channel_member_history.id |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | Equals im_livechat_expertise.id |

## im_livechat_expertise_res_users_settings_rel

Expertise of agents

> Odoo field: `livechat_expertise_ids` on `res.users.settings`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `res_users_settings_id, im_livechat_expertise_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_users_settings_id` | integer |  | Number of the `res_users_settings` record |
| `im_livechat_expertise_id` | integer |  | Number of the `im_livechat_expertise` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_users_settings_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | Equals res_users_settings.id |
| `im_livechat_expertise_id` | [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise) | Equals im_livechat_expertise.id |

## ir_act_report_xml_printer_printer_rel

Printers the report is sent to

> Odoo fields: `printer_ids` on `ir.actions.report`, `report_ids` on `printer.printer`. Added by the `printer` module. Has no system fields.

**Primary key:** `ir_act_report_xml_id, printer_printer_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_act_report_xml_id` | integer |  | Number of the `ir_act_report_xml` record |
| `printer_printer_id` | integer |  | Number of the `printer_printer` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_act_report_xml_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `printer_printer_id` | [`printer_printer`](24-sistem.md#printer_printer) | Equals printer_printer.id |

## ir_act_server_mail_message_subtype_rel

Message subtypes selected when adding followers

> Odoo field: `subtype_ids` on `ir.actions.server`. Added by the `mail` module. Has no system fields.

**Primary key:** `ir_act_server_id, mail_message_subtype_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_act_server_id` | integer |  | Number of the `ir_act_server` record |
| `mail_message_subtype_id` | integer |  | Number of the `mail_message_subtype` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_act_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | Equals ir_act_server.id |
| `mail_message_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | Equals mail_message_subtype.id |

## ir_act_server_res_partner_rel

People added as followers by the server action

> Odoo field: `partner_ids` on `ir.actions.server`. Added by the `mail` module. Has no system fields.

**Primary key:** `ir_act_server_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_act_server_id` | integer |  | Number of the `ir_act_server` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_act_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | Equals ir_act_server.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## ir_act_server_webhook_field_rel

Fields sent with the webhook

> Odoo field: `webhook_field_ids` on `ir.actions.server`. Added by the `base` module. Has no system fields.

**Primary key:** `server_id, field_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `server_id` | integer |  | Number of the `ir_act_server` record |
| `field_id` | integer |  | Number of the `ir_model_fields` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | Equals ir_act_server.id |
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |

## ir_act_window_group_rel

Groups allowed to use the window action

> Odoo field: `group_ids` on `ir.actions.act_window`. Added by the `base` module. Has no system fields.

**Primary key:** `act_id, gid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `act_id` | integer |  | Number of the `ir_act_window` record |
| `gid` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `act_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | Equals ir_act_window.id |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## ir_attachment_pos_config_rel

Kiosk splash images

> Odoo field: `self_ordering_image_home_ids` on `pos.config`. Added by the `pos_self_order` module. Has no system fields.

**Primary key:** `pos_config_id, ir_attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `ir_attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## ir_embedded_actions_res_groups_rel

Groups that can see the embedded action

> Odoo field: `groups_ids` on `ir.embedded.actions`. Added by the `base` module. Has no system fields.

**Primary key:** `ir_embedded_actions_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_embedded_actions_id` | integer |  | Number of the `ir_embedded_actions` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_embedded_actions_id` | [`ir_embedded_actions`](24-sistem.md#ir_embedded_actions) | Equals ir_embedded_actions.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## ir_exports_res_lang_rel

Languages of the export list

> Odoo field: `export_language_ids` on `ir.exports`. Added by the `base` module. Has no system fields.

**Primary key:** `ir_exports_id, res_lang_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_exports_id` | integer |  | Number of the `ir_exports` record |
| `res_lang_id` | integer |  | Number of the `res_lang` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_exports_id` | [`ir_exports`](24-sistem.md#ir_exports) | Equals ir_exports.id |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |

## ir_filters_res_users_rel

Users the saved search is shared with

> Odoo field: `user_ids` on `ir.filters`. Added by the `base` module. Has no system fields.

**Primary key:** `ir_filters_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ir_filters_id` | integer |  | Number of the `ir_filters` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ir_filters_id` | [`ir_filters`](24-sistem.md#ir_filters) | Equals ir_filters.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## ir_model_fields_group_rel

Groups that can see the field

> Odoo field: `groups` on `ir.model.fields`. Added by the `base` module. Has no system fields.

**Primary key:** `field_id, group_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `field_id` | integer |  | Number of the `ir_model_fields` record |
| `group_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## ir_model_spreadsheet_dashboard_rel

Models the dashboard takes its data from

> Odoo field: `main_data_model_ids` on `spreadsheet.dashboard`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_id, ir_model_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | Number of the `spreadsheet_dashboard` record |
| `ir_model_id` | integer |  | Number of the `ir_model` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
| `ir_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |

## ir_ui_view_group_rel

Groups that can use the view

> Odoo fields: `group_ids` on `ir.ui.view`, `view_access` on `res.groups`. Added by the `base` module. Has no system fields.

**Primary key:** `view_id, group_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `view_id` | integer |  | Number of the `ir_ui_view` record |
| `group_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## job_favorite_recruiter_rel

Recruiters who added the position to their favorites

> Odoo field: `favorite_recruiter_ids` on `hr.job`. Added by the `hr_recruitment` module. Has no system fields.

**Primary key:** `job_id, recruiter_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `job_id` | integer |  | Number of the `hr_job` record |
| `recruiter_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `recruiter_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## loyalty_card_sale_order_rel

Coupons applied to the order

> Odoo field: `applied_coupon_ids` on `sale.order`. Added by the `sale_loyalty` module. Has no system fields.

**Primary key:** `sale_order_id, loyalty_card_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_id` | integer |  | Number of the `sale_order` record |
| `loyalty_card_id` | integer |  | Number of the `loyalty_card` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `loyalty_card_id` | [`loyalty_card`](19-sadakat.md#loyalty_card) | Equals loyalty_card.id |

## loyalty_program_pos_config_rel

Points of sale where the program is valid

> Odoo field: `pos_config_ids` on `loyalty.program`. Added by the `pos_loyalty` module. Has no system fields.

**Primary key:** `loyalty_program_id, pos_config_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loyalty_program_id` | integer |  | Number of the `loyalty_program` record |
| `pos_config_id` | integer |  | Number of the `pos_config` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | Equals loyalty_program.id |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |

## loyalty_program_product_pricelist_rel

Pricelists the program is valid for

> Odoo field: `pricelist_ids` on `loyalty.program`. Added by the `loyalty` module. Has no system fields.

**Primary key:** `loyalty_program_id, product_pricelist_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loyalty_program_id` | integer |  | Number of the `loyalty_program` record |
| `product_pricelist_id` | integer |  | Number of the `product_pricelist` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | Equals loyalty_program.id |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |

## loyalty_program_res_partner_rel

Contacts the program is valid for

> Odoo field: `partner_ids` on `loyalty.program`. Added by the `loyalty` module. Has no system fields.

**Primary key:** `loyalty_program_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loyalty_program_id` | integer |  | Number of the `loyalty_program` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_program_id` | [`loyalty_program`](19-sadakat.md#loyalty_program) | Equals loyalty_program.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## loyalty_reward_product_product_rel

Products the discount applies to

> Odoo field: `discount_product_ids` on `loyalty.reward`. Added by the `loyalty` module. Has no system fields.

**Primary key:** `loyalty_reward_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loyalty_reward_id` | integer |  | Number of the `loyalty_reward` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loyalty_reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | Equals loyalty_reward.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## loyalty_rule_sale_order_rel

Rules unlocked on the order with a code

> Odoo field: `code_enabled_rule_ids` on `sale.order`. Added by the `sale_loyalty` module. Has no system fields.

**Primary key:** `sale_order_id, loyalty_rule_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_id` | integer |  | Number of the `sale_order` record |
| `loyalty_rule_id` | integer |  | Number of the `loyalty_rule` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `loyalty_rule_id` | [`loyalty_rule`](19-sadakat.md#loyalty_rule) | Equals loyalty_rule.id |

## lunch_alert_lunch_location_rel

Locations where the lunch alert is shown

> Odoo field: `location_ids` on `lunch.alert`. Added by the `lunch` module. Has no system fields.

**Primary key:** `lunch_alert_id, lunch_location_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `lunch_alert_id` | integer |  | Number of the `lunch_alert` record |
| `lunch_location_id` | integer |  | Number of the `lunch_location` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lunch_alert_id` | [`lunch_alert`](31-yemek.md#lunch_alert) | Equals lunch_alert.id |
| `lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | Equals lunch_location.id |

## lunch_location_lunch_supplier_rel

Locations served by the lunch vendor

> Odoo field: `available_location_ids` on `lunch.supplier`. Added by the `lunch` module. Has no system fields.

**Primary key:** `lunch_supplier_id, lunch_location_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `lunch_supplier_id` | integer |  | Number of the `lunch_supplier` record |
| `lunch_location_id` | integer |  | Number of the `lunch_location` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lunch_supplier_id` | [`lunch_supplier`](31-yemek.md#lunch_supplier) | Equals lunch_supplier.id |
| `lunch_location_id` | [`lunch_location`](31-yemek.md#lunch_location) | Equals lunch_location.id |

## lunch_order_topping

Extras on the lunch order

> Odoo fields: `topping_ids_1` on `lunch.order`, `topping_ids_2` on `lunch.order`, `topping_ids_3` on `lunch.order`. Added by the `lunch` module. Has no system fields.

**Primary key:** `order_id, topping_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_id` | integer |  | Number of the `lunch_order` record |
| `topping_id` | integer |  | Number of the `lunch_topping` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`lunch_order`](31-yemek.md#lunch_order) | Equals lunch_order.id |
| `topping_id` | [`lunch_topping`](31-yemek.md#lunch_topping) | Equals lunch_topping.id |

## lunch_product_favorite_user_rel

Users' favorite dishes

> Odoo fields: `favorite_lunch_product_ids` on `res.users`, `favorite_user_ids` on `lunch.product`. Added by the `lunch` module. Has no system fields.

**Primary key:** `user_id, product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Number of the `res_users` record |
| `product_id` | integer |  | Number of the `lunch_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `product_id` | [`lunch_product`](31-yemek.md#lunch_product) | Equals lunch_product.id |

## mail_activity_rel

Activity types suggested after an activity

> Odoo field: `previous_type_ids` on `mail.activity.type`. Added by the `mail` module. Has no system fields.

**Primary key:** `recommended_id, activity_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `recommended_id` | integer |  | Number of the `mail_activity_type` record |
| `activity_id` | integer |  | Number of the `mail_activity_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `recommended_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | Equals mail_activity_type.id |
| `activity_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | Equals mail_activity_type.id |

## mail_activity_type_mail_template_rel

Email templates used in the activity type

> Odoo field: `mail_template_ids` on `mail.activity.type`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_activity_type_id, mail_template_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_activity_type_id` | integer |  | Number of the `mail_activity_type` record |
| `mail_template_id` | integer |  | Number of the `mail_template` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | Equals mail_activity_type.id |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |

## mail_canned_response_res_groups_rel

Groups that can use the canned response

> Odoo field: `group_ids` on `mail.canned.response`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_canned_response_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_canned_response_id` | integer |  | Number of the `mail_canned_response` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_canned_response_id` | [`mail_canned_response`](21-mesajlasma.md#mail_canned_response) | Equals mail_canned_response.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## mail_followers_mail_message_subtype_rel

Subtypes the follower is notified about

> Odoo field: `subtype_ids` on `mail.followers`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_followers_id, mail_message_subtype_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_followers_id` | integer |  | Number of the `mail_followers` record |
| `mail_message_subtype_id` | integer |  | Number of the `mail_message_subtype` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_followers_id` | [`mail_followers`](21-mesajlasma.md#mail_followers) | Equals mail_followers.id |
| `mail_message_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | Equals mail_message_subtype.id |

## mail_group_moderator_rel

Moderators of the mail group

> Odoo field: `moderator_ids` on `mail.group`. Added by the `mail_group` module. Has no system fields.

**Primary key:** `mail_group_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_group_id` | integer |  | Number of the `mail_group` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_group_id` | [`mail_group`](21-mesajlasma.md#mail_group) | Equals mail_group.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## mail_mail_res_partner_cc_rel

CC recipients of the outgoing email

> Odoo field: `recipient_cc_ids` on `mail.mail`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_mail_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_mail_id` | integer |  | Number of the `mail_mail` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_mail_id` | [`mail_mail`](21-mesajlasma.md#mail_mail) | Equals mail_mail.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_mass_mailing_filter_rel

Recipient filters selected in the mass mailing

> Odoo field: `mailing_filter_ids` on `mailing.mailing`. Added by the `mass_mailing` module. Has no system fields.

**Primary key:** `mailing_mailing_id, mailing_filter_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mailing_mailing_id` | integer |  | Number of the `mailing_mailing` record |
| `mailing_filter_id` | integer |  | Number of the `mailing_filter` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mailing_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `mailing_filter_id` | [`mailing_filter`](23-anket-bulten.md#mailing_filter) | Equals mailing_filter.id |

## mail_mass_mailing_list_rel

Newsletter lists of the mass mailing

> Odoo fields: `mailing_ids` on `mailing.list`, `contact_list_ids` on `mailing.mailing`. Added by the `mass_mailing` module. Has no system fields.

**Primary key:** `mailing_list_id, mailing_mailing_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mailing_list_id` | integer |  | Number of the `mailing_list` record |
| `mailing_mailing_id` | integer |  | Number of the `mailing_mailing` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mailing_list_id` | [`mailing_list`](23-anket-bulten.md#mailing_list) | Equals mailing_list.id |
| `mailing_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |

## mail_message_res_partner_bookmarked_rel

People who bookmarked the message

> Odoo field: `bookmarked_partner_ids` on `mail.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_message_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_message_id` | integer |  | Number of the `mail_message` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | Equals mail_message.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_message_res_partner_cc_rel

CC recipients of the message

> Odoo field: `partner_cc_ids` on `mail.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_message_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_message_id` | integer |  | Number of the `mail_message` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | Equals mail_message.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_scheduled_message_res_partner_cc_rel

CC recipients of the scheduled message

> Odoo field: `partner_cc_ids` on `mail.scheduled.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_scheduled_message_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_scheduled_message_id` | integer |  | Number of the `mail_scheduled_message` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | Equals mail_scheduled_message.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_scheduled_message_res_partner_rel

Recipients of the scheduled message

> Odoo field: `partner_ids` on `mail.scheduled.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_scheduled_message_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_scheduled_message_id` | integer |  | Number of the `mail_scheduled_message` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | Equals mail_scheduled_message.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_template_ir_actions_report_rel

Reports attached to the email template

> Odoo field: `report_template_ids` on `mail.template`. Added by the `mail` module. Has no system fields.

**Primary key:** `mail_template_id, ir_actions_report_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_template_id` | integer |  | Number of the `mail_template` record |
| `ir_actions_report_id` | integer |  | Number of the `ir_act_report_xml` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `ir_actions_report_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |

## mailing_contact_res_partner_category_rel

Tags of newsletter contacts

> Odoo field: `tag_ids` on `mailing.contact`. Added by the `mass_mailing` module. Has no system fields.

**Primary key:** `mailing_contact_id, res_partner_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mailing_contact_id` | integer |  | Number of the `mailing_contact` record |
| `res_partner_category_id` | integer |  | Number of the `res_partner_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mailing_contact_id` | [`mailing_contact`](23-anket-bulten.md#mailing_contact) | Equals mailing_contact.id |
| `res_partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | Equals res_partner_category.id |

## maintenance_stage_maintenance_team_rel

Teams that use the maintenance stage

> Odoo field: `maintenance_team_ids` on `maintenance.stage`. Added by the `maintenance` module. Has no system fields.

**Primary key:** `maintenance_stage_id, maintenance_team_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `maintenance_stage_id` | integer |  | Number of the `maintenance_stage` record |
| `maintenance_team_id` | integer |  | Number of the `maintenance_team` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `maintenance_stage_id` | [`maintenance_stage`](11-onarim-bakim.md#maintenance_stage) | Equals maintenance_stage.id |
| `maintenance_team_id` | [`maintenance_team`](11-onarim-bakim.md#maintenance_team) | Equals maintenance_team.id |

## maintenance_team_users_rel

Members of maintenance teams

> Odoo field: `member_ids` on `maintenance.team`. Added by the `maintenance` module. Has no system fields.

**Primary key:** `maintenance_team_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `maintenance_team_id` | integer |  | Number of the `maintenance_team` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `maintenance_team_id` | [`maintenance_team`](11-onarim-bakim.md#maintenance_team) | Equals maintenance_team.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## mass_mailing_ir_attachments_rel

Attachments of the mass mailing

> Odoo field: `attachment_ids` on `mailing.mailing`. Added by the `mass_mailing` module. Has no system fields.

**Primary key:** `mass_mailing_id, attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mass_mailing_id` | integer |  | Number of the `mailing_mailing` record |
| `attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## meeting_category_rel

Tags of meetings

> Odoo field: `categ_ids` on `calendar.event`. Added by the `calendar` module. Has no system fields.

**Primary key:** `event_id, type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_id` | integer |  | Number of the `calendar_event` record |
| `type_id` | integer |  | Number of the `calendar_event_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_id` | [`calendar_event`](20-takvim.md#calendar_event) | Equals calendar_event.id |
| `type_id` | [`calendar_event_type`](20-takvim.md#calendar_event_type) | Equals calendar_event_type.id |

## module_country

Countries the module relates to

> Odoo field: `country_ids` on `ir.module.module`. Added by the `base` module. Has no system fields.

**Primary key:** `module_id, country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `module_id` | integer |  | Number of the `ir_module_module` record |
| `country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | Equals ir_module_module.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## mrp_bom_byproduct_product_template_attribute_value_rel

Variant values the by-product applies to

> Odoo field: `bom_product_template_attribute_value_ids` on `mrp.bom.byproduct`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_bom_byproduct_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_bom_byproduct_id` | integer |  | Number of the `mrp_bom_byproduct` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_bom_byproduct_id` | [`mrp_bom_byproduct`](10-uretim.md#mrp_bom_byproduct) | Equals mrp_bom_byproduct.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## mrp_bom_subcontractor

Subcontractors of the bill of materials

> Odoo field: `subcontractor_ids` on `mrp.bom`. Added by the `mrp_subcontracting` module. Has no system fields.

**Primary key:** `mrp_bom_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_bom_id` | integer |  | Number of the `mrp_bom` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | Equals mrp_bom.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mrp_production_stock_landed_cost_rel

Manufacturing orders the landed cost was applied to

> Odoo field: `mrp_production_ids` on `stock.landed.cost`. Added by the `mrp_landed_costs` module. Has no system fields.

**Primary key:** `stock_landed_cost_id, mrp_production_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_landed_cost_id` | integer |  | Number of the `stock_landed_cost` record |
| `mrp_production_id` | integer |  | Number of the `mrp_production` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_landed_cost_id` | [`stock_landed_cost`](09-stok.md#stock_landed_cost) | Equals stock_landed_cost.id |
| `mrp_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |

## mrp_routing_workcenter_dependencies_rel

Operations waiting for each other

> Odoo fields: `blocked_by_operation_ids` on `mrp.routing.workcenter`, `needed_by_operation_ids` on `mrp.routing.workcenter`. Added by the `mrp` module. Has no system fields.

**Primary key:** `operation_id, blocked_by_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `operation_id` | integer |  | Number of the `mrp_routing_workcenter` record |
| `blocked_by_id` | integer |  | Number of the `mrp_routing_workcenter` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `operation_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |
| `blocked_by_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |

## mrp_routing_workcenter_product_template_attribute_value_rel

Variant values the operation applies to

> Odoo field: `bom_product_template_attribute_value_ids` on `mrp.routing.workcenter`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_routing_workcenter_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_routing_workcenter_id` | integer |  | Number of the `mrp_routing_workcenter` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_routing_workcenter_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## mrp_unbuild_stock_lot_rel

Lot and serial numbers unbuilt

> Odoo field: `lot_ids` on `mrp.unbuild`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_unbuild_id, stock_lot_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_unbuild_id` | integer |  | Number of the `mrp_unbuild` record |
| `stock_lot_id` | integer |  | Number of the `stock_lot` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | Equals mrp_unbuild.id |
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | Equals stock_lot.id |

## mrp_workcenter_alternative_rel

Work centers that can replace each other

> Odoo field: `alternative_workcenter_ids` on `mrp.workcenter`. Added by the `mrp` module. Has no system fields.

**Primary key:** `workcenter_id, alternative_workcenter_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `workcenter_id` | integer |  | Number of the `mrp_workcenter` record |
| `alternative_workcenter_id` | integer |  | Number of the `mrp_workcenter` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | Equals mrp_workcenter.id |
| `alternative_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | Equals mrp_workcenter.id |

## mrp_workcenter_mrp_workcenter_tag_rel

Tags of work centers

> Odoo field: `tag_ids` on `mrp.workcenter`. Added by the `mrp` module. Has no system fields.

**Primary key:** `mrp_workcenter_id, mrp_workcenter_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_workcenter_id` | integer |  | Number of the `mrp_workcenter` record |
| `mrp_workcenter_tag_id` | integer |  | Number of the `mrp_workcenter_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_workcenter_id` | [`mrp_workcenter`](10-uretim.md#mrp_workcenter) | Equals mrp_workcenter.id |
| `mrp_workcenter_tag_id` | [`mrp_workcenter_tag`](10-uretim.md#mrp_workcenter_tag) | Equals mrp_workcenter_tag.id |

## mrp_workorder_mo_analytic_rel

Analytic items the work order writes for the manufacturing order

> Odoo field: `mo_analytic_account_line_ids` on `mrp.workorder`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `mrp_workorder_id, account_analytic_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_workorder_id` | integer |  | Number of the `mrp_workorder` record |
| `account_analytic_line_id` | integer |  | Number of the `account_analytic_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | Equals account_analytic_line.id |

## mrp_workorder_wc_analytic_rel

Analytic items the work order writes for the work center

> Odoo field: `wc_analytic_account_line_ids` on `mrp.workorder`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `mrp_workorder_id, account_analytic_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrp_workorder_id` | integer |  | Number of the `mrp_workorder` record |
| `account_analytic_line_id` | integer |  | Number of the `account_analytic_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mrp_workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |
| `account_analytic_line_id` | [`account_analytic_line`](03-analitik.md#account_analytic_line) | Equals account_analytic_line.id |

## onboarding_onboarding_onboarding_onboarding_step_rel

Steps of the onboarding panel

> Odoo fields: `step_ids` on `onboarding.onboarding`, `onboarding_ids` on `onboarding.onboarding.step`. Added by the `onboarding` module. Has no system fields.

**Primary key:** `onboarding_onboarding_id, onboarding_onboarding_step_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `onboarding_onboarding_id` | integer |  | Number of the `onboarding_onboarding` record |
| `onboarding_onboarding_step_id` | integer |  | Number of the `onboarding_onboarding_step` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `onboarding_onboarding_id` | [`onboarding_onboarding`](24-sistem.md#onboarding_onboarding) | Equals onboarding_onboarding.id |
| `onboarding_onboarding_step_id` | [`onboarding_onboarding_step`](24-sistem.md#onboarding_onboarding_step) | Equals onboarding_onboarding_step.id |

## onboarding_progress_onboarding_progress_step_rel

Step records of the onboarding progress

> Odoo fields: `progress_step_ids` on `onboarding.progress`, `progress_ids` on `onboarding.progress.step`. Added by the `onboarding` module. Has no system fields.

**Primary key:** `onboarding_progress_id, onboarding_progress_step_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `onboarding_progress_id` | integer |  | Number of the `onboarding_progress` record |
| `onboarding_progress_step_id` | integer |  | Number of the `onboarding_progress_step` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `onboarding_progress_id` | [`onboarding_progress`](24-sistem.md#onboarding_progress) | Equals onboarding_progress.id |
| `onboarding_progress_step_id` | [`onboarding_progress_step`](24-sistem.md#onboarding_progress_step) | Equals onboarding_progress_step.id |

## payment_country_rel

Countries the payment provider is available in

> Odoo field: `available_country_ids` on `payment.provider`. Added by the `payment` module. Has no system fields.

**Primary key:** `payment_id, country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `payment_id` | integer |  | Number of the `payment_provider` record |
| `country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | Equals payment_provider.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## payment_currency_rel

Currencies of the payment provider

> Odoo field: `available_currency_ids` on `payment.provider`. Added by the `payment` module. Has no system fields.

**Primary key:** `payment_provider_id, currency_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `payment_provider_id` | integer |  | Number of the `payment_provider` record |
| `currency_id` | integer |  | Number of the `res_currency` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | Equals payment_provider.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |

## payment_method_res_country_rel

Countries supported by the payment method

> Odoo field: `supported_country_ids` on `payment.method`. Added by the `payment` module. Has no system fields.

**Primary key:** `payment_method_id, res_country_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `payment_method_id` | integer |  | Number of the `payment_method` record |
| `res_country_id` | integer |  | Number of the `res_country` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_method_id` | [`payment_method`](04-cevrimici-odeme.md#payment_method) | Equals payment_method.id |
| `res_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## payment_method_res_currency_rel

Currencies supported by the payment method

> Odoo field: `supported_currency_ids` on `payment.method`. Added by the `payment` module. Has no system fields.

**Primary key:** `payment_method_id, res_currency_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `payment_method_id` | integer |  | Number of the `payment_method` record |
| `res_currency_id` | integer |  | Number of the `res_currency` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_method_id` | [`payment_method`](04-cevrimici-odeme.md#payment_method) | Equals payment_method.id |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |

## payment_provider_pos_payment_method_rel

Providers of the online payment at the register

> Odoo field: `online_payment_provider_ids` on `pos.payment.method`. Added by the `pos_online_payment` module. Has no system fields.

**Primary key:** `pos_payment_method_id, payment_provider_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_payment_method_id` | integer |  | Number of the `pos_payment_method` record |
| `payment_provider_id` | integer |  | Number of the `payment_provider` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | Equals pos_payment_method.id |
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | Equals payment_provider.id |

## payment_provider_product_pricelist_rel

Pricelists the payment provider is available for

> Odoo field: `available_pricelist_ids` on `payment.provider`. Added by the `account_payment` module. Has no system fields.

**Primary key:** `payment_provider_id, product_pricelist_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `payment_provider_id` | integer |  | Number of the `payment_provider` record |
| `product_pricelist_id` | integer |  | Number of the `product_pricelist` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `payment_provider_id` | [`payment_provider`](04-cevrimici-odeme.md#payment_provider) | Equals payment_provider.id |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |

## picking_type_favorite_user_rel

Users who added the stock operation type to their favorites

> Odoo field: `favorite_user_ids` on `stock.picking.type`. Added by the `stock` module. Has no system fields.

**Primary key:** `picking_type_id, user_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `picking_type_id` | integer |  | Number of the `stock_picking_type` record |
| `user_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## pos_bill_pos_config_rel

Bills and coins of the register

> Odoo fields: `default_bill_ids` on `pos.config`, `pos_config_ids` on `pos.bill`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, pos_bill_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `pos_bill_id` | integer |  | Number of the `pos_bill` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `pos_bill_id` | [`pos_bill`](17-satis-noktasi.md#pos_bill) | Equals pos_bill.id |

## pos_category_pos_config_rel

Product categories shown at the register

> Odoo fields: `pos_config_ids` on `pos.category`, `iface_available_categ_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_category_id, pos_config_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_category_id` | integer |  | Number of the `pos_category` record |
| `pos_config_id` | integer |  | Number of the `pos_config` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | Equals pos_category.id |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |

## pos_config_pos_note_rel

Predefined notes used at the register

> Odoo field: `note_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, pos_note_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `pos_note_id` | integer |  | Number of the `pos_note` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `pos_note_id` | [`pos_note`](17-satis-noktasi.md#pos_note) | Equals pos_note.id |

## pos_config_pos_preset_rel

Order types used at the register

> Odoo field: `available_preset_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, pos_preset_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `pos_preset_id` | integer |  | Number of the `pos_preset` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `pos_preset_id` | [`pos_preset`](17-satis-noktasi.md#pos_preset) | Equals pos_preset.id |

## pos_config_pos_self_order_custom_link_rel

Points of sale where the custom link is shown

> Odoo field: `pos_config_ids` on `pos_self_order.custom_link`. Added by the `pos_self_order` module. Has no system fields.

**Primary key:** `pos_self_order_custom_link_id, pos_config_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_self_order_custom_link_id` | integer |  | Number of the `pos_self_order_custom_link` record |
| `pos_config_id` | integer |  | Number of the `pos_config` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_self_order_custom_link_id` | [`pos_self_order_custom_link`](17-satis-noktasi.md#pos_self_order_custom_link) | Equals pos_self_order_custom_link.id |
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |

## pos_config_printer_rel

Preparation printers of the register

> Odoo field: `preparation_printer_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `config_id, printer_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `config_id` | integer |  | Number of the `pos_config` record |
| `printer_id` | integer |  | Number of the `pos_printer` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | Equals pos_printer.id |

## pos_config_product_pricelist_rel

Pricelists that can be selected at the register

> Odoo field: `available_pricelist_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, product_pricelist_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `product_pricelist_id` | integer |  | Number of the `product_pricelist` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `product_pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |

## pos_config_receipt_printer_rel

Receipt printers of the register

> Odoo fields: `receipt_printer_ids` on `pos.config`, `pos_config_ids` on `pos.printer`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `config_id, printer_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `config_id` | integer |  | Number of the `pos_config` record |
| `printer_id` | integer |  | Number of the `pos_printer` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | Equals pos_printer.id |

## pos_config_res_lang_rel

Languages of the self-ordering screen

> Odoo field: `self_ordering_available_language_ids` on `pos.config`. Added by the `pos_self_order` module. Has no system fields.

**Primary key:** `pos_config_id, res_lang_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `res_lang_id` | integer |  | Number of the `res_lang` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |

## pos_config_restaurant_floor_rel

Floors of the point of sale

> Odoo fields: `floor_ids` on `pos.config`, `pos_config_ids` on `restaurant.floor`. Added by the `pos_restaurant` module. Has no system fields.

**Primary key:** `pos_config_id, restaurant_floor_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `restaurant_floor_id` | integer |  | Number of the `restaurant_floor` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `restaurant_floor_id` | [`restaurant_floor`](17-satis-noktasi.md#restaurant_floor) | Equals restaurant_floor.id |

## pos_config_trust_relation

Points of sale that share their open orders

> Odoo field: `trusted_config_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `is_trusting, is_trusted`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `is_trusting` | integer |  | Number of the `pos_config` record |
| `is_trusted` | integer |  | Number of the `pos_config` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `is_trusting` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `is_trusted` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |

## pos_hr_cashier_employee_hr_employee

Employees who can perform all POS operations

> Odoo field: `cashier_employee_ids` on `pos.config`. Added by the `pos_hr` module. Has no system fields.

**Primary key:** `pos_config_id, hr_employee_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## pos_hr_manager_employee_hr_employee

Employees with manager rights at the POS

> Odoo field: `manager_employee_ids` on `pos.config`. Added by the `pos_hr` module. Has no system fields.

**Primary key:** `pos_config_id, hr_employee_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## pos_hr_restrictive_employee_hr_employee

Employees who cannot give discounts, refund or cancel at the POS

> Odoo field: `restrictive_employee_ids` on `pos.config`. Added by the `pos_hr` module. Has no system fields.

**Primary key:** `pos_config_id, hr_employee_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## pos_hr_supervised_employee_hr_employee

POS employees who need a supervisor's approval to complete the payment

> Odoo field: `supervised_employee_ids` on `pos.config`. Added by the `pos_hr` module. Has no system fields.

**Primary key:** `pos_config_id, hr_employee_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `hr_employee_id` | integer |  | Number of the `hr_employee` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `hr_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## pos_order_line_product_template_attribute_value_rel

Attribute values selected on the POS line

> Odoo field: `attribute_value_ids` on `pos.order.line`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_order_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_order_line_id` | integer |  | Number of the `pos_order_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | Equals pos_order_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## pos_payment_method_config_fast_validation_relation

Payment methods used with one tap at the register

> Odoo field: `fast_payment_method_ids` on `pos.config`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_config_id, pos_payment_method_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `pos_payment_method_id` | integer |  | Number of the `pos_payment_method` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | Equals pos_payment_method.id |

## pos_payment_method_res_currency_rel

Currencies accepted by the POS payment method

> Odoo field: `currency_ids` on `pos.payment.method`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_payment_method_id, res_currency_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_payment_method_id` | integer |  | Number of the `pos_payment_method` record |
| `res_currency_id` | integer |  | Number of the `res_currency` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_payment_method_id` | [`pos_payment_method`](17-satis-noktasi.md#pos_payment_method) | Equals pos_payment_method.id |
| `res_currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |

## pos_prep_line_product_template_attribute_value_rel

Attribute values on the preparation line

> Odoo field: `attribute_value_ids` on `pos.prep.line`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `pos_prep_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_prep_line_id` | integer |  | Number of the `pos_prep_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_prep_line_id` | [`pos_prep_line`](17-satis-noktasi.md#pos_prep_line) | Equals pos_prep_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## pos_product_optional_rel

Products suggested together at the POS

> Odoo field: `pos_optional_product_ids` on `product.template`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `src_id, dest_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `src_id` | integer |  | Number of the `product_template` record |
| `dest_id` | integer |  | Number of the `product_template` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `src_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `dest_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |

## pos_self_order_background_rels

Kiosk background images

> Odoo field: `self_ordering_image_background_ids` on `pos.config`. Added by the `pos_self_order` module. Has no system fields.

**Primary key:** `pos_config_id, ir_attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pos_config_id` | integer |  | Number of the `pos_config` record |
| `ir_attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_config_id` | [`pos_config`](17-satis-noktasi.md#pos_config) | Equals pos_config.id |
| `ir_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## printer_category_rel

Product categories sent to the preparation printer

> Odoo field: `product_categories_ids` on `pos.printer`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `printer_id, category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `printer_id` | integer |  | Number of the `pos_printer` record |
| `category_id` | integer |  | Number of the `pos_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `printer_id` | [`pos_printer`](17-satis-noktasi.md#pos_printer) | Equals pos_printer.id |
| `category_id` | [`pos_category`](17-satis-noktasi.md#pos_category) | Equals pos_category.id |

## product_attribute_product_template_rel

Products that use the attribute

> Odoo field: `product_tmpl_ids` on `product.attribute`. Added by the `product` module. Has no system fields.

**Primary key:** `product_attribute_id, product_template_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_attribute_id` | integer |  | Number of the `product_attribute` record |
| `product_template_id` | integer |  | Number of the `product_template` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_attribute_id` | [`product_attribute`](08-urun.md#product_attribute) | Equals product_attribute.id |
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |

## product_category_stock_picking_type_rel

Product categories of the wave

> Odoo field: `wave_category_ids` on `stock.picking.type`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_picking_type_id, product_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | Number of the `stock_picking_type` record |
| `product_category_id` | integer |  | Number of the `product_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `product_category_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |

## product_combo_product_template_rel

Choice groups of the combo product

> Odoo field: `combo_ids` on `product.template`. Added by the `product` module. Has no system fields.

**Primary key:** `product_template_id, product_combo_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `product_combo_id` | integer |  | Number of the `product_combo` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_combo_id` | [`product_combo`](08-urun.md#product_combo) | Equals product_combo.id |

## product_document_sale_pdf_form_field_rel

Fillable fields in the product document

> Odoo fields: `form_field_ids` on `product.document`, `product_document_ids` on `sale.pdf.form.field`. Added by the `sale_pdf_quote_builder` module. Has no system fields.

**Primary key:** `product_document_id, sale_pdf_form_field_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_document_id` | integer |  | Number of the `product_document` record |
| `sale_pdf_form_field_id` | integer |  | Number of the `sale_pdf_form_field` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_document_id` | [`product_document`](08-urun.md#product_document) | Equals product_document.id |
| `sale_pdf_form_field_id` | [`sale_pdf_form_field`](05-satis.md#sale_pdf_form_field) | Equals sale_pdf_form_field.id |

## product_feed_product_public_category_rel

Shop categories included in the product feed

> Odoo field: `product_category_ids` on `product.feed`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `product_feed_id, product_public_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_feed_id` | integer |  | Number of the `product_feed` record |
| `product_public_category_id` | integer |  | Number of the `product_public_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_feed_id` | [`product_feed`](18-web-magaza.md#product_feed) | Equals product_feed.id |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | Equals product_public_category.id |

## product_image_attribute_value_rel

Variant values the image belongs to

> Odoo field: `attribute_value_ids` on `product.image`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `product_image_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_image_id` | integer |  | Number of the `product_image` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_image_id` | [`product_image`](18-web-magaza.md#product_image) | Equals product_image.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_product_image_rel

Extra images of variants

> Odoo field: `variant_image_ids` on `product.product`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `product_product_id, product_image_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_product_id` | integer |  | Number of the `product_product` record |
| `product_image_id` | integer |  | Number of the `product_image` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `product_image_id` | [`product_image`](18-web-magaza.md#product_image) | Equals product_image.id |

## product_product_product_template_rel

Products the landed cost item is split over by default

> Odoo field: `landed_cost_on_product_ids` on `product.template`. Added by the `stock_landed_costs` module. Has no system fields.

**Primary key:** `product_template_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## product_product_stock_landed_cost_lines_rel

Products the landed cost line is split over

> Odoo field: `apply_on_product_ids` on `stock.landed.cost.lines`. Added by the `stock_landed_costs` module. Has no system fields.

**Primary key:** `stock_landed_cost_lines_id, product_product_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_landed_cost_lines_id` | integer |  | Number of the `stock_landed_cost_lines` record |
| `product_product_id` | integer |  | Number of the `product_product` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_landed_cost_lines_id` | [`stock_landed_cost_lines`](09-stok.md#stock_landed_cost_lines) | Equals stock_landed_cost_lines.id |
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## product_product_uom_uom_rel

Additional units of measure of the variant

> Odoo field: `extra_uom_ids` on `product.product`. Added by the `product` module. Has no system fields.

**Primary key:** `product_product_id, uom_uom_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_product_id` | integer |  | Number of the `product_product` record |
| `uom_uom_id` | integer |  | Number of the `uom_uom` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## product_public_category_website_rel

Shop categories whose sale is turned off on the website

> Odoo field: `prevent_sale_for_categories` on `website`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `website_id, product_public_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `website_id` | integer |  | Number of the `website` record |
| `product_public_category_id` | integer |  | Number of the `product_public_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | Equals product_public_category.id |

## product_tag_delivery_carrier_excluded_rel

Product tags that disable the delivery method

> Odoo field: `excluded_tag_ids` on `delivery.carrier`. Added by the `delivery` module. Has no system fields.

**Primary key:** `delivery_carrier_id, product_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `product_tag_id` | integer |  | Number of the `product_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |

## product_tag_delivery_carrier_must_have_rel

Product tags required for the delivery method

> Odoo field: `must_have_tag_ids` on `delivery.carrier`. Added by the `delivery` module. Has no system fields.

**Primary key:** `delivery_carrier_id, product_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `delivery_carrier_id` | integer |  | Number of the `delivery_carrier` record |
| `product_tag_id` | integer |  | Number of the `product_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `delivery_carrier_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |

## product_template_attribute_excluded_value_ids_rel

Attribute values that cannot be selected together

> Odoo field: `excluded_value_ids` on `product.template.attribute.value`. Added by the `product` module. Has no system fields.

**Primary key:** `product_template_attribute_value_id, excluded_product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |
| `excluded_product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |
| `excluded_product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_template_attribute_value_purchase_order_line_rel

Attribute values on the purchase line that do not create a variant

> Odoo field: `product_no_variant_attribute_value_ids` on `purchase.order.line`. Added by the `purchase` module. Has no system fields.

**Primary key:** `purchase_order_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `purchase_order_line_id` | integer |  | Number of the `purchase_order_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `purchase_order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_template_attribute_value_sale_order_line_rel

Attribute values on the sales order line that do not create a variant

> Odoo field: `product_no_variant_attribute_value_ids` on `sale.order.line`. Added by the `sale` module. Has no system fields.

**Primary key:** `sale_order_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_line_id` | integer |  | Number of the `sale_order_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_template_attribute_value_sale_order_template_line_rel

Attribute values on the quotation template line that do not create a variant

> Odoo field: `product_no_variant_attribute_value_ids` on `sale.order.template.line`. Added by the `sale_management` module. Has no system fields.

**Primary key:** `sale_order_template_line_id, product_template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_template_line_id` | integer |  | Number of the `sale_order_template_line` record |
| `product_template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_template_line_id` | [`sale_order_template_line`](05-satis.md#sale_order_template_line) | Equals sale_order_template_line.id |
| `product_template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## product_template_uom_uom_rel

Other units of measure the product can be sold in

> Odoo field: `uom_ids` on `product.template`. Added by the `product` module. Has no system fields.

**Primary key:** `product_template_id, uom_uom_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_template_id` | integer |  | Number of the `product_template` record |
| `uom_uom_id` | integer |  | Number of the `uom_uom` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_template_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## project_allowed_internal_users_rel

Employees who can see the project

> Odoo field: `allowed_internal_user_ids` on `project.project`. Added by the `project` module. Has no system fields.

**Primary key:** `project_project_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `project_project_id` | integer |  | Number of the `project_project` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## project_favorite_user_rel

Users who added the project to their favorites

> Odoo fields: `favorite_project_ids` on `res.users`, `favorite_user_ids` on `project.project`. Added by the `project` module. Has no system fields.

**Primary key:** `user_id, project_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Number of the `res_users` record |
| `project_id` | integer |  | Number of the `project_project` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |

## project_project_project_tags_rel

Tags of projects

> Odoo fields: `tag_ids` on `project.project`, `project_ids` on `project.tags`. Added by the `project` module. Has no system fields.

**Primary key:** `project_project_id, project_tags_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `project_project_id` | integer |  | Number of the `project_project` record |
| `project_tags_id` | integer |  | Number of the `project_tags` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `project_tags_id` | [`project_tags`](13-proje.md#project_tags) | Equals project_tags.id |

## project_role_project_task_rel

Roles of the task

> Odoo field: `role_ids` on `project.task`. Added by the `project` module. Has no system fields.

**Primary key:** `project_task_id, project_role_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `project_task_id` | integer |  | Number of the `project_task` record |
| `project_role_id` | integer |  | Number of the `project_role` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `project_role_id` | [`project_role`](13-proje.md#project_role) | Equals project_role.id |

## project_role_res_users_rel

Project roles of users

> Odoo fields: `project_role_ids` on `res.users`, `user_ids` on `project.role`. Added by the `project` module. Has no system fields.

**Primary key:** `res_users_id, project_role_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_users_id` | integer |  | Number of the `res_users` record |
| `project_role_id` | integer |  | Number of the `project_role` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `project_role_id` | [`project_role`](13-proje.md#project_role) | Equals project_role.id |

## purchase_order_line_accrual_move_rel

Accrual entries of the purchase line

> Odoo field: `accrual_move_ids` on `purchase.order.line`. Added by the `purchase` module. Has no system fields.

**Primary key:** `order_line_id, move_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_line_id` | integer |  | Number of the `purchase_order_line` record |
| `move_id` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## quotation_document_sale_order_rel

Header and footer pages added to the quotation

> Odoo field: `quotation_document_ids` on `sale.order`. Added by the `sale_pdf_quote_builder` module. Has no system fields.

**Primary key:** `sale_order_id, quotation_document_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_id` | integer |  | Number of the `sale_order` record |
| `quotation_document_id` | integer |  | Number of the `quotation_document` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | Equals quotation_document.id |

## quotation_document_sale_pdf_form_field_rel

Fillable fields in the header or footer page

> Odoo fields: `form_field_ids` on `quotation.document`, `quotation_document_ids` on `sale.pdf.form.field`. Added by the `sale_pdf_quote_builder` module. Has no system fields.

**Primary key:** `quotation_document_id, sale_pdf_form_field_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `quotation_document_id` | integer |  | Number of the `quotation_document` record |
| `sale_pdf_form_field_id` | integer |  | Number of the `sale_pdf_form_field` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `quotation_document_id` | [`quotation_document`](05-satis.md#quotation_document) | Equals quotation_document.id |
| `sale_pdf_form_field_id` | [`sale_pdf_form_field`](05-satis.md#sale_pdf_form_field) | Equals sale_pdf_form_field.id |

## refunded_invoices

POS refund invoices and their original invoices

> Odoo field: `pos_refunded_invoice_ids` on `account.move`. Added by the `point_of_sale` module. Has no system fields.

**Primary key:** `refund_account_move, original_account_move`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `refund_account_move` | integer |  | Number of the `account_move` record |
| `original_account_move` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `refund_account_move` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `original_account_move` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## rel_badge_auth_users

Users who can grant the badge

> Odoo field: `rule_auth_user_ids` on `gamification.badge`. Added by the `gamification` module. Has no system fields.

**Primary key:** `gamification_badge_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gamification_badge_id` | integer |  | Number of the `gamification_badge` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gamification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | Equals gamification_badge.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## rel_slide_tag

Tags of course contents

> Odoo field: `tag_ids` on `slide.slide`. Added by the `website_slides` module. Has no system fields.

**Primary key:** `slide_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `slide_id` | integer |  | Number of the `slide_slide` record |
| `tag_id` | integer |  | Number of the `slide_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slide_id` | [`slide_slide`](28-e-ogrenme.md#slide_slide) | Equals slide_slide.id |
| `tag_id` | [`slide_tag`](28-e-ogrenme.md#slide_tag) | Equals slide_tag.id |

## rel_upload_groups

Groups that can upload content to the course

> Odoo field: `upload_group_ids` on `slide.channel`. Added by the `website_slides` module. Has no system fields.

**Primary key:** `channel_id, group_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Number of the `slide_channel` record |
| `group_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## repair_order_repair_tags_rel

Tags of repair orders

> Odoo field: `tag_ids` on `repair.order`. Added by the `repair` module. Has no system fields.

**Primary key:** `repair_order_id, repair_tags_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `repair_order_id` | integer |  | Number of the `repair_order` record |
| `repair_tags_id` | integer |  | Number of the `repair_tags` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `repair_order_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | Equals repair_order.id |
| `repair_tags_id` | [`repair_tags`](11-onarim-bakim.md#repair_tags) | Equals repair_tags.id |

## res_company_spreadsheet_dashboard_rel

Companies the dashboard is valid for

> Odoo field: `company_ids` on `spreadsheet.dashboard`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_id, res_company_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | Number of the `spreadsheet_dashboard` record |
| `res_company_id` | integer |  | Number of the `res_company` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
| `res_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## res_country_group_pricelist_rel

Country groups the pricelist is valid for

> Odoo fields: `pricelist_ids` on `res.country.group`, `country_group_ids` on `product.pricelist`. Added by the `product` module. Has no system fields.

**Primary key:** `res_country_group_id, pricelist_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_country_group_id` | integer |  | Number of the `res_country_group` record |
| `pricelist_id` | integer |  | Number of the `product_pricelist` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | Equals res_country_group.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |

## res_country_group_res_country_state_rel

States excluded from the country group

> Odoo field: `exclude_state_ids` on `res.country.group`. Added by the `account` module. Has no system fields.

**Primary key:** `res_country_group_id, res_country_state_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_country_group_id` | integer |  | Number of the `res_country_group` record |
| `res_country_state_id` | integer |  | Number of the `res_country_state` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_country_group_id` | [`res_country_group`](01-kisi-sirket-kullanici.md#res_country_group) | Equals res_country_group.id |
| `res_country_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |

## res_groups_report_rel

Groups that can print the report

> Odoo field: `group_ids` on `ir.actions.report`. Added by the `base` module. Has no system fields.

**Primary key:** `uid, gid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `uid` | integer |  | Number of the `ir_act_report_xml` record |
| `gid` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `uid` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `gid` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## res_groups_slide_channel_rel

Groups whose members join the course automatically

> Odoo field: `enroll_group_ids` on `slide.channel`. Added by the `website_slides` module. Has no system fields.

**Primary key:** `slide_channel_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `slide_channel_id` | integer |  | Number of the `slide_channel` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## res_groups_spreadsheet_dashboard_rel

Groups that can see the dashboard

> Odoo field: `group_ids` on `spreadsheet.dashboard`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | Number of the `spreadsheet_dashboard` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## res_groups_website_menu_rel

Groups that can see the website menu

> Odoo field: `group_ids` on `website.menu`. Added by the `website` module. Has no system fields.

**Primary key:** `website_menu_id, res_groups_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `website_menu_id` | integer |  | Number of the `website_menu` record |
| `res_groups_id` | integer |  | Number of the `res_groups` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | Equals website_menu.id |
| `res_groups_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## res_lang_res_users_settings_rel

Languages spoken by the live chat agent

> Odoo field: `livechat_lang_ids` on `res.users.settings`. Added by the `im_livechat` module. Has no system fields.

**Primary key:** `res_users_settings_id, res_lang_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_users_settings_id` | integer |  | Number of the `res_users_settings` record |
| `res_lang_id` | integer |  | Number of the `res_lang` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_users_settings_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | Equals res_users_settings.id |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |

## res_lang_survey_survey_rel

Languages of the survey

> Odoo field: `lang_ids` on `survey.survey`. Added by the `survey` module. Has no system fields.

**Primary key:** `survey_survey_id, res_lang_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `survey_survey_id` | integer |  | Number of the `survey_survey` record |
| `res_lang_id` | integer |  | Number of the `res_lang` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `survey_survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |
| `res_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |

## res_partner_res_partner_tag_rel

Website tags of contacts

> Odoo fields: `website_tag_ids` on `res.partner`, `partner_ids` on `res.partner.tag`. Added by the `website_customer` module. Has no system fields.

**Primary key:** `partner_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Number of the `res_partner` record |
| `tag_id` | integer |  | Number of the `res_partner_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `tag_id` | [`res_partner_tag`](01-kisi-sirket-kullanici.md#res_partner_tag) | Equals res_partner_tag.id |

## res_partner_stock_lot_rel

Contacts related to the lot

> Odoo field: `partner_ids` on `stock.lot`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_lot_id, res_partner_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_lot_id` | integer |  | Number of the `stock_lot` record |
| `res_partner_id` | integer |  | Number of the `res_partner` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_lot_id` | [`stock_lot`](09-stok.md#stock_lot) | Equals stock_lot.id |
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## res_role_res_users_rel

Messaging roles of users

> Odoo fields: `role_ids` on `res.users`, `user_ids` on `res.role`. Added by the `mail` module. Has no system fields.

**Primary key:** `res_users_id, res_role_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_users_id` | integer |  | Number of the `res_users` record |
| `res_role_id` | integer |  | Number of the `res_role` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `res_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | Equals res_role.id |

## res_users_spreadsheet_dashboard_favorite_filters_rel

Owners of the saved dashboard filter

> Odoo field: `user_ids` on `spreadsheet.dashboard.favorite.filters`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_favorite_filters_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_favorite_filters_id` | integer |  | Number of the `spreadsheet_dashboard_favorite_filters` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_favorite_filters_id` | [`spreadsheet_dashboard_favorite_filters`](32-pano.md#spreadsheet_dashboard_favorite_filters) | Equals spreadsheet_dashboard_favorite_filters.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## res_users_spreadsheet_dashboard_rel

Users who added the dashboard to their favorites

> Odoo field: `favorite_user_ids` on `spreadsheet.dashboard`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | Number of the `spreadsheet_dashboard` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## res_users_survey_survey_rel

Users who can manage the survey

> Odoo field: `restrict_user_ids` on `survey.survey`. Added by the `survey` module. Has no system fields.

**Primary key:** `survey_survey_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `survey_survey_id` | integer |  | Number of the `survey_survey` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `survey_survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## res_users_web_tour_tour_rel

Users who completed the tour

> Odoo field: `user_consumed_ids` on `web_tour.tour`. Added by the `web_tour` module. Has no system fields.

**Primary key:** `web_tour_tour_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `web_tour_tour_id` | integer |  | Number of the `web_tour_tour` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `web_tour_tour_id` | [`web_tour_tour`](24-sistem.md#web_tour_tour) | Equals web_tour_tour.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## sale_order_disabled_auto_rewards_rel

Automatic rewards removed manually from the order

> Odoo field: `disabled_auto_rewards` on `sale.order`. Added by the `website_sale_loyalty` module. Has no system fields.

**Primary key:** `sale_order_id, loyalty_reward_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_id` | integer |  | Number of the `sale_order` record |
| `loyalty_reward_id` | integer |  | Number of the `loyalty_reward` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `loyalty_reward_id` | [`loyalty_reward`](19-sadakat.md#loyalty_reward) | Equals loyalty_reward.id |

## sale_order_line_accrual_move_rel

Accrual entries of the sales order line

> Odoo field: `accrual_move_ids` on `sale.order.line`. Added by the `sale` module. Has no system fields.

**Primary key:** `order_line_id, move_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_line_id` | integer |  | Number of the `sale_order_line` record |
| `move_id` | integer |  | Number of the `account_move` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |

## sale_order_line_product_document_rel

Product documents added to the quotation

> Odoo field: `product_document_ids` on `sale.order.line`. Added by the `sale_pdf_quote_builder` module. Has no system fields.

**Primary key:** `sale_order_line_id, product_document_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_line_id` | integer |  | Number of the `sale_order_line` record |
| `product_document_id` | integer |  | Number of the `product_document` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `product_document_id` | [`product_document`](08-urun.md#product_document) | Equals product_document.id |

## sale_order_line_stock_route_rel

Stock routes of the sales order line

> Odoo field: `route_ids` on `sale.order.line`. Added by the `sale_stock` module. Has no system fields.

**Primary key:** `sale_order_line_id, stock_route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sale_order_line_id` | integer |  | Number of the `sale_order_line` record |
| `stock_route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `stock_route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## scheduled_message_attachment_rel

Files of the scheduled message

> Odoo field: `attachment_ids` on `mail.scheduled.message`. Added by the `mail` module. Has no system fields.

**Primary key:** `scheduled_message_id, attachment_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `scheduled_message_id` | integer |  | Number of the `mail_scheduled_message` record |
| `attachment_id` | integer |  | Number of the `ir_attachment` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `scheduled_message_id` | [`mail_scheduled_message`](21-mesajlasma.md#mail_scheduled_message) | Equals mail_scheduled_message.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## slide_channel_prerequisite_slide_channel_rel

Courses recommended to be completed before the course

> Odoo fields: `prerequisite_channel_ids` on `slide.channel`, `prerequisite_of_channel_ids` on `slide.channel`. Added by the `website_slides` module. Has no system fields.

**Primary key:** `channel_id, prerequisite_channel_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Number of the `slide_channel` record |
| `prerequisite_channel_id` | integer |  | Number of the `slide_channel` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `prerequisite_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |

## slide_channel_tag_rel

Tags of courses

> Odoo fields: `tag_ids` on `slide.channel`, `channel_ids` on `slide.channel.tag`. Added by the `website_slides` module. Has no system fields.

**Primary key:** `channel_id, tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Number of the `slide_channel` record |
| `tag_id` | integer |  | Number of the `slide_channel_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `tag_id` | [`slide_channel_tag`](28-e-ogrenme.md#slide_channel_tag) | Equals slide_channel_tag.id |

## spreadsheet_dashboard_allowed_users_rel

Users who can see the dashboard

> Odoo field: `allowed_user_ids` on `spreadsheet.dashboard`. Added by the `spreadsheet_dashboard` module. Has no system fields.

**Primary key:** `spreadsheet_dashboard_id, res_users_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `spreadsheet_dashboard_id` | integer |  | Number of the `spreadsheet_dashboard` record |
| `res_users_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `spreadsheet_dashboard_id` | [`spreadsheet_dashboard`](32-pano.md#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
| `res_users_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## stock_location_stock_picking_type_rel

Locations of the wave

> Odoo field: `wave_location_ids` on `stock.picking.type`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_picking_type_id, stock_location_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_picking_type_id` | integer |  | Number of the `stock_picking_type` record |
| `stock_location_id` | integer |  | Number of the `stock_location` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `stock_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |

## stock_move_created_purchase_line_rel

Purchase lines created for the stock need

> Odoo fields: `created_purchase_line_ids` on `stock.move`, `move_dest_ids` on `purchase.order.line`. Added by the `purchase_stock` module. Has no system fields.

**Primary key:** `move_id, created_purchase_line_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `stock_move` record |
| `created_purchase_line_id` | integer |  | Number of the `purchase_order_line` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `created_purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |

## stock_move_stock_scrap_reason_tag_rel

Reasons for the scrap move

> Odoo field: `scrap_reason_tag_ids` on `stock.move`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_move_id, stock_scrap_reason_tag_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_move_id` | integer |  | Number of the `stock_move` record |
| `stock_scrap_reason_tag_id` | integer |  | Number of the `stock_scrap_reason_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `stock_scrap_reason_tag_id` | [`stock_scrap_reason_tag`](09-stok.md#stock_scrap_reason_tag) | Equals stock_scrap_reason_tag.id |

## stock_package_history_stock_picking_rel

Transfers of the package history

> Odoo fields: `picking_ids` on `stock.package.history`, `package_history_ids` on `stock.picking`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_package_history_id, stock_picking_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_package_history_id` | integer |  | Number of the `stock_package_history` record |
| `stock_picking_id` | integer |  | Number of the `stock_picking` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_package_history_id` | [`stock_package_history`](09-stok.md#stock_package_history) | Equals stock_package_history.id |
| `stock_picking_id` | [`stock_picking`](09-stok.md#stock_picking) | Equals stock_picking.id |

## stock_package_type_stock_putaway_rule_rel

Package types of the putaway rule

> Odoo field: `package_type_ids` on `stock.putaway.rule`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_putaway_rule_id, stock_package_type_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_putaway_rule_id` | integer |  | Number of the `stock_putaway_rule` record |
| `stock_package_type_id` | integer |  | Number of the `stock_package_type` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_putaway_rule_id` | [`stock_putaway_rule`](09-stok.md#stock_putaway_rule) | Equals stock_putaway_rule.id |
| `stock_package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | Equals stock_package_type.id |

## stock_package_type_stock_route_rel

Stock routes of the package type

> Odoo field: `route_ids` on `stock.package.type`. Added by the `stock` module. Has no system fields.

**Primary key:** `stock_package_type_id, stock_route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stock_package_type_id` | integer |  | Number of the `stock_package_type` record |
| `stock_route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stock_package_type_id` | [`stock_package_type`](09-stok.md#stock_package_type) | Equals stock_package_type.id |
| `stock_route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## stock_reference_pos_order_rel

POS orders of stock references

> Odoo fields: `pos_order_ids` on `stock.reference`, `stock_reference_ids` on `pos.order`. Added by the `pos_stock` module. Has no system fields.

**Primary key:** `reference_id, pos_order_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference_id` | integer |  | Number of the `stock_reference` record |
| `pos_order_id` | integer |  | Number of the `pos_order` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |

## stock_reference_repair_rel

Repair orders of stock references

> Odoo field: `reference_ids` on `repair.order`. Added by the `repair` module. Has no system fields.

**Primary key:** `repair_id, reference_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `repair_id` | integer |  | Number of the `repair_order` record |
| `reference_id` | integer |  | Number of the `stock_reference` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `repair_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | Equals repair_order.id |
| `reference_id` | [`stock_reference`](09-stok.md#stock_reference) | Equals stock_reference.id |

## stock_route_move

Routes given priority on the stock move

> Odoo field: `route_ids` on `stock.move`. Added by the `stock` module. Has no system fields.

**Primary key:** `move_id, route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `stock_move` record |
| `route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## stock_route_shipping

Stock routes of the delivery method

> Odoo field: `route_ids` on `delivery.carrier`. Added by the `stock_delivery` module. Has no system fields.

**Primary key:** `shipping_id, route_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `shipping_id` | integer |  | Number of the `delivery_carrier` record |
| `route_id` | integer |  | Number of the `stock_route` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `shipping_id` | [`delivery_carrier`](09-stok.md#delivery_carrier) | Equals delivery_carrier.id |
| `route_id` | [`stock_route`](09-stok.md#stock_route) | Equals stock_route.id |

## survey_question_survey_question_answer_rel

Answers that open the conditional question

> Odoo field: `triggering_answer_ids` on `survey.question`. Added by the `survey` module. Has no system fields.

**Primary key:** `survey_question_id, survey_question_answer_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `survey_question_id` | integer |  | Number of the `survey_question` record |
| `survey_question_answer_id` | integer |  | Number of the `survey_question_answer` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `survey_question_id` | [`survey_question`](23-anket-bulten.md#survey_question) | Equals survey_question.id |
| `survey_question_answer_id` | [`survey_question_answer`](23-anket-bulten.md#survey_question_answer) | Equals survey_question_answer.id |

## survey_question_survey_user_input_rel

Questions asked to the participant

> Odoo field: `predefined_question_ids` on `survey.user_input`. Added by the `survey` module. Has no system fields.

**Primary key:** `survey_user_input_id, survey_question_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `survey_user_input_id` | integer |  | Number of the `survey_user_input` record |
| `survey_question_id` | integer |  | Number of the `survey_question` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `survey_user_input_id` | [`survey_user_input`](23-anket-bulten.md#survey_user_input) | Equals survey_user_input.id |
| `survey_question_id` | [`survey_question`](23-anket-bulten.md#survey_question) | Equals survey_question.id |

## team_favorite_user_rel

Users who added the sales team to their favorites

> Odoo field: `favorite_user_ids` on `crm.team`. Added by the `sales_team` module. Has no system fields.

**Primary key:** `team_id, user_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `team_id` | integer |  | Number of the `crm_team` record |
| `user_id` | integer |  | Number of the `res_users` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## template_attribute_value_mrp_production_rel

Attribute values on the manufacturing order that do not create a variant

> Odoo field: `never_product_template_attribute_value_ids` on `mrp.production`. Added by the `mrp` module. Has no system fields.

**Primary key:** `production_id, template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `production_id` | integer |  | Number of the `mrp_production` record |
| `template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## template_attribute_value_stock_move_rel

Attribute values on the stock move that do not create a variant

> Odoo field: `never_product_template_attribute_value_ids` on `stock.move`. Added by the `stock` module. Has no system fields.

**Primary key:** `move_id, template_attribute_value_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `stock_move` record |
| `template_attribute_value_id` | integer |  | Number of the `product_template_attribute_value` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `template_attribute_value_id` | [`product_template_attribute_value`](08-urun.md#product_template_attribute_value) | Equals product_template_attribute_value.id |

## uom_uom_website_rel

Units of measure restricted on the website

> Odoo field: `restricted_uom_ids` on `website`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `website_id, uom_uom_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `website_id` | integer |  | Number of the `website` record |
| `uom_uom_id` | integer |  | Number of the `uom_uom` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `uom_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## utm_tag_rel

Tags of campaigns

> Odoo field: `tag_ids` on `utm.campaign`. Added by the `utm` module. Has no system fields.

**Primary key:** `tag_id, campaign_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tag_id` | integer |  | Number of the `utm_campaign` record |
| `campaign_id` | integer |  | Number of the `utm_tag` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tag_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `campaign_id` | [`utm_tag`](06-crm.md#utm_tag) | Equals utm_tag.id |

## website_extra_step_category_rel

Shop categories that require the extra information step at checkout

> Odoo field: `extra_step_category_ids` on `website`. Added by the `website_sale` module. Has no system fields.

**Primary key:** `website_id, product_public_category_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `website_id` | integer |  | Number of the `website` record |
| `product_public_category_id` | integer |  | Number of the `product_public_category` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `product_public_category_id` | [`product_public_category`](18-web-magaza.md#product_public_category) | Equals product_public_category.id |

## website_lang_rel

Languages of the website

> Odoo field: `language_ids` on `website`. Added by the `website` module. Has no system fields.

**Primary key:** `website_id, lang_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `website_id` | integer |  | Number of the `website` record |
| `lang_id` | integer |  | Number of the `res_lang` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |

## wip_move_production_rel

Manufacturing orders of the work in progress entry

> Odoo fields: `wip_production_ids` on `account.move`, `wip_move_ids` on `mrp.production`. Added by the `mrp_account` module. Has no system fields.

**Primary key:** `move_id, production_id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Number of the `account_move` record |
| `production_id` | integer |  | Number of the `mrp_production` record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
