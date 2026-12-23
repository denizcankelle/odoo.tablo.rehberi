# Surveys and Mass Mailing

[← Home](../README.md) · [Türkçe](../../moduller/23-anket-bulten.md) · 16 tables

| Table | Description |
|---|---|
| [`survey_survey`](#survey_survey) | Surveys, quizzes and certifications |
| [`survey_question`](#survey_question) | Survey questions and sections |
| [`survey_question_answer`](#survey_question_answer) | Answer options of the questions |
| [`survey_user_input`](#survey_user_input) | Survey participations |
| [`survey_user_input_line`](#survey_user_input_line) | Survey answers |
| [`mailing_mailing`](#mailing_mailing) | Mass email and SMS mailings |
| [`mailing_contact`](#mailing_contact) | Newsletter contacts |
| [`mailing_list`](#mailing_list) | Newsletter lists |
| [`mailing_subscription`](#mailing_subscription) | Newsletter list subscriptions |
| [`mailing_subscription_optout`](#mailing_subscription_optout) | Reasons for unsubscribing |
| [`mailing_trace`](#mailing_trace) | Mailing results (open, click, error) |
| [`mailing_filter`](#mailing_filter) | Saved recipient filters |
| [`card_campaign`](#card_campaign) | Campaigns for cards shared on social media |
| [`card_card`](#card_card) | Cards generated for individual people |
| [`card_template`](#card_template) | Card designs |
| [`card_campaign_tag`](#card_campaign_tag) | Card campaign tags |

## survey_survey

Surveys, quizzes and certifications

> Odoo model `survey.survey`, added by the `survey` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `title` | jsonb |  | Title [translatable] |
| `survey_type` | varchar |  | Type (survey: Survey, live_session: Live session, assessment: Assessment, custom: Custom, recruitment: Recruitment) |
| `access_mode` | varchar |  | Access (public: Anyone with the link, token: Invited people) |
| `questions_layout` | varchar |  | Page layout (page_per_question: One page per question, page_per_section: One page per section, one_page: One page) |
| `questions_selection` | varchar |  | Question selection (all: All, random: Random per section) |
| `users_login_required` | boolean |  | Is login required? |
| `users_can_go_back` | boolean |  | Can participants go back? |
| `scoring_type` | varchar |  | Scoring. Values: `no_scoring`, `scoring_with_answers_after_page`, `scoring_with_answers`, `scoring_without_answers` |
| `scoring_success_min` | double precision |  | Passing score (percent) |
| `is_attempts_limited` | boolean |  | Is the number of attempts limited? |
| `attempts_limit` | integer |  | Maximum number of attempts |
| `certification` | boolean |  | Is it a certification? |
| `session_state` | varchar |  | Live session status (ready: Ready, in_progress: In progress) |
| `session_code` | varchar |  | Live session code |
| `description_done` | jsonb |  | Closing message [translatable] |
| `background_image_filename` | varchar |  | Name of the background image |
| `progression_mode` | varchar |  | Progress display (percent: Percentage, number: Number) |
| `certification_mail_template_id` | integer |  | Certification email template |
| `certification_report_layout` | varchar |  | Certificate design. Values: `modern_company`, `modern_black`, `minimal_company`, `minimal_black`, `classic-1_company`, `classic-1_black`, `classic-2_company`, `classic-2_black` |
| `certification_give_badge` | boolean |  | Award a badge? |
| `certification_badge_id` | integer |  | Badge to award |
| `certification_validity_months` | integer |  | Validity of the certification (months) [`hr_skills_survey` module] |
| `session_question_id` | integer |  | Current question in the live session |
| `session_question_can_answer` | boolean |  | Can the live question be answered? |
| `session_start_time` | timestamp |  | Start of the live session |
| `session_question_start_time` | timestamp |  | Time the live question was opened |
| `session_speed_rating` | boolean |  | Reward quick answers? |
| `session_speed_rating_time_limit` | integer |  | Time limit for full points (seconds) |
| `generate_lead` | boolean |  | Does it create leads? [`survey_crm` module] |
| `description` | jsonb |  | Description [translatable] |
| `is_time_limited` | boolean |  | Is the time limited? |
| `time_limit` | double precision |  | Time limit |
| `team_id` | integer |  | Sales team [`survey_crm` module] |
| `color` | integer |  | Number of the color used on screen |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `certification_mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `certification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | Equals gamification_badge.id |
| `session_question_id` | [`survey_question`](#survey_question) | Equals survey_question.id |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## survey_question

Survey questions and sections

> Odoo model `survey.question`, added by the `survey` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `title` | jsonb |  | Title of the question or section [translatable] |
| `is_page` | boolean |  | Is it a section? |
| `page_id` | integer |  | Section it belongs to |
| `question_type` | varchar |  | Question type (simple_choice: Single choice, multiple_choice: Multiple choice, text_box: Long text, char_box: Short text, numerical_box: Number, scale: Scale, date: Date, datetime: Date and time, matrix: Matrix) |
| `is_scored_question` | boolean |  | Is it scored? |
| `answer_numerical_box` | double precision |  | Correct answer (number) |
| `answer_date` | date |  | Correct answer (date) |
| `answer_datetime` | timestamp |  | Correct answer (date and time) |
| `constr_mandatory` | boolean |  | Is an answer mandatory? |
| `matrix_subtype` | varchar |  | Matrix type (simple: One choice per row, multiple: Multiple choices per row) |
| `scale_min` | integer |  | Lowest value of the scale |
| `scale_max` | integer |  | Highest value of the scale |
| `comments_allowed` | boolean |  | Are comments allowed? |
| `validation_required` | boolean |  | Validate the answer? |
| `save_as_email` | boolean |  | Save the answer as the email address? |
| `question_placeholder` | jsonb |  | Sample text in the answer box [translatable] |
| `random_questions_count` | integer |  | Number of questions picked at random from the section |
| `save_as_nickname` | boolean |  | Save the answer as the nickname? |
| `scale_min_label` | jsonb |  | Name of the lowest value of the scale [translatable] |
| `scale_max_label` | jsonb |  | Name of the highest value of the scale [translatable] |
| `is_time_customized` | boolean |  | Is the time bonus specific to the question? |
| `comments_message` | jsonb |  | Heading of the comment box [translatable] |
| `comment_count_as_answer` | boolean |  | Count the comment as an answer? |
| `validation_email` | boolean |  | Must the answer be an email address? |
| `validation_length_min` | integer |  | Minimum characters |
| `validation_length_max` | integer |  | Maximum characters |
| `validation_min_float_value` | double precision |  | Smallest number |
| `validation_max_float_value` | double precision |  | Largest number |
| `validation_min_date` | date |  | Earliest date |
| `validation_max_date` | date |  | Latest date |
| `validation_min_datetime` | timestamp |  | Earliest time |
| `validation_max_datetime` | timestamp |  | Latest time |
| `validation_error_msg` | jsonb |  | Message shown for invalid answers [translatable] |
| `constr_error_msg` | jsonb |  | Message shown for unanswered mandatory questions [translatable] |
| `description` | jsonb |  | Description [translatable] |
| `survey_id` | integer |  | Survey |
| `answer_score` | double precision |  | Points |
| `is_time_limited` | boolean |  | Is the time limited? |
| `time_limit` | integer |  | Time limit |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `page_id` | [`survey_question`](#survey_question) | Equals survey_question.id |
| `survey_id` | [`survey_survey`](#survey_survey) | Equals survey_survey.id |

## survey_question_answer

Answer options of the questions

> Odoo model `survey.question.answer`, added by the `survey` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `is_correct` | boolean |  | Is it the correct answer? |
| `matrix_question_id` | integer |  | Matrix question this is a row of |
| `question_id` | integer |  | Question |
| `value_image_filename` | varchar |  | Name of the image file |
| `generate_lead` | boolean |  | Should this answer create a lead? [`survey_crm` module] |
| `value` | jsonb |  | Value [translatable] |
| `answer_score` | double precision |  | Points |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `matrix_question_id` | [`survey_question`](#survey_question) | Equals survey_question.id |
| `question_id` | [`survey_question`](#survey_question) | Equals survey_question.id |

## survey_user_input

Survey participations

> Odoo model `survey.user_input`, added by the `survey` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Participant |
| `state` | varchar |  | Status (new: Not started, in_progress: In progress, done: Completed) |
| `test_entry` | boolean |  | Is it a test? |
| `scoring_percentage` | double precision |  | Score (percent) |
| `scoring_total` | numeric |  | Total score |
| `scoring_success` | boolean |  | Did they pass? |
| `nickname` | varchar |  | Nickname |
| `last_displayed_page_id` | integer |  | Last question or page seen |
| `invite_token` | varchar |  | Identifier that links attempts made with the same invitation |
| `survey_first_submitted` | boolean |  | Was the first submission made? |
| `is_session_answer` | boolean |  | Was it answered in a live session? |
| `lead_id` | integer |  | Resulting lead [`survey_crm` module] |
| `slide_id` | integer |  | Related course content [`website_slides_survey` module] |
| `slide_partner_id` | integer |  | Attendance record of the course content [`website_slides_survey` module] |
| `survey_id` | integer |  | Survey |
| `start_datetime` | timestamp |  | Start time |
| `end_datetime` | timestamp |  | End time |
| `deadline` | timestamp |  | Deadline |
| `lang_id` | integer |  | Language |
| `email` | varchar |  | Email address |
| `applicant_id` | integer |  | Applicant [`hr_recruitment_survey` module] |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `last_displayed_page_id` | [`survey_question`](#survey_question) | Equals survey_question.id |
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `slide_id` | [`slide_slide`](28-e-ogrenme.md#slide_slide) | Equals slide_slide.id |
| `slide_partner_id` | [`slide_slide_partner`](28-e-ogrenme.md#slide_slide_partner) | Equals slide_slide_partner.id |
| `survey_id` | [`survey_survey`](#survey_survey) | Equals survey_survey.id |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |

## survey_user_input_line

Survey answers

> Odoo model `survey.user_input.line`, added by the `survey` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_input_id` | integer |  | Participation |
| `skipped` | boolean |  | Was it skipped? |
| `answer_type` | varchar |  | Answer type. Values: `text_box`, `char_box`, `numerical_box`, `scale`, `date`, `datetime`, `suggestion` |
| `value_char_box` | varchar |  | Short text answer |
| `value_numerical_box` | double precision |  | Numeric answer |
| `value_scale` | integer |  | Scale answer |
| `value_date` | date |  | Date answer |
| `value_datetime` | timestamp |  | Date and time answer |
| `suggested_answer_id` | integer |  | Selected answer |
| `matrix_row_id` | integer |  | Matrix row |
| `answer_is_correct` | boolean |  | Is it correct? |
| `question_sequence` | integer |  | Position of the question |
| `survey_id` | integer |  | Survey |
| `question_id` | integer |  | Question |
| `value_text_box` | text |  | Free text answer |
| `answer_score` | double precision |  | Points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_input_id` | [`survey_user_input`](#survey_user_input) | Equals survey_user_input.id |
| `suggested_answer_id` | [`survey_question_answer`](#survey_question_answer) | Equals survey_question_answer.id |
| `matrix_row_id` | [`survey_question_answer`](#survey_question_answer) | Equals survey_question_answer.id |
| `survey_id` | [`survey_survey`](#survey_survey) | Equals survey_survey.id |
| `question_id` | [`survey_question`](#survey_question) | Equals survey_question.id |

## mailing_mailing

Mass email and SMS mailings

> Odoo model `mailing.mailing`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `state` | varchar |  | Status (draft: Draft, in_queue: In queue, sending: Sending, done: Sent) |
| `user_id` | integer |  | Responsible |
| `subject` | varchar |  | Subject |
| `mailing_type` | varchar |  | Type (mail: Email, sms: SMS) |
| `schedule_type` | varchar |  | Sending (now: Immediately, scheduled: Scheduled) |
| `sent_date` | timestamp |  | Time it was sent |
| `calendar_date` | timestamp |  | Time shown in the calendar |
| `preview` | varchar |  | Preview text |
| `use_exclusion_list` | boolean |  | Skip blacklisted addresses? |
| `ab_testing_enabled` | boolean |  | Is it an A/B test? |
| `ab_testing_pc` | integer |  | Percentage of the A/B test |
| `body_plaintext` | text |  | SMS text [`mass_mailing_sms` module] |
| `body_arch` | text |  | Content in the editor |
| `keep_archives` | boolean |  | Keep the sent emails? |
| `reply_to_mode` | varchar |  | Replies (update: To the related record, new: To the specified address) |
| `ab_testing_version_name` | varchar |  | Version name in the A/B test |
| `kpi_mail_required` | boolean |  | Send a results summary email? |
| `card_lang` | varchar |  | Language of the marketing card [`marketing_card` module] |
| `card_campaign_id` | integer |  | Marketing card campaign [`marketing_card` module] |
| `sms_force_send` | boolean |  | Send SMS without queueing? [`mass_mailing_sms` module] |
| `sms_allow_unsubscribe` | boolean |  | Include an unsubscribe link? [`mass_mailing_sms` module] |
| `lang` | varchar |  | Language |
| `email_from` | varchar |  | Sender's email address |
| `is_template` | boolean |  | Is it a template? |
| `schedule_date` | timestamp |  | Scheduled time |
| `body_html` | text |  | HTML content |
| `reply_to` | varchar |  | Reply address |
| `mailing_model_id` | integer |  | Model the recipients are taken from |
| `mailing_domain` | varchar |  | Filter that selects the recipients |
| `mail_server_id` | integer |  | Outgoing mail server |
| `sms_template_id` | integer |  | SMS template [`mass_mailing_sms` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `card_campaign_id` | [`card_campaign`](#card_campaign) | Equals card_campaign.id |
| `mailing_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | Equals ir_mail_server.id |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |

## mailing_contact

Newsletter contacts

> Odoo model `mailing.contact`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `partner_id` | integer |  | Contact or company |
| `first_name` | varchar |  | Name |
| `last_name` | varchar |  | Last name |
| `last_opened_datetime` | timestamp |  | Time of the last open |
| `last_clicked_datetime` | timestamp |  | Time of the last click |
| `last_replied_datetime` | timestamp |  | Time of the last reply |
| `phone_sanitized` | varchar |  | Phone converted to international format [`mass_mailing_sms` module] |
| `email_normalized` | varchar |  | Email address normalized for comparison |
| `company_name` | varchar |  | Company name |
| `email` | varchar |  | Email address |
| `country_id` | integer |  | Country |
| `mobile` | varchar |  | Mobile number [`mass_mailing_sms` module] |
| `properties` | jsonb |  | Values of user-defined properties |
| `message_bounce` | integer |  | Number of bounced emails |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## mailing_list

Newsletter lists

> Odoo model `mailing.list`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `is_public` | boolean |  | Show on the preferences page? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

## mailing_subscription

Newsletter list subscriptions

> Odoo model `mailing.subscription`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `contact_id` | integer |  | Contact |
| `list_id` | integer |  | List |
| `opt_out` | boolean |  | Did they opt out? |
| `opt_out_datetime` | timestamp |  | Time they opted out |
| `opt_out_reason_id` | integer |  | Reason for unsubscribing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `contact_id` | [`mailing_contact`](#mailing_contact) | Equals mailing_contact.id |
| `list_id` | [`mailing_list`](#mailing_list) | Equals mailing_list.id |
| `opt_out_reason_id` | [`mailing_subscription_optout`](#mailing_subscription_optout) | Equals mailing_subscription_optout.id |

## mailing_subscription_optout

Reasons for unsubscribing

> Odoo model `mailing.subscription.optout`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_feedback` | boolean |  | Ask for a comment? |
| `sequence` | integer |  | Sequence |

## mailing_trace

Mailing results (open, click, error)

> Odoo model `mailing.trace`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `trace_type` | varchar |  | Type (mail: Email, sms: SMS) |
| `model` | varchar |  | Model of the recipient |
| `res_id` | integer |  | Number of the recipient |
| `trace_status` | varchar |  | Status (outgoing: Outgoing, process: Processing, pending: Sent, sent: Delivered, open: Opened, reply: Replied, bounce: Bounced, error: Error, cancel: Cancelled) |
| `sent_datetime` | timestamp |  | Sent time |
| `open_datetime` | timestamp |  | Open time |
| `reply_datetime` | timestamp |  | Reply time |
| `links_click_datetime` | timestamp |  | Click time |
| `is_test_trace` | boolean |  | Is it a test mailing? |
| `mail_mail_id_int` | integer |  | Number of the email; kept even if the email is deleted |
| `sms_code` | varchar |  | Short code in the SMS link [`mass_mailing_sms` module] |
| `mail_mail_id` | integer |  | Outgoing email record |
| `email` | varchar |  | Email address |
| `mass_mailing_id` | integer |  | Mass mailing |
| `failure_type` | varchar |  | Type of the error |
| `failure_reason` | text |  | Description of the error |
| `sms_id_int` | integer |  | Number of the SMS record; kept even if the SMS is deleted [`mass_mailing_sms` module] |
| `sms_number` | varchar |  | Number the SMS was sent to [`mass_mailing_sms` module] |
| `message_id` | varchar |  | Message |
| `campaign_id` | integer |  | Marketing campaign (UTM) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_mail_id` | [`mail_mail`](21-mesajlasma.md#mail_mail) | Equals mail_mail.id |
| `mass_mailing_id` | [`mailing_mailing`](#mailing_mailing) | Equals mailing_mailing.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |

## mailing_filter

Saved recipient filters

> Odoo model `mailing.filter`, added by the `mass_mailing` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `mailing_domain` | varchar |  | Filter that selects the recipients |
| `mailing_model_id` | integer |  | Model the recipients are taken from |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mailing_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |

## card_campaign

Campaigns for cards shared on social media

> Odoo model `card.campaign`, added by the `marketing_card` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Campaign name |
| `user_id` | integer |  | Responsible |
| `card_template_id` | integer |  | Card design |
| `res_model` | varchar |  | Model the cards are generated from |
| `link_tracker_id` | integer |  | Tracked link |
| `post_suggestion` | text |  | Suggested post text |
| `preview_record_ref` | varchar |  | Record used in the preview |
| `target_url` | varchar |  | Address opened by the card |
| `reward_message` | jsonb |  | Thank-you message shown to people who share [translatable] |
| `reward_target_url` | varchar |  | Link given to people who share |
| `request_title` | jsonb |  | Request title [translatable] |
| `request_description` | jsonb |  | Request text [translatable] |
| `content_button` | varchar |  | Button text |
| `content_header` | jsonb |  | Title [translatable] |
| `content_header_dyn` | boolean |  | Take the header from the record? |
| `content_header_path` | varchar |  | Field the header is taken from |
| `content_header_color` | varchar |  | Header color |
| `content_sub_header` | jsonb |  | Subtitle [translatable] |
| `content_sub_header_dyn` | boolean |  | Take the subheader from the record? |
| `content_sub_header_path` | varchar |  | Field the subheader is taken from |
| `content_section` | jsonb |  | Section text [translatable] |
| `content_section_dyn` | boolean |  | Take the section text from the record? |
| `content_section_path` | varchar |  | Field the section text is taken from |
| `content_image1_path` | varchar |  | Field the first image is taken from |
| `content_image2_path` | varchar |  | Field the second image is taken from |
| `lang` | varchar |  | Language |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `card_template_id` | [`card_template`](#card_template) | Equals card_template.id |
| `link_tracker_id` | [`link_tracker`](06-crm.md#link_tracker) | Equals link_tracker.id |

## card_card

Cards generated for individual people

> Odoo model `card.card`, added by the `marketing_card` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `campaign_id` | integer |  | Campaign |
| `res_id` | integer |  | Number of the record the card belongs to |
| `requires_sync` | boolean |  | Does the image need to be generated again? |
| `share_status` | varchar |  | Status (shared: Shared, visited: Visited) |
| `lang` | varchar |  | Language |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `campaign_id` | [`card_campaign`](#card_campaign) | Equals card_campaign.id |

## card_template

Card designs

> Odoo model `card.template`, added by the `marketing_card` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `body` | text |  | HTML content |
| `primary_color` | varchar |  | Primary color |
| `secondary_color` | varchar |  | Secondary color |
| `primary_text_color` | varchar |  | Primary text color |
| `secondary_text_color` | varchar |  | Secondary text color |

## card_campaign_tag

Card campaign tags

> Odoo model `card.campaign.tag`, added by the `marketing_card` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |
