# Calendar

[← Home](../README.md) · [Türkçe](../../moduller/20-takvim.md) · 8 tables

| Table | Description |
|---|---|
| [`calendar_event`](#calendar_event) | Calendar records (meetings) |
| [`calendar_attendee`](#calendar_attendee) | Meeting attendees |
| [`calendar_recurrence`](#calendar_recurrence) | Meeting recurrence rules |
| [`calendar_alarm`](#calendar_alarm) | Meeting reminders |
| [`calendar_event_type`](#calendar_event_type) | Meeting tags |
| [`calendar_calendar`](#calendar_calendar) | User calendars |
| [`calendar_user`](#calendar_user) | Users of calendars and their permissions |
| [`calendar_filters`](#calendar_filters) | People followed in the calendar |

## calendar_event

Calendar records (meetings)

> Odoo model `calendar.event`, added by the `calendar` module.

> Times are in UTC. All-day records use `start_date` and `stop_date`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Subject |
| `user_id` | integer |  | Organizer |
| `start` | timestamp |  | Start time (UTC) |
| `stop` | timestamp |  | End time (UTC) |
| `allday` | boolean |  | Is it all day? |
| `start_date` | date |  | Start date (if all day) |
| `stop_date` | date |  | End date (if all day) |
| `duration` | double precision |  | Duration (hours) |
| `videocall_location` | varchar |  | Video call address |
| `videocall_channel_id` | integer |  | Channel of the call |
| `privacy` | varchar |  | Privacy (public: Public, private: Private, confidential: Only internal users, members_only: Calendar members) |
| `show_as` | varchar |  | Shown in the calendar as (free: Available, busy: Busy) |
| `is_draft` | boolean |  | Is it a draft? |
| `recurrence_id` | integer |  | Recurrence rule |
| `follow_recurrence` | boolean |  | Does it follow the recurrence? |
| `calendar_id` | integer |  | User calendar |
| `google_id` | varchar |  | Record number in Google [`google_calendar` module] |
| `need_sync` | boolean |  | Does it need to be sent to Google? [`google_calendar` module] |
| `last_google_calendar_sync_path` | varchar |  | Path of the last Google sync [`google_calendar` module] |
| `guests_readonly` | boolean |  | Prevent guests from making changes? [`google_calendar` module] |
| `microsoft_id` | varchar |  | Record number in Outlook [`microsoft_calendar` module] |
| `ms_universal_event_id` | varchar |  | Universal record number in Outlook [`microsoft_calendar` module] |
| `need_sync_m` | boolean |  | Does it need to be sent to Outlook? [`microsoft_calendar` module] |
| `microsoft_recurrence_master_id` | varchar |  | Recurrence record it belongs to in Outlook [`microsoft_calendar` module] |
| `description` | text |  | Description |
| `location` | varchar |  | Location |
| `notes` | text |  | Notes |
| `res_id` | integer |  | Number of the related record; the model field tells its table |
| `res_model_id` | integer |  | Model of the related record |
| `res_model` | varchar |  | Model name of the related record |
| `recurrency` | boolean |  | Does it repeat? |
| `opportunity_id` | integer |  | Opportunity [`crm` module] |
| `applicant_id` | integer |  | Applicant [`hr_recruitment` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `videocall_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `recurrence_id` | [`calendar_recurrence`](#calendar_recurrence) | Equals calendar_recurrence.id |
| `calendar_id` | [`calendar_calendar`](#calendar_calendar) | Equals calendar_calendar.id |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `opportunity_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | Equals hr_applicant.id |

## calendar_attendee

Meeting attendees

> Odoo model `calendar.attendee`, added by the `calendar` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `state` | varchar |  | Response (needsAction: Needs action, accepted: Accepted, declined: Declined, tentative: Tentative) |
| `common_name` | varchar |  | Attendee's name |
| `availability` | varchar |  | Availability (free: Available, busy: Busy) |
| `event_id` | integer |  | Event |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `event_id` | [`calendar_event`](#calendar_event) | Equals calendar_event.id |

## calendar_recurrence

Meeting recurrence rules

> Odoo model `calendar.recurrence`, added by the `calendar` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `base_event_id` | integer |  | First meeting |
| `rrule` | varchar |  | Recurrence rule (iCalendar format) |
| `rrule_type` | varchar |  | Frequency (daily: Daily, weekly: Weekly, monthly: Monthly, yearly: Yearly) |
| `end_type` | varchar |  | End (count: Number of repetitions, end_date: Date, forever: Forever) |
| `until` | date |  | End date |
| `event_tz` | varchar |  | Time zone |
| `mon` | boolean |  | Monday |
| `tue` | boolean |  | Tuesday |
| `wed` | boolean |  | Wednesday |
| `thu` | boolean |  | Thursday |
| `fri` | boolean |  | Friday |
| `sat` | boolean |  | Saturday |
| `sun` | boolean |  | Sunday |
| `month_by` | varchar |  | Monthly recurrence (date: Day of the month, day: Day of the week) |
| `day` | integer |  | Day of the month |
| `weekday` | varchar |  | Day of the week. Values: `MON`, `TUE`, `WED`, `THU`, `FRI`, `SAT`, `SUN` |
| `byday` | varchar |  | Week of the month (1: First, 2: Second, 3: Third, 4: Fourth, -1: Last) |
| `count` | integer |  | Number of repetitions |
| `interval` | integer |  | Repeat interval |
| `google_id` | varchar |  | Record number in Google [`google_calendar` module] |
| `need_sync` | boolean |  | Does it need to be sent to Google? [`google_calendar` module] |
| `last_google_calendar_sync_path` | varchar |  | Path of the last Google sync [`google_calendar` module] |
| `microsoft_id` | varchar |  | Record number in Outlook [`microsoft_calendar` module] |
| `ms_universal_event_id` | varchar |  | Universal record number in Outlook [`microsoft_calendar` module] |
| `need_sync_m` | boolean |  | Does it need to be sent to Outlook? [`microsoft_calendar` module] |
| `trigger_id` | integer |  | Trigger of the next reminder |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens [`google_calendar` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `base_event_id` | [`calendar_event`](#calendar_event) | Equals calendar_event.id |
| `trigger_id` | [`ir_cron_trigger`](24-sistem.md#ir_cron_trigger) | Equals ir_cron_trigger.id |

## calendar_alarm

Meeting reminders

> Odoo model `calendar.alarm`, added by the `calendar` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `alarm_type` | varchar |  | Type (notification: Notification, email: Email, sms: SMS) |
| `duration_minutes` | integer |  | Duration (minutes) |
| `notify_responsible` | boolean |  | Also send to the organizer? |
| `interval` | varchar |  | Time unit (minutes: Minutes, hours: Hours, days: Days) |
| `body` | text |  | Additional message |
| `duration` | integer |  | Duration |
| `mail_template_id` | integer |  | Email template |
| `sms_template_id` | integer |  | SMS template [`calendar_sms` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |

## calendar_event_type

Meeting tags

> Odoo model `calendar.event.type`, added by the `calendar` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## calendar_calendar

User calendars

> Odoo model `calendar.calendar`, added by the `calendar` module.

> New in 20.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `calendar_default_privacy` | varchar |  | Default privacy (public: Public, private: Private, confidential: Only internal users, members_only: Calendar members) |
| `google_id` | varchar |  | Calendar number in Google [`google_calendar` module] |
| `need_sync` | boolean |  | Does it need to be sent to Google? [`google_calendar` module] |
| `is_import_pending` | boolean |  | Is it waiting to be imported from Google? [`google_calendar` module] |

## calendar_user

Users of calendars and their permissions

> Odoo model `calendar.user`, added by the `calendar` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `user_id` | integer |  | User (responsible) |
| `is_primary` | boolean |  | Is it the primary calendar? |
| `access_role` | varchar |  | Permission (owner: Owner, writer: Can edit, reader: Can view, freeBusyReader: Can only see availability) |
| `filter_color` | integer |  | Color |
| `is_filter_active` | boolean |  | Is it shown in the list? |
| `is_filter_checked` | boolean |  | Is it selected? |
| `google_sync_enabled` | boolean |  | Is it synced with Google? [`google_calendar` module] |
| `google_sync_token` | varchar |  | Point where the Google sync left off [`google_calendar` module] |
| `calendar_id` | integer |  | Working schedule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `calendar_id` | [`calendar_calendar`](#calendar_calendar) | Equals calendar_calendar.id |

## calendar_filters

People followed in the calendar

> Odoo model `calendar.filters`, added by the `calendar` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Followed contact |
| `user_id` | integer |  | User |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
