# Messaging, Email and SMS

[← Home](../README.md) · [Türkçe](../../moduller/21-mesajlasma.md) · 55 tables

| Table | Description |
|---|---|
| [`mail_message`](#mail_message) | Messages, notes and emails |
| [`mail_tracking_value`](#mail_tracking_value) | Old and new values of fields changed on documents |
| [`mail_message_subtype`](#mail_message_subtype) | Message subtypes |
| [`mail_notification`](#mail_notification) | Delivery status of messages to recipients |
| [`mail_mail`](#mail_mail) | Outgoing emails |
| [`mail_followers`](#mail_followers) | Followers of documents |
| [`mail_activity`](#mail_activity) | Activities to do (call, meeting, reminder) |
| [`mail_activity_type`](#mail_activity_type) | Activity types |
| [`mail_activity_plan`](#mail_activity_plan) | Activity plans |
| [`mail_activity_plan_template`](#mail_activity_plan_template) | Steps of the activity plan |
| [`mail_template`](#mail_template) | Email templates |
| [`mail_scheduled_message`](#mail_scheduled_message) | Scheduled messages |
| [`mail_message_schedule`](#mail_message_schedule) | Messages with a delayed notification |
| [`mail_message_reaction`](#mail_message_reaction) | Reactions to messages |
| [`mail_message_translation`](#mail_message_translation) | Message translations |
| [`mail_message_link_preview`](#mail_message_link_preview) | Mapping between messages and link previews |
| [`mail_link_preview`](#mail_link_preview) | Link previews |
| [`mail_alias`](#mail_alias) | Email aliases (creating records from incoming email) |
| [`mail_alias_domain`](#mail_alias_domain) | Email domains |
| [`mail_blacklist`](#mail_blacklist) | Addresses excluded from mass mailing |
| [`mail_gateway_allowed`](#mail_gateway_allowed) | Senders exempt from the rate limit |
| [`mail_canned_response`](#mail_canned_response) | Canned responses |
| [`mail_guest`](#mail_guest) | Chat guests who are not logged in |
| [`mail_presence`](#mail_presence) | Online status of users |
| [`mail_poll`](#mail_poll) | Channel polls |
| [`mail_poll_option`](#mail_poll_option) | Poll options |
| [`mail_poll_vote`](#mail_poll_vote) | Votes |
| [`mail_push`](#mail_push) | Push notifications to send |
| [`mail_push_device`](#mail_push_device) | Devices that receive push notifications |
| [`fetchmail_server`](#fetchmail_server) | Incoming mail servers |
| [`discuss_channel`](#discuss_channel) | Messaging channels and chats |
| [`discuss_channel_member`](#discuss_channel_member) | Channel members |
| [`discuss_category`](#discuss_category) | Channel categories |
| [`discuss_call_history`](#discuss_call_history) | History of voice and video calls |
| [`discuss_channel_rtc_session`](#discuss_channel_rtc_session) | Participants of ongoing calls |
| [`discuss_channel_last_interest_update`](#discuss_channel_last_interest_update) | Pending channel interaction updates |
| [`res_users_settings_volumes`](#res_users_settings_volumes) | Volume settings per user in calls |
| [`bus_bus`](#bus_bus) | Queue of instant notifications to browsers |
| [`sms_sms`](#sms_sms) | SMS records |
| [`sms_template`](#sms_template) | SMS templates |
| [`sms_tracker`](#sms_tracker) | Mapping of SMS messages to notifications and mailing traces |
| [`phone_blacklist`](#phone_blacklist) | Numbers excluded from SMS sending |
| [`rating_rating`](#rating_rating) | Customer ratings |
| [`digest_digest`](#digest_digest) | Digest emails |
| [`digest_tip`](#digest_tip) | Tips in the digest emails |
| [`mail_group`](#mail_group) | Mail groups |
| [`mail_group_member`](#mail_group_member) | Mail group members |
| [`mail_group_message`](#mail_group_message) | Mail group messages |
| [`mail_group_moderation`](#mail_group_moderation) | Addresses that are always allowed or banned in the mail group |
| [`mail_ice_server`](#mail_ice_server) | Connection servers for video calls |
| [`mail_call_artifact`](#mail_call_artifact) | Call recordings and transcripts |
| [`discuss_gif_favorite`](#discuss_gif_favorite) | Favorite GIFs |
| [`discuss_voice_metadata`](#discuss_voice_metadata) | Files that are voice messages |
| [`snailmail_letter`](#snailmail_letter) | Documents sent by post |
| [`sms_twilio_number`](#sms_twilio_number) | Sender numbers in Twilio |

## mail_message

Messages, notes and emails

> Odoo model `mail.message`, added by the `mail` module.

> All correspondence under documents is here. It is linked to the document through `model` and `res_id`: for a sales order, `model = 'sale.order'`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `date` | timestamp |  | Date |
| `subject` | varchar |  | Subject |
| `body` | text |  | Content |
| `parent_id` | integer |  | Message it replies to |
| `model` | varchar |  | Model of the related record |
| `res_id` | integer |  | Number of the related record |
| `record_company_id` | integer |  | Company of the related record |
| `message_type` | varchar |  | Type (email: Incoming email, comment: Comment, email_outgoing: Outgoing email, notification: System notification, auto_comment: Automated message, out_of_office: Out-of-office reply, user_notification: User-specific notification, tracking: Change record, sms: SMS, snailmail: Post) |
| `subtype_id` | integer |  | Subtype |
| `mail_activity_type_id` | integer |  | Activity type |
| `is_internal` | boolean |  | Visible to internal users only? |
| `author_id` | integer |  | Author (contact) |
| `author_guest_id` | integer |  | Guest author |
| `message_id` | varchar |  | Technical identifier of the email |
| `pinned_at` | timestamp |  | Time it was pinned |
| `incoming_email_to` | text |  | Recipients of the incoming email |
| `incoming_email_cc` | varchar |  | CC recipients of the incoming email |
| `outgoing_email_to` | varchar |  | Additional recipients of the outgoing email |
| `record_alias_domain_id` | integer |  | Email domain of the related record |
| `reply_to_force_new` | boolean |  | Do replies open a separate record? |
| `email_add_signature` | boolean |  | Add the signature? |
| `source_template_id` | integer |  | Email template that generated the message [`mail_tracking` module] |
| `source_view_id` | integer |  | View that generated the message [`mail_tracking` module] |
| `source_sms_template_id` | integer |  | SMS template that generated the message [`mail_tracking_sms` module] |
| `source_mailing_id` | integer |  | Mass mailing that generated the message [`mail_tracking_mass_mailing` module] |
| `email_from` | varchar |  | Sender's email address |
| `reply_to` | varchar |  | Reply address |
| `mail_server_id` | integer |  | Outgoing mail server |
| `email_layout_xmlid` | varchar |  | Technical identifier of the email layout |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `record_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `subtype_id` | [`mail_message_subtype`](#mail_message_subtype) | Equals mail_message_subtype.id |
| `mail_activity_type_id` | [`mail_activity_type`](#mail_activity_type) | Equals mail_activity_type.id |
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `author_guest_id` | [`mail_guest`](#mail_guest) | Equals mail_guest.id |
| `record_alias_domain_id` | [`mail_alias_domain`](#mail_alias_domain) | Equals mail_alias_domain.id |
| `source_template_id` | [`mail_template`](#mail_template) | Equals mail_template.id |
| `source_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `source_sms_template_id` | [`sms_template`](#sms_template) | Equals sms_template.id |
| `source_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | Equals ir_mail_server.id |

## mail_tracking_value

Old and new values of fields changed on documents

> Odoo model `mail.tracking.value`, added by the `mail_tracking` module.

> Only tracked fields are recorded. Who made the change is on the related message (`mail_message_id`). In 20.0 it was moved to the separate `mail_tracking` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `field_id` | integer |  | Changed field |
| `field_info` | jsonb |  | Information about the deleted field |
| `old_value_integer` | integer |  | Old value (integer or record number) |
| `old_value_float` | double precision |  | Old value (decimal) |
| `old_value_char` | varchar |  | Old value (text or record name) |
| `old_value_text` | text |  | Old value (long text) |
| `old_value_datetime` | timestamp |  | Old value (date) |
| `new_value_integer` | integer |  | New value (integer or record number) |
| `new_value_float` | double precision |  | New value (decimal) |
| `new_value_char` | varchar |  | New value (text or record name) |
| `new_value_text` | text |  | New value (long text) |
| `new_value_datetime` | timestamp |  | New value (date) |
| `mail_message_id` | integer |  | Message record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_message_subtype

Message subtypes

> Odoo model `mail.message.subtype`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `internal` | boolean |  | For internal users only? |
| `hidden` | boolean |  | Hidden in the follower settings? |
| `res_model` | varchar |  | Model it applies to |
| `track_recipients` | boolean |  | Show recipients in the message? |
| `description` | jsonb |  | Description [translatable] |
| `parent_id` | integer |  | Parent record |
| `relation_field` | varchar |  | Name of the field on the other model |
| `default` | boolean |  | Is it the default? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`mail_message_subtype`](#mail_message_subtype) | Equals mail_message_subtype.id |

## mail_notification

Delivery status of messages to recipients

> Odoo model `mail.notification`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_partner_id` | integer |  | Recipient |
| `mail_email_address` | varchar |  | Recipient's email address |
| `notification_type` | varchar |  | Delivery channel. Values: `inbox`, `email`, `sms`, `snail` |
| `notification_status` | varchar |  | Status (ready: Ready to send, process: Processing, pending: Sent, sent: Delivered, bounce: Bounced, exception: Error, canceled: Cancelled) |
| `is_read` | boolean |  | Was it read? |
| `read_date` | timestamp |  | Time it was read |
| `letter_id` | integer |  | Post (letter) record [`snailmail` module] |
| `author_id` | integer |  | Author |
| `mail_message_id` | integer |  | Message record |
| `mail_mail_id` | integer |  | Outgoing email record |
| `failure_type` | varchar |  | Type of the error |
| `failure_reason` | text |  | Description of the error |
| `sms_id_int` | integer |  | Number of the SMS record; kept even if the SMS is deleted [`sms` module] |
| `sms_number` | varchar |  | Number the SMS was sent to [`sms` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `letter_id` | [`snailmail_letter`](#snailmail_letter) | Equals snailmail_letter.id |
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `mail_mail_id` | [`mail_mail`](#mail_mail) | Equals mail_mail.id |

## mail_mail

Outgoing emails

> Odoo model `mail.mail`, added by the `mail` module.

> Sent emails are usually deleted (`auto_delete`); see `mail_message` for the history.

> Odoo also shows `mail.message` fields on this model, but they are stored in `mail_message`, linked through `mail_message_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `state` | varchar |  | Status (outgoing: Outgoing, sent: Sent, received: Received, exception: Delivery failed, cancel: Cancelled) |
| `mail_message_id` | integer |  | Message record |
| `headers` | text |  | Email headers |
| `references` | text |  | Identifiers of related emails |
| `is_notification` | boolean |  | Is it a notification email? |
| `fetchmail_server_id` | integer |  | Incoming mail server |
| `body_html` | text |  | HTML content |
| `email_to` | text |  | Recipient addresses |
| `failure_type` | varchar |  | Type of the error. Values: `unknown`, `mail_spam`, `mail_email_invalid`, `mail_email_missing`, `mail_from_invalid`, `mail_from_missing`, `mail_smtp`, `mail_bl`, `mail_optout`, `mail_dup` |
| `failure_reason` | text |  | Description of the error |
| `auto_delete` | boolean |  | Delete after sending? |
| `scheduled_date` | timestamp |  | Scheduled time |
| `mailing_id` | integer |  | Mass mailing [`mass_mailing` module] |
| `email_cc` | varchar |  | CC recipients |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `fetchmail_server_id` | [`fetchmail_server`](#fetchmail_server) | Equals fetchmail_server.id |
| `mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |

## mail_followers

Followers of documents

> Odoo model `mail.followers`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Follower |
| `res_model` | varchar |  | Model of the document |
| `res_id` | integer |  | Number of the document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_activity

Activities to do (call, meeting, reminder)

> Odoo model `mail.activity`, added by the `mail` module.

> Completed activities are archived (`active = false`).

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User assigned to it |
| `summary` | varchar |  | Summary |
| `date_deadline` | date |  | Deadline |
| `date_done` | date |  | Completion date |
| `role_id` | integer |  | Role assigned to it |
| `automated` | boolean |  | Was it created automatically? |
| `calendar_event_id` | integer |  | Calendar record [`calendar` module] |
| `activity_template_id` | integer |  | Its source in the plan |
| `user_tz` | varchar |  | Time zone of the responsible user |
| `request_partner_id` | integer |  | Person who made the request (e.g. someone who wants to join a course) [`website_slides` module] |
| `res_model_id` | integer |  | Model of the related record |
| `res_model` | varchar |  | Model name of the related record |
| `res_id` | integer |  | Number of the related record; the model field tells its table |
| `res_name` | varchar |  | Name of the related record |
| `phone` | varchar |  | Phone |
| `note` | text |  | Note |
| `feedback` | text |  | Feedback |
| `technical_usage` | varchar |  | Technical usage type. Values: `none`, `hr_expiring_contract`, `hr_expiring_work_permit` |
| `activity_type_id` | integer |  | Activity type |
| `activity_plan_id` | integer |  | Activity plan |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | Equals res_role.id |
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | Equals calendar_event.id |
| `activity_template_id` | [`mail_activity_plan_template`](#mail_activity_plan_template) | Equals mail_activity_plan_template.id |
| `request_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `activity_type_id` | [`mail_activity_type`](#mail_activity_type) | Equals mail_activity_type.id |
| `activity_plan_id` | [`mail_activity_plan`](#mail_activity_plan) | Equals mail_activity_plan.id |

## mail_activity_type

Activity types

> Odoo model `mail.activity.type`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `category` | varchar |  | Special behavior (default: None, upload_file: Upload a document, phonecall: Phone call, meeting: Meeting) |
| `delay_unit` | varchar |  | Unit of the delay (days: Days, weeks: Weeks, months: Months) |
| `suggested_next_type_id` | integer |  | Type suggested next |
| `default_user_id` | integer |  | Default responsible user |
| `default_note` | jsonb |  | Default note [translatable] |
| `decoration_type` | varchar |  | Decoration type (warning: Warning, danger: Error) |
| `default_role_id` | integer |  | Default role |
| `kpi_provider_visibility` | varchar |  | On the KPI dashboard (none: Do not show, own: Own activities, all: All activities) |
| `summary` | jsonb |  | Summary [translatable] |
| `delay_count` | integer |  | Duration |
| `delay_from` | varchar |  | Moment the delay starts from. Values: `current_date`, `previous_activity` |
| `icon` | varchar |  | Symbol |
| `res_model` | varchar |  | Model name of the related record |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `suggested_next_type_id` | [`mail_activity_type`](#mail_activity_type) | Equals mail_activity_type.id |
| `default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `default_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | Equals res_role.id |

## mail_activity_plan

Activity plans

> Odoo model `mail.activity.plan`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `res_model_id` | integer |  | Model of the related record |
| `res_model` | varchar |  | Model name of the related record |
| `department_id` | integer |  | Department [`hr` module] |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mail_activity_plan_template

Steps of the activity plan

> Odoo model `mail.activity.plan.template`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `responsible_type` | varchar |  | Responsible (on_demand: Asked at launch, other: Specific user, role: Role, manager: Manager, employee: Employee) |
| `plan_id` | integer |  | Plan |
| `delay_count` | integer |  | Duration |
| `delay_unit` | varchar |  | Unit of the delay. Values: `days`, `weeks`, `months` |
| `delay_from` | varchar |  | Moment the delay starts from. Values: `before_plan_date`, `after_plan_date` |
| `summary` | varchar |  | Summary |
| `responsible_id` | integer |  | Responsible |
| `role_id` | integer |  | Role |
| `note` | text |  | Note |
| `sequence` | integer |  | Sequence |
| `activity_type_id` | integer |  | Activity type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `plan_id` | [`mail_activity_plan`](#mail_activity_plan) | Equals mail_activity_plan.id |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | Equals res_role.id |
| `activity_type_id` | [`mail_activity_type`](#mail_activity_type) | Equals mail_activity_type.id |

## mail_template

Email templates

> Odoo model `mail.template`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Template name [translatable] |
| `user_id` | integer |  | User (responsible) |
| `model_id` | integer |  | Model it applies to |
| `use_default_to` | boolean |  | Use the default recipients? |
| `partner_to` | varchar |  | Recipient contacts |
| `ref_ir_act_window` | integer |  | Sidebar action |
| `scheduled_date` | varchar |  | Expression for the sending time |
| `partner_cc` | varchar |  | CC recipient contacts |
| `email_layout_force_header` | boolean |  | Always add the header? |
| `email_layout_force_footer` | boolean |  | Always add the footer? |
| `template_fs` | varchar |  | File the template is reset from |
| `lang` | varchar |  | Language |
| `description` | jsonb |  | Description [translatable] |
| `model` | varchar |  | Technical name of the model (e.g. sale.order) |
| `subject` | jsonb |  | Subject [translatable] |
| `email_from` | varchar |  | Sender's email address |
| `email_to` | varchar |  | Recipient addresses |
| `reply_to` | varchar |  | Reply address |
| `body_html` | jsonb |  | HTML content [translatable] |
| `email_layout_xmlid` | varchar |  | Technical identifier of the email layout |
| `mail_server_id` | integer |  | Outgoing mail server |
| `auto_delete` | boolean |  | Delete after sending? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `email_cc` | varchar |  | CC recipients |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `ref_ir_act_window` | [`ir_act_window`](24-sistem.md#ir_act_window) | Equals ir_act_window.id |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | Equals ir_mail_server.id |

## mail_scheduled_message

Scheduled messages

> Odoo model `mail.scheduled.message`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `is_note` | boolean |  | Is it a note? |
| `composition_comment_option` | varchar |  | Mode (reply_all: Reply to all, forward: Forward) |
| `model` | varchar |  | Model of the document |
| `send_context` | jsonb |  | Extra information used when sending |
| `send_method` | varchar |  | Sending channel (email: Email, sms: SMS) [`sms` module] |
| `subject` | varchar |  | Subject |
| `body` | text |  | Content |
| `scheduled_date` | timestamp |  | Scheduled time |
| `res_id` | integer |  | Number of the related record; the model field tells its table |
| `author_id` | integer |  | Author |
| `notification_parameters` | text |  | Notification settings |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## mail_message_schedule

Messages with a delayed notification

> Odoo model `mail.message.schedule`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `scheduled_datetime` | timestamp |  | Sending time |
| `mail_message_id` | integer |  | Message record |
| `notification_parameters` | text |  | Notification settings |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_message_reaction

Reactions to messages

> Odoo model `mail.message.reaction`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Person who reacted |
| `content` | varchar |  | Reaction symbol |
| `guest_id` | integer |  | Guest user |
| `message_id` | integer |  | Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `guest_id` | [`mail_guest`](#mail_guest) | Equals mail_guest.id |
| `message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_message_translation

Message translations

> Odoo model `mail.message.translation`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `source_lang` | varchar |  | Source language |
| `target_lang` | varchar |  | Target language |
| `body` | text |  | Content |
| `message_id` | integer |  | Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_message_link_preview

Mapping between messages and link previews

> Odoo model `mail.message.link.preview`, added by the `mail` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `link_preview_id` | integer |  | Preview |
| `is_hidden` | boolean |  | Is it hidden? |
| `message_id` | integer |  | Message |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `link_preview_id` | [`mail_link_preview`](#mail_link_preview) | Equals mail_link_preview.id |
| `message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_link_preview

Link previews

> Odoo model `mail.link.preview`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `source_url` | varchar |  | Address |
| `og_title` | varchar |  | Title |
| `og_description` | text |  | Description |
| `og_image` | varchar |  | Image address |
| `og_type` | varchar |  | Content type |
| `og_site_name` | varchar |  | Website name |
| `og_mimetype` | varchar |  | File type of the content |
| `image_mimetype` | varchar |  | File type of the image |

## mail_alias

Email aliases (creating records from incoming email)

> Odoo model `mail.alias`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `alias_name` | varchar |  | Alias (left of the @ sign) |
| `alias_full_name` | varchar |  | Full email address |
| `alias_model_id` | integer |  | Model of the record to create |
| `alias_defaults` | text |  | Default values of the created record |
| `alias_force_thread_id` | integer |  | Record the messages are added to |
| `alias_parent_model_id` | integer |  | Owner model |
| `alias_parent_thread_id` | integer |  | Owner record |
| `alias_contact` | varchar |  | Who can write to it? (everyone: Everyone, partners: Registered contacts, followers: Followers, employees: Internal users) |
| `alias_status` | varchar |  | Status (not_tested: Not tested, valid: Valid, invalid: Invalid) |
| `alias_incoming_local` | boolean |  | Match only the part left of the @ sign? |
| `alias_bounced_content` | jsonb |  | Reply sent to rejected emails [translatable] |
| `alias_domain_id` | integer |  | Email domain |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `alias_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `alias_parent_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `alias_domain_id` | [`mail_alias_domain`](#mail_alias_domain) | Equals mail_alias_domain.id |

## mail_alias_domain

Email domains

> Odoo model `mail.alias.domain`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the domain or field |
| `bounce_alias` | varchar |  | Address for bounced emails |
| `catchall_alias` | varchar |  | Address where replies are collected |
| `default_from` | varchar |  | Default sender |
| `sequence` | integer |  | Sequence |

## mail_blacklist

Addresses excluded from mass mailing

> Odoo model `mail.blacklist`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `email` | varchar |  | Email address |
| `opt_out_reason_id` | integer |  | Reason for unsubscribing [`mass_mailing` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `opt_out_reason_id` | [`mailing_subscription_optout`](23-anket-bulten.md#mailing_subscription_optout) | Equals mailing_subscription_optout.id |

## mail_gateway_allowed

Senders exempt from the rate limit

> Odoo model `mail.gateway.allowed`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `email` | varchar |  | Email address |
| `email_normalized` | varchar |  | Email address normalized for comparison |

## mail_canned_response

Canned responses

> Odoo model `mail.canned.response`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `source` | varchar |  | Shortcut |
| `substitution` | text |  | Text that replaces it |
| `last_used` | timestamp |  | Time it was last used |
| `is_shared` | boolean |  | Is it shared? |

## mail_guest

Chat guests who are not logged in

> Odoo model `mail.guest`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `country_id` | integer |  | Country |
| `email` | varchar |  | Email address |
| `lang` | varchar |  | Language |
| `timezone` | varchar |  | Time zone |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## mail_presence

Online status of users

> Odoo model `mail.presence`, added by the `mail` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `status` | varchar |  | Status (online: Online, away: Away, offline: Offline) |
| `last_poll` | timestamp |  | Time of the last connection |
| `last_presence` | timestamp |  | Time of the last activity |
| `guest_id` | integer |  | Guest user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `guest_id` | [`mail_guest`](#mail_guest) | Equals mail_guest.id |

## mail_poll

Channel polls

> Odoo model `mail.poll`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `poll_question` | varchar |  | Question |
| `allow_multiple_options` | boolean |  | Are multiple choices allowed? |
| `poll_end_dt` | timestamp |  | End time |
| `start_message_id` | integer |  | Message of the poll |
| `end_message_id` | integer |  | Message of the poll result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `start_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `end_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_poll_option

Poll options

> Odoo model `mail.poll.option`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `option_label` | varchar |  | Option |
| `poll_id` | integer |  | Poll |
| `option_emoji` | varchar |  | Emoji of the option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `poll_id` | [`mail_poll`](#mail_poll) | Equals mail_poll.id |

## mail_poll_vote

Votes

> Odoo model `mail.poll.vote`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `option_id` | integer |  | Option |
| `guest_id` | integer |  | Guest user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `option_id` | [`mail_poll_option`](#mail_poll_option) | Equals mail_poll_option.id |
| `guest_id` | [`mail_guest`](#mail_guest) | Equals mail_guest.id |

## mail_push

Push notifications to send

> Odoo model `mail.push`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_push_device_id` | integer |  | Device |
| `payload` | text |  | Data to process |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_push_device_id` | [`mail_push_device`](#mail_push_device) | Equals mail_push_device.id |

## mail_push_device

Devices that receive push notifications

> Odoo model `mail.push.device`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | User's contact record |
| `endpoint` | varchar |  | Notification address |
| `keys` | varchar |  | Encryption keys of the browser |
| `expiration_time` | timestamp |  | End of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## fetchmail_server

Incoming mail servers

> Odoo model `fetchmail.server`, added by the `mail` module.

> Contains a password; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `date` | timestamp |  | Last fetch time |
| `state` | varchar |  | Status (draft: Not confirmed, done: Confirmed) |
| `server` | varchar |  | Server address |
| `port` | integer |  | Port |
| `server_type` | varchar |  | Type. Values: `imap`, `pop`, `local`, `gmail`, `outlook` |
| `user` | varchar |  | Username |
| `object_id` | integer |  | Record to create from incoming emails |
| `is_ssl` | boolean |  | Use SSL/TLS? |
| `attach` | boolean |  | Keep attachments? |
| `original` | boolean |  | Keep the original email? |
| `error_date` | timestamp |  | Time of the last error |
| `error_message` | text |  | Last error |
| `google_gmail_refresh_token` | varchar |  | Gmail refresh token (secret) [`google_gmail` module] |
| `google_gmail_access_token` | varchar |  | Gmail access token (secret) [`google_gmail` module] |
| `google_gmail_access_token_expiration` | integer |  | Expiry of the Gmail token (Unix time) [`google_gmail` module] |
| `microsoft_outlook_refresh_token` | varchar |  | Outlook refresh token (secret) [`microsoft_outlook` module] |
| `microsoft_outlook_access_token` | varchar |  | Outlook access token (secret) [`microsoft_outlook` module] |
| `microsoft_outlook_access_token_expiration` | integer |  | Expiry of the Outlook token (Unix time) [`microsoft_outlook` module] |
| `configuration` | text |  | Sample configuration for a local server |
| `script` | varchar |  | Script that forwards emails on a local server |
| `password` | varchar |  | Password (do not include in reports) |
| `priority` | integer |  | Priority |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `object_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |

## discuss_channel

Messaging channels and chats

> Odoo model `discuss.channel`, added by the `mail` module.

> The messages of the channel are in `mail_message` with `model = 'discuss.channel'`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Channel name |
| `channel_type` | varchar |  | Type (chat: Chat, channel: Channel, group: Group chat, livechat: Live chat) |
| `description` | text |  | Description |
| `is_readonly` | boolean |  | Is it read-only? |
| `parent_channel_id` | integer |  | Parent channel |
| `from_message_id` | integer |  | Message the channel was created from |
| `group_public_id` | integer |  | Access group allowed in |
| `default_display_mode` | varchar |  | Opening view (video_full_screen: Full screen video) |
| `discuss_category_id` | integer |  | Channel category |
| `member_indices` | varchar |  | Members shown in the combined image |
| `sfu_channel_uuid` | varchar |  | Channel identifier on the video call server |
| `sfu_server_url` | varchar |  | Address of the video call server |
| `livechat_lang_id` | integer |  | Language of the live chat visitor [`im_livechat` module] |
| `livechat_end_dt` | timestamp |  | End of the live chat session; empty if still ongoing [`im_livechat` module] |
| `livechat_channel_id` | integer |  | Live chat channel [`im_livechat` module] |
| `livechat_agent_requesting_help_history` | integer |  | Agent asking for help [`im_livechat` module] |
| `livechat_agent_providing_help_history` | integer |  | Agent providing help [`im_livechat` module] |
| `livechat_note` | text |  | Live chat note [`im_livechat` module] |
| `livechat_status` | varchar |  | Live chat status. Values: `in_progress`, `need_help` [`im_livechat` module] |
| `livechat_looking_for_help_since_dt` | timestamp |  | Time help was requested [`im_livechat` module] |
| `livechat_outcome` | varchar |  | Outcome of the session (no_answer: Not answered, no_agent: No agent available, no_failure: Successful, escalated: Escalated) [`im_livechat` module] |
| `livechat_start_hour` | double precision |  | Hour the session started [`im_livechat` module] |
| `livechat_week_day` | varchar |  | Day of the session (0: Monday, 1: Tuesday, 2: Wednesday, 3: Thursday, 4: Friday, 5: Saturday, 6: Sunday) [`im_livechat` module] |
| `chatbot_current_step_id` | integer |  | Current step of the chatbot [`im_livechat` module] |
| `livechat_failure` | varchar |  | Failure reason (no_answer: Not answered, no_agent: No agent available, no_failure: No failure) [`im_livechat` module] |
| `livechat_is_escalated` | boolean |  | Was it escalated to another agent? [`im_livechat` module] |
| `livechat_rating` | varchar |  | Visitor's rating (1: Dissatisfied, 3: Neutral, 5: Satisfied) [`im_livechat` module] |
| `has_crm_lead` | boolean |  | Was a lead created? [`crm_livechat` module] |
| `is_pending_chat_request` | boolean |  | Is it a chat started by the agent that the visitor has not answered yet? [`website_livechat` module] |
| `livechat_visitor_id` | integer |  | Website visitor [`website_livechat` module] |
| `last_interest_dt` | timestamp |  | Time of the last interaction |
| `uuid` | varchar | 50 | Unique identifier |
| `country_id` | integer |  | Country [`im_livechat` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_channel_id` | [`discuss_channel`](#discuss_channel) | Equals discuss_channel.id |
| `from_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `group_public_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `discuss_category_id` | [`discuss_category`](#discuss_category) | Equals discuss_category.id |
| `livechat_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `livechat_channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | Equals im_livechat_channel.id |
| `livechat_agent_requesting_help_history` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | Equals im_livechat_channel_member_history.id |
| `livechat_agent_providing_help_history` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | Equals im_livechat_channel_member_history.id |
| `chatbot_current_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | Equals chatbot_script_step.id |
| `livechat_visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | Equals website_visitor.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## discuss_channel_member

Channel members

> Odoo model `discuss.channel.member`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Member |
| `channel_role` | varchar |  | Role (owner: Owner, admin: Administrator) |
| `seen_message_id` | integer |  | Last message seen |
| `last_seen_dt` | timestamp |  | Time last seen |
| `mute_until_dt` | timestamp |  | Muted until |
| `unpin_dt` | timestamp |  | Time it was removed from the list |
| `custom_notifications` | varchar |  | Notifications (all: All messages, mentions: Mentions only, no_notif: Nothing) |
| `new_message_separator` | integer |  | Number of the first message below the new messages line |
| `invitation_sent_dt` | timestamp |  | Time the invitation was sent |
| `rtc_inviting_session_id` | integer |  | Session that invited the member to the call |
| `guest_id` | integer |  | Guest user |
| `channel_id` | integer |  | Messaging channel |
| `is_favorite` | boolean |  | Is it a favorite? |
| `last_interest_dt` | timestamp |  | Time of the last interaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `seen_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `rtc_inviting_session_id` | [`discuss_channel_rtc_session`](#discuss_channel_rtc_session) | Equals discuss_channel_rtc_session.id |
| `guest_id` | [`mail_guest`](#mail_guest) | Equals mail_guest.id |
| `channel_id` | [`discuss_channel`](#discuss_channel) | Equals discuss_channel.id |

## discuss_category

Channel categories

> Odoo model `discuss.category`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `sequence` | integer |  | Sequence |

## discuss_call_history

History of voice and video calls

> Odoo model `discuss.call.history`, added by the `mail` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `start_dt` | timestamp |  | Start time |
| `end_dt` | timestamp |  | End time |
| `start_call_message_id` | integer |  | Message of the call |
| `channel_id` | integer |  | Messaging channel |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `start_call_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `channel_id` | [`discuss_channel`](#discuss_channel) | Equals discuss_channel.id |

## discuss_channel_rtc_session

Participants of ongoing calls

> Odoo model `discuss.channel.rtc.session`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `channel_member_id` | integer |  | Channel member |
| `is_camera_on` | boolean |  | Is the camera on? |
| `is_muted` | boolean |  | Is the microphone muted? |
| `is_screen_sharing_on` | boolean |  | Is the screen being shared? |
| `is_deaf` | boolean |  | Is the incoming sound off? |
| `channel_id` | integer |  | Messaging channel |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `channel_member_id` | [`discuss_channel_member`](#discuss_channel_member) | Equals discuss_channel_member.id |
| `channel_id` | [`discuss_channel`](#discuss_channel) | Equals discuss_channel.id |

## discuss_channel_last_interest_update

Pending channel interaction updates

> Odoo model `discuss.channel.last.interest.update`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Messaging channel |
| `last_interest_dt` | timestamp |  | Time of the last interaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`discuss_channel`](#discuss_channel) | Equals discuss_channel.id |

## res_users_settings_volumes

Volume settings per user in calls

> Odoo model `res.users.settings.volumes`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Person whose volume is set |
| `user_setting_id` | integer |  | User setting |
| `volume` | double precision |  | Volume level |
| `guest_id` | integer |  | Guest user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_setting_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | Equals res_users_settings.id |
| `guest_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## bus_bus

Queue of instant notifications to browsers

> Odoo model `bus.bus`, added by the `bus` module.

> Deleted automatically after a short time.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel` | varchar |  | Channel |
| `message` | varchar |  | Message |

## sms_sms

SMS records

> Odoo model `sms.sms`, added by the `sms` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `number` | varchar |  | Phone number |
| `partner_id` | integer |  | Contact or company |
| `state` | varchar |  | Status (outgoing: Outgoing, process: Processing, pending: Sent, sent: Delivered, error: Error, canceled: Cancelled) |
| `body` | text |  | Message text |
| `to_delete` | boolean |  | Will it be deleted? |
| `sms_type` | varchar |  | Type (marketing: Marketing, alert: Alert) |
| `record_company_id` | integer |  | Sender company [`sms_twilio` module] |
| `uuid` | varchar |  | Unique identifier |
| `mail_message_id` | integer |  | Message record |
| `failure_type` | varchar |  | Type of the error |
| `mailing_id` | integer |  | Mass mailing [`mass_mailing_sms` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `record_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |
| `mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |

## sms_template

SMS templates

> Odoo model `sms.template`, added by the `sms` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sidebar_action_id` | integer |  | Sidebar action |
| `template_fs` | varchar |  | File the template is reset from |
| `lang` | varchar |  | Language |
| `model_id` | integer |  | Model record |
| `model` | varchar |  | Technical name of the model (e.g. sale.order) |
| `body` | jsonb |  | Content [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sidebar_action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | Equals ir_act_window.id |
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |

## sms_tracker

Mapping of SMS messages to notifications and mailing traces

> Odoo model `sms.tracker`, added by the `sms` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sms_uuid` | varchar |  | SMS identifier |
| `mail_notification_id` | integer |  | Notification |
| `sms_twilio_sid` | varchar |  | Message number in Twilio [`sms_twilio` module] |
| `mailing_trace_id` | integer |  | Mailing trace [`mass_mailing_sms` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_notification_id` | [`mail_notification`](#mail_notification) | Equals mail_notification.id |
| `mailing_trace_id` | [`mailing_trace`](23-anket-bulten.md#mailing_trace) | Equals mailing_trace.id |

## phone_blacklist

Numbers excluded from SMS sending

> Odoo model `phone.blacklist`, added by the `phone_validation` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `number` | varchar |  | Phone number |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## rating_rating

Customer ratings

> Odoo model `rating.rating`, added by the `rating` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Person who gave the rating |
| `rating` | double precision |  | Points |
| `rating_text` | varchar |  | Meaning of the rating |
| `res_id` | integer |  | Number of the rated record |
| `rated_partner_id` | integer |  | Rated person |
| `parent_res_model` | varchar |  | Model of the parent record |
| `parent_res_id` | integer |  | Number of the parent record |
| `consumed` | boolean |  | Was a rating given? |
| `rated_on` | timestamp |  | Rating time |
| `publisher_comment` | text |  | Company's reply [`portal_rating` module] |
| `parent_res_name` | varchar |  | Name of the parent record |
| `parent_res_model_id` | integer |  | Model record of the parent record |
| `publisher_id` | integer |  | Author of the reply [`portal_rating` module] |
| `publisher_datetime` | timestamp |  | Time the reply was written [`portal_rating` module] |
| `res_name` | varchar |  | Name of the related record |
| `res_model_id` | integer |  | Model of the related record |
| `res_model` | varchar |  | Model name of the related record |
| `feedback` | text |  | Feedback |
| `is_internal` | boolean |  | Visible to internal users only? |
| `message_id` | integer |  | Message |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `rated_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `parent_res_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `publisher_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## digest_digest

Digest emails

> Odoo model `digest.digest`, added by the `digest` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `state` | varchar |  | Status (activated: On, deactivated: Off) |
| `periodicity` | varchar |  | Frequency (daily: Daily, weekly: Weekly, monthly: Monthly, quarterly: Quarterly) |
| `next_run_date` | date |  | Next sending date |
| `kpi_res_users_connected` | boolean |  | Show the number of connected users? |
| `kpi_mail_message_total` | boolean |  | Show the number of messages? |
| `kpi_account_total_revenue` | boolean |  | Show revenue? [`account` module] |
| `kpi_all_sale_total` | boolean |  | Show total sales? [`sale_management` module] |
| `kpi_crm_lead_created` | boolean |  | Show the number of new leads? [`crm` module] |
| `kpi_crm_opportunities_won` | boolean |  | Show opportunities won? [`crm` module] |
| `kpi_nbr_of_registrations` | boolean |  | Show event registrations? [`event` module] |
| `kpi_livechat_rating` | boolean |  | Show live chat satisfaction? [`im_livechat` module] |
| `kpi_livechat_conversations` | boolean |  | Show the number of live chat sessions? [`im_livechat` module] |
| `kpi_livechat_response` | boolean |  | Show the live chat response time? [`im_livechat` module] |
| `kpi_project_task_opened` | boolean |  | Show open tasks? [`project` module] |
| `kpi_stock_delivery_count` | boolean |  | Show the number of deliveries? [`stock` module] |
| `kpi_stock_receipt_count` | boolean |  | Show the number of receipts? [`stock` module] |
| `kpi_nbr_of_answers` | boolean |  | Show the number of survey participants? [`survey` module] |
| `kpi_nbr_of_certified_participants` | boolean |  | Show the number of people certified? [`survey` module] |
| `kpi_website_visitor_count` | boolean |  | Show the number of website visitors? [`website` module] |
| `kpi_website_track_count` | boolean |  | Show the number of tracked pages? [`website` module] |
| `kpi_hr_recruitment_new_colleagues` | boolean |  | Show the number of new employees? [`hr_recruitment` module] |
| `kpi_pos_total` | boolean |  | Show POS sales? [`point_of_sale` module] |
| `kpi_nbr_of_certified_attendees` | boolean |  | Show the number of people certified in courses? [`website_slides` module] |
| `kpi_nbr_of_new_attendees` | boolean |  | Show the number of new course attendees? [`website_slides` module] |
| `kpi_website_sale_total` | boolean |  | Show shop sales? [`website_sale` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## digest_tip

Tips in the digest emails

> Odoo model `digest.tip`, added by the `digest` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `tip_description` | jsonb |  | Tip [translatable] |
| `group_id` | integer |  | Access group |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## mail_group

Mail groups

> Odoo model `mail.group`, added by the `mail_group` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Group name [translatable] |
| `is_closed` | boolean |  | Is it closed? |
| `moderation` | boolean |  | Are messages moderated? |
| `moderation_notify` | boolean |  | Send a notification to authors awaiting approval? |
| `moderation_notify_msg` | text |  | Text of the moderation notification |
| `moderation_guidelines` | boolean |  | Send the guidelines to new members? |
| `moderation_guidelines_msg` | text |  | Text of the guidelines |
| `access_mode` | varchar |  | Who can see it? (public: Everyone, members: Members, groups: Selected access group) |
| `access_group_id` | integer |  | Access group allowed in |
| `alias_id` | integer |  | Linked email alias |
| `description` | text |  | Description |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `access_group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `alias_id` | [`mail_alias`](#mail_alias) | Equals mail_alias.id |

## mail_group_member

Mail group members

> Odoo model `mail.group.member`, added by the `mail_group` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Member's contact record |
| `mail_group_id` | integer |  | Mail group |
| `email` | varchar |  | Email address |
| `email_normalized` | varchar |  | Email address normalized for comparison |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `mail_group_id` | [`mail_group`](#mail_group) | Equals mail_group.id |

## mail_group_message

Mail group messages

> Odoo model `mail.group.message`, added by the `mail_group` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_group_id` | integer |  | Mail group |
| `email_from_normalized` | varchar |  | Normalized address of the sender |
| `group_message_parent_id` | integer |  | Message it replies to |
| `moderation_status` | varchar |  | Status (pending_moderation: Pending approval, accepted: Accepted, rejected: Rejected) |
| `moderator_id` | integer |  | Approver |
| `mail_message_id` | integer |  | Message record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_group_id` | [`mail_group`](#mail_group) | Equals mail_group.id |
| `group_message_parent_id` | [`mail_group_message`](#mail_group_message) | Equals mail_group_message.id |
| `moderator_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `mail_message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## mail_group_moderation

Addresses that are always allowed or banned in the mail group

> Odoo model `mail.group.moderation`, added by the `mail_group` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_group_id` | integer |  | Mail group |
| `status` | varchar |  | Rule (allow: Allow, ban: Ban) |
| `email` | varchar |  | Email address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_group_id` | [`mail_group`](#mail_group) | Equals mail_group.id |

## mail_ice_server

Connection servers for video calls

> Odoo model `mail.ice.server`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `server_type` | varchar |  | Type (stun: STUN, turn: TURN) |
| `uri` | varchar |  | Address |
| `username` | varchar |  | Username |
| `credential` | varchar |  | Password (do not query) |

## mail_call_artifact

Call recordings and transcripts

> Odoo model `mail.call.artifact`, added by the `mail` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_call_history_id` | integer |  | Conversation |
| `recording_started_by_id` | integer |  | Person who started the recording |
| `recording_upload_pending` | boolean |  | Is the recording waiting to be uploaded? |
| `start_ms` | integer |  | Start of the segment (milliseconds) |
| `end_ms` | integer |  | End of the segment (milliseconds) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_call_history_id` | [`discuss_call_history`](#discuss_call_history) | Equals discuss_call_history.id |
| `recording_started_by_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## discuss_gif_favorite

Favorite GIFs

> Odoo model `discuss.gif.favorite`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tenor_gif_id` | varchar |  | Number of the GIF in Tenor |

## discuss_voice_metadata

Files that are voice messages

> Odoo model `discuss.voice.metadata`, added by the `mail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `attachment_id` | integer |  | File |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## snailmail_letter

Documents sent by post

> Odoo model `snailmail.letter`, added by the `snailmail` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Recipient |
| `state` | varchar |  | Status (pending: Outgoing, process: Processing, sent: Sent, error: Error, canceled: Cancelled) |
| `user_id` | integer |  | User (responsible) |
| `model` | varchar |  | Model of the document |
| `res_id` | integer |  | Number of the document |
| `report_template` | integer |  | Printed report |
| `attachment_id` | integer |  | File |
| `cover` | boolean |  | Does it have a cover page? |
| `duplex` | boolean |  | Is it printed on both sides? |
| `color` | boolean |  | Is it in color? |
| `error_code` | varchar |  | Error code |
| `info_msg` | text |  | Information message |
| `letter_uid` | varchar |  | Number at the postal service |
| `street` | varchar |  | Address |
| `street2` | varchar |  | Address 2 |
| `zip` | varchar |  | ZIP code |
| `city` | varchar |  | City or district |
| `state_id` | integer |  | State / province |
| `country_id` | integer |  | Country |
| `company_id` | integer |  | Company |
| `message_id` | integer |  | Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `report_template` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `message_id` | [`mail_message`](#mail_message) | Equals mail_message.id |

## sms_twilio_number

Sender numbers in Twilio

> Odoo model `sms.twilio.number`, added by the `sms_twilio` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `number` | varchar |  | Phone number |
| `country_id` | integer |  | Country |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
