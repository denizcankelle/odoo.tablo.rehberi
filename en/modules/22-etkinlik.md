# Event

[← Home](../README.md) · [Türkçe](../../moduller/22-etkinlik.md) · 34 tables

| Table | Description |
|---|---|
| [`event_event`](#event_event) | Events |
| [`event_registration`](#event_registration) | Event attendees |
| [`event_event_ticket`](#event_event_ticket) | Event tickets |
| [`event_slot`](#event_slot) | Time slots of the event |
| [`event_stage`](#event_stage) | Event stages |
| [`event_tag`](#event_tag) | Event tags |
| [`event_tag_category`](#event_tag_category) | Event tag categories |
| [`event_type`](#event_type) | Event templates |
| [`event_type_ticket`](#event_type_ticket) | Tickets of the event template |
| [`event_type_mail`](#event_type_mail) | Automatic messages of the event template |
| [`event_mail`](#event_mail) | Automatic messages of the event |
| [`event_mail_registration`](#event_mail_registration) | Sending records by attendee |
| [`event_mail_slot`](#event_mail_slot) | Sending records by time slot |
| [`event_question`](#event_question) | Questions on the registration form |
| [`event_question_answer`](#event_question_answer) | Answer options of the questions |
| [`event_registration_answer`](#event_registration_answer) | Attendees' answers |
| [`event_booth`](#event_booth) | Event booths |
| [`event_booth_category`](#event_booth_category) | Booth categories |
| [`event_booth_registration`](#event_booth_registration) | Booth registrations on sales orders |
| [`event_type_booth`](#event_type_booth) | Booths of the event template |
| [`event_lead_rule`](#event_lead_rule) | Rules for creating leads from attendees |
| [`event_lead_request`](#event_lead_request) | Batch requests for creating leads |
| [`event_sponsor`](#event_sponsor) | Event sponsors |
| [`event_sponsor_type`](#event_sponsor_type) | Sponsor levels |
| [`website_event_menu`](#website_event_menu) | Event page menus |
| [`event_track`](#event_track) | Talks and sessions in the event schedule |
| [`event_track_stage`](#event_track_stage) | Talk stages |
| [`event_track_location`](#event_track_location) | Event rooms |
| [`event_track_tag`](#event_track_tag) | Talk tags |
| [`event_track_tag_category`](#event_track_tag_category) | Talk tag categories |
| [`event_track_visitor`](#event_track_visitor) | Visitors' talk preferences |
| [`event_quiz`](#event_quiz) | Talk quizzes |
| [`event_quiz_question`](#event_quiz_question) | Talk quiz questions |
| [`event_quiz_answer`](#event_quiz_answer) | Answer options of talk quiz questions |

## event_event

Events

> Odoo model `event.event`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Event name [translatable] |
| `user_id` | integer |  | Responsible |
| `note` | text |  | Internal note |
| `organizer_id` | integer |  | Organizer |
| `event_type_id` | integer |  | Event template |
| `stage_id` | integer |  | Stage |
| `date_begin` | timestamp |  | Start time (UTC) |
| `date_end` | timestamp |  | End time (UTC) |
| `date_tz` | varchar |  | Time zone or time slot of the event |
| `is_multi_slots` | boolean |  | Does it have several time slots? |
| `seats_max` | integer |  | Maximum number of attendees |
| `address_id` | integer |  | Venue |
| `event_url` | varchar |  | Online address |
| `website_visibility` | varchar |  | Who can see it? (public: Everyone, link: Anyone with the link, logged_users: Logged-in users) [`website_event` module] |
| `kanban_state` | varchar |  | Status (normal: In progress, done: Ready for the next stage, blocked: Blocked, cancel: Cancelled) |
| `badge_format` | varchar |  | Badge size. Values: `A4_french_fold`, `A6`, `four_per_sheet` |
| `cover_properties` | text |  | Cover image settings [`website_event` module] |
| `registration_properties_definition` | jsonb |  | Definition of the properties on attendees |
| `introduction_menu` | boolean |  | Show the introduction menu? [`website_event` module] |
| `register_menu` | boolean |  | Show the register menu? [`website_event` module] |
| `website_track` | boolean |  | Is there a schedule page? [`website_event_track` module] |
| `website_track_proposal` | boolean |  | Accept talk proposals? [`website_event_track` module] |
| `location_display_upcoming_track_count` | varchar |  | Number of upcoming talks shown on the room screen. Values: `2`, `3`, `4`, `5` [`website_event_track` module] |
| `header_visible` | boolean |  | Show the page header? [`website_event` module] |
| `footer_visible` | boolean |  | Show the page footer? [`website_event` module] |
| `breadcrumb_visible` | boolean |  | Show the breadcrumb? [`website_event` module] |
| `description` | jsonb |  | Description [translatable] |
| `seats_limited` | boolean |  | Is the number of seats limited? |
| `country_id` | integer |  | Country |
| `lang` | varchar |  | Language |
| `ticket_instructions` | jsonb |  | Information printed on the ticket [translatable] |
| `subtitle` | jsonb |  | Subtitle [translatable, `website_event` module] |
| `menu_id` | integer |  | Menu [`website_event` module] |
| `community_menu` | boolean |  | Show the community menu? [`website_event` module] |
| `booth_menu` | boolean |  | Show the booth menu? [`website_event_booth` module] |
| `exhibitor_menu` | boolean |  | Show the exhibitors menu? [`website_event_exhibitor` module] |
| `website_id` | integer |  | Website where it applies; empty means all [`website_event` module] |
| `is_published` | boolean |  | Published on the website? [`website_event` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_event` module] |
| `published_date` | timestamp |  | Time of publication [`website_event` module] |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? [`website_event` module] |
| `website_meta_title` | jsonb |  | Search engine title [translatable, `website_event` module] |
| `website_meta_description` | jsonb |  | Search engine description [translatable, `website_event` module] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable, `website_event` module] |
| `website_meta_og_img` | varchar |  | Image for social media sharing [`website_event` module] |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable, `website_event` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `website_menu` | boolean |  | Is there an event-specific menu? [`website_event` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `organizer_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |
| `stage_id` | [`event_stage`](#event_stage) | Equals event_stage.id |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | Equals website_menu.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## event_registration

Event attendees

> Odoo model `event.registration`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Attendee's name |
| `partner_id` | integer |  | Contact who made the registration |
| `state` | varchar |  | Status (draft: Not confirmed, open: Registered, done: Attended, cancel: Cancelled) |
| `date_closed` | timestamp |  | Attendance time |
| `event_begin_date` | timestamp |  | Start of the event |
| `barcode` | varchar |  | Ticket barcode |
| `main_registration_id` | integer |  | First attendee registered in the same group |
| `sale_status` | varchar |  | Payment status (to_pay: Not paid, sold: Paid, free: Free) [`event_product` module] |
| `utm_campaign_id` | integer |  | Campaign |
| `utm_source_id` | integer |  | Source |
| `utm_medium_id` | integer |  | Channel |
| `registration_properties` | jsonb |  | Values of the properties |
| `event_id` | integer |  | Event |
| `event_slot_id` | integer |  | Time zone or time slot of the event |
| `event_ticket_id` | integer |  | Event ticket |
| `email` | varchar |  | Email address |
| `phone` | varchar |  | Phone |
| `company_name` | varchar |  | Company name |
| `pos_order_line_id` | integer |  | Point of sale order line [`pos_event` module] |
| `uuid` | varchar |  | Unique identifier [`pos_event` module] |
| `visitor_id` | integer |  | Website visitor [`website_event` module] |
| `sale_order_id` | integer |  | Sales order [`event_sale` module] |
| `sale_order_line_id` | integer |  | Sales order line [`event_sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `main_registration_id` | [`event_registration`](#event_registration) | Equals event_registration.id |
| `utm_campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `utm_source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |
| `utm_medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `event_slot_id` | [`event_slot`](#event_slot) | Equals event_slot.id |
| `event_ticket_id` | [`event_event_ticket`](#event_event_ticket) | Equals event_event_ticket.id |
| `pos_order_line_id` | [`pos_order_line`](17-satis-noktasi.md#pos_order_line) | Equals pos_order_line.id |
| `visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | Equals website_visitor.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## event_event_ticket

Event tickets

> Odoo model `event.event.ticket`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Ticket name [translatable] |
| `product_id` | integer |  | Ticket product [`event_product` module] |
| `price` | double precision |  | Price [`event_product` module] |
| `start_sale_datetime` | timestamp |  | Start of sales |
| `end_sale_datetime` | timestamp |  | End of sales |
| `entry_limit` | integer |  | Entry limit per ticket |
| `limit_max_per_order` | integer |  | Limit per order |
| `description` | jsonb |  | Description [translatable] |
| `event_type_id` | integer |  | Event template |
| `seats_limited` | boolean |  | Is the number of seats limited? |
| `seats_max` | integer |  | Maximum number of attendees |
| `event_id` | integer |  | Event |
| `sequence` | integer |  | Sequence |
| `color` | varchar |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |

## event_slot

Time slots of the event

> Odoo model `event.slot`, added by the `event` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `date` | date |  | Date |
| `start_hour` | double precision |  | Start hour |
| `end_hour` | double precision |  | End hour |
| `event_id` | integer |  | Event |
| `start_datetime` | timestamp |  | Start time |
| `end_datetime` | timestamp |  | End time |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |

## event_stage

Event stages

> Odoo model `event.stage`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `pipe_end` | boolean |  | Is it an end stage? |
| `description` | jsonb |  | Description [translatable] |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `sequence` | integer |  | Sequence |

## event_tag

Event tags

> Odoo model `event.tag`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `category_id` | integer |  | Tag category |
| `category_sequence` | integer |  | Position of the category |
| `website_id` | integer |  | Website where it applies; empty means all [`website_event` module] |
| `is_published` | boolean |  | Published on the website? [`website_event` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_event` module] |
| `published_date` | timestamp |  | Time of publication [`website_event` module] |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`event_tag_category`](#event_tag_category) | Equals event_tag_category.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## event_tag_category

Event tag categories

> Odoo model `event.tag.category`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `website_id` | integer |  | Website where it applies; empty means all [`website_event` module] |
| `is_published` | boolean |  | Published on the website? [`website_event` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_event` module] |
| `published_date` | timestamp |  | Time of publication [`website_event` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## event_type

Event templates

> Odoo model `event.type`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `has_seats_limitation` | boolean |  | Is the number of seats limited? |
| `default_timezone` | varchar |  | Time zone |
| `website_track` | boolean |  | Is there a schedule page? [`website_event_track` module] |
| `website_track_proposal` | boolean |  | Accept talk proposals? [`website_event_track` module] |
| `note` | text |  | Note |
| `seats_max` | integer |  | Maximum number of attendees |
| `ticket_instructions` | jsonb |  | Information printed on the ticket [translatable] |
| `community_menu` | boolean |  | Show the community menu? [`website_event` module] |
| `booth_menu` | boolean |  | Show the booth menu? [`website_event_booth` module] |
| `exhibitor_menu` | boolean |  | Show the exhibitors menu? [`website_event_exhibitor` module] |
| `sequence` | integer |  | Sequence |
| `website_menu` | boolean |  | Is there an event-specific menu? [`website_event` module] |

## event_type_ticket

Tickets of the event template

> Odoo model `event.type.ticket`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `product_id` | integer |  | Product variant [`event_product` module] |
| `description` | jsonb |  | Description [translatable] |
| `event_type_id` | integer |  | Event template |
| `seats_limited` | boolean |  | Is the number of seats limited? |
| `seats_max` | integer |  | Maximum number of attendees |
| `price` | double precision |  | Price [`event_product` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |

## event_type_mail

Automatic messages of the event template

> Odoo model `event.type.mail`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `interval_unit` | varchar |  | Unit of the interval (now: Immediately, hours: Hours, days: Days, weeks: Weeks, months: Months) |
| `interval_type` | varchar |  | Sending time (after_sub: After the registration, before_event: Before the event, after_event_start: After it starts, after_event: After it ends, before_event_end: Before it ends) |
| `event_type_id` | integer |  | Event template |
| `interval_nbr` | integer |  | Number of intervals |
| `template_ref` | varchar |  | Template to send (model,number) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |

## event_mail

Automatic messages of the event

> Odoo model `event.mail`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `interval_unit` | varchar |  | Unit of the interval (now: Immediately, hours: Hours, days: Days, weeks: Weeks, months: Months) |
| `interval_type` | varchar |  | Sending time (after_sub: After the registration, before_event: Before the event, after_event_start: After it starts, after_event: After it ends, before_event_end: Before it ends) |
| `error_datetime` | timestamp |  | Time of the last error |
| `event_id` | integer |  | Event |
| `interval_nbr` | integer |  | Number of intervals |
| `scheduled_date` | timestamp |  | Scheduled time |
| `last_registration_id` | integer |  | Last registration processed |
| `mail_done` | boolean |  | Is the sending finished? |
| `mail_count_done` | integer |  | Number of emails sent |
| `template_ref` | varchar |  | Template to send (model,number) |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `last_registration_id` | [`event_registration`](#event_registration) | Equals event_registration.id |

## event_mail_registration

Sending records by attendee

> Odoo model `event.mail.registration`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mail_sent` | boolean |  | Was it sent? |
| `scheduler_id` | integer |  | Sending schedule |
| `registration_id` | integer |  | Registration |
| `scheduled_date` | timestamp |  | Scheduled time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `scheduler_id` | [`event_mail`](#event_mail) | Equals event_mail.id |
| `registration_id` | [`event_registration`](#event_registration) | Equals event_registration.id |

## event_mail_slot

Sending records by time slot

> Odoo model `event.mail.slot`, added by the `event` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `event_slot_id` | integer |  | Time zone or time slot of the event |
| `scheduled_date` | timestamp |  | Scheduled time |
| `scheduler_id` | integer |  | Sending schedule |
| `last_registration_id` | integer |  | Last registration processed |
| `mail_count_done` | integer |  | Number of emails sent |
| `mail_done` | boolean |  | Is the sending finished? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_slot_id` | [`event_slot`](#event_slot) | Equals event_slot.id |
| `scheduler_id` | [`event_mail`](#event_mail) | Equals event_mail.id |
| `last_registration_id` | [`event_registration`](#event_registration) | Equals event_registration.id |

## event_question

Questions on the registration form

> Odoo model `event.question`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `question_type` | varchar |  | Question type (simple_choice: Selection, text_box: Text, name: Name, email: Email, phone: Phone, company_name: Company) |
| `once_per_order` | boolean |  | Ask only once per order? |
| `is_mandatory_answer` | boolean |  | Is an answer mandatory? |
| `is_reusable` | boolean |  | Can it be used in other events? |
| `title` | jsonb |  | Title [translatable] |
| `is_default` | boolean |  | Is it the default? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

## event_question_answer

Answer options of the questions

> Odoo model `event.question.answer`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `question_id` | integer |  | Question |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `question_id` | [`event_question`](#event_question) | Equals event_question.id |

## event_registration_answer

Attendees' answers

> Odoo model `event.registration.answer`, added by the `event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `value_answer_id` | integer |  | Selected answer |
| `question_id` | integer |  | Question |
| `registration_id` | integer |  | Registration |
| `value_text_box` | text |  | Free text answer |
| `uuid` | varchar |  | Unique identifier [`pos_event` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `value_answer_id` | [`event_question_answer`](#event_question_answer) | Equals event_question_answer.id |
| `question_id` | [`event_question`](#event_question) | Equals event_question.id |
| `registration_id` | [`event_registration`](#event_registration) | Equals event_registration.id |

## event_booth

Event booths

> Odoo model `event.booth`, added by the `event_booth` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `partner_id` | integer |  | Renter |
| `state` | varchar |  | Status (available: Available, unavailable: Unavailable) |
| `is_paid` | boolean |  | Is it paid? [`event_booth_sale` module] |
| `sponsor_id` | integer |  | Resulting sponsor record [`website_event_booth_exhibitor` module] |
| `event_type_id` | integer |  | Event template |
| `booth_category_id` | integer |  | Booth category |
| `price` | double precision |  | Price [`event_booth_sale` module] |
| `event_id` | integer |  | Event |
| `contact_name` | varchar |  | Contact person's name |
| `contact_email` | varchar |  | Contact person's email |
| `contact_phone` | varchar |  | Contact person's phone |
| `sale_order_line_id` | integer |  | Sales order line [`event_booth_sale` module] |
| `sale_order_id` | integer |  | Sales order [`event_booth_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `sponsor_id` | [`event_sponsor`](#event_sponsor) | Equals event_sponsor.id |
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |
| `booth_category_id` | [`event_booth_category`](#event_booth_category) | Equals event_booth_category.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |

## event_booth_category

Booth categories

> Odoo model `event.booth.category`, added by the `event_booth` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `product_id` | integer |  | Product variant [`event_booth_sale` module] |
| `use_sponsor` | boolean |  | Add the renter as a sponsor? [`website_event_booth_exhibitor` module] |
| `description` | jsonb |  | Description [translatable] |
| `sponsor_type_id` | integer |  | Sponsor level [`website_event_booth_exhibitor` module] |
| `exhibitor_type` | varchar |  | Exhibitor type [`website_event_booth_exhibitor` module] |
| `price` | double precision |  | Price [`event_booth_sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `sponsor_type_id` | [`event_sponsor_type`](#event_sponsor_type) | Equals event_sponsor_type.id |

## event_booth_registration

Booth registrations on sales orders

> Odoo model `event.booth.registration`, added by the `event_booth_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `event_booth_id` | integer |  | Booth |
| `sponsor_name` | varchar |  | Sponsor name [`website_event_booth_sale_exhibitor` module] |
| `sponsor_email` | varchar |  | Sponsor email [`website_event_booth_sale_exhibitor` module] |
| `sponsor_phone` | varchar |  | Sponsor phone [`website_event_booth_sale_exhibitor` module] |
| `sponsor_subtitle` | varchar |  | Sponsor slogan [`website_event_booth_sale_exhibitor` module] |
| `sponsor_website_description` | text |  | Sponsor description [`website_event_booth_sale_exhibitor` module] |
| `sale_order_line_id` | integer |  | Sales order line |
| `contact_name` | varchar |  | Contact person's name |
| `contact_email` | varchar |  | Contact person's email |
| `contact_phone` | varchar |  | Contact person's phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `event_booth_id` | [`event_booth`](#event_booth) | Equals event_booth.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |

## event_type_booth

Booths of the event template

> Odoo model `event.type.booth`, added by the `event_booth` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `event_type_id` | integer |  | Event template |
| `booth_category_id` | integer |  | Booth category |
| `price` | double precision |  | Price [`event_booth_sale` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_type_id` | [`event_type`](#event_type) | Equals event_type.id |
| `booth_category_id` | [`event_booth_category`](#event_booth_category) | Equals event_booth_category.id |

## event_lead_rule

Rules for creating leads from attendees

> Odoo model `event.lead.rule`, added by the `event_crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `lead_creation_basis` | varchar |  | Creation (attendee: Per attendee, order: Per order) |
| `lead_creation_trigger` | varchar |  | Timing (create: On registration, confirm: On confirmation, done: On attendance) |
| `lead_type` | varchar |  | Type (lead: Lead, opportunity: Opportunity) |
| `lead_sales_team_id` | integer |  | Sales team |
| `lead_user_id` | integer |  | Salesperson |
| `event_registration_filter` | text |  | Attendee filter |
| `event_id` | integer |  | Event |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `lead_sales_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `lead_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## event_lead_request

Batch requests for creating leads

> Odoo model `event.lead.request`, added by the `event_crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `processed_registration_id` | integer |  | Last registration processed |
| `event_id` | integer |  | Event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |

## event_sponsor

Event sponsors

> Odoo model `event.sponsor`, added by the `website_event_exhibitor` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `partner_id` | integer |  | Contact |
| `show_on_ticket` | boolean |  | Show on the ticket? |
| `event_id` | integer |  | Event |
| `sponsor_type_id` | integer |  | Sponsor level |
| `url` | varchar |  | Web address |
| `subtitle` | varchar |  | Subtitle |
| `exhibitor_type` | varchar |  | Exhibitor type. Values: `sponsor`, `exhibitor`, `online` |
| `email` | varchar |  | Email address |
| `phone` | varchar |  | Phone |
| `hour_from` | double precision |  | Start hour (9.5 = 09:30) |
| `hour_to` | double precision |  | End hour (17.5 = 17:30) |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `website_description` | jsonb |  | Description shown on the website [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `sponsor_type_id` | [`event_sponsor_type`](#event_sponsor_type) | Equals event_sponsor_type.id |

## event_sponsor_type

Sponsor levels

> Odoo model `event.sponsor.type`, added by the `website_event_exhibitor` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `display_ribbon_style` | varchar |  | Ribbon (no_ribbon: None, Gold: Gold, Silver: Silver, Bronze: Bronze) |
| `sequence` | integer |  | Sequence |

## website_event_menu

Event page menus

> Odoo model `website.event.menu`, added by the `website_event` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `menu_type` | varchar |  | Type of the menu. Values: `community`, `introduction`, `register`, `other`, `booth`, `exhibitor`, `track`, `track_proposal` |
| `menu_id` | integer |  | Menu |
| `event_id` | integer |  | Event |
| `view_id` | integer |  | Screen view |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `menu_id` | [`website_menu`](18-web-magaza.md#website_menu) | Equals website_menu.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |

## event_track

Talks and sessions in the event schedule

> Odoo model `event.track`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Talk title [translatable] |
| `partner_id` | integer |  | Speaker's contact record |
| `date` | timestamp |  | Start time (UTC) |
| `user_id` | integer |  | Responsible |
| `event_id` | integer |  | Event |
| `stage_id` | integer |  | Stage |
| `partner_name` | varchar |  | Speaker's name |
| `partner_email` | varchar |  | Speaker's email |
| `partner_phone` | varchar |  | Speaker's phone |
| `partner_biography` | text |  | Speaker's biography |
| `partner_function` | varchar |  | Speaker's job position |
| `partner_company_name` | varchar |  | Speaker's company |
| `date_end` | timestamp |  | End time (UTC) |
| `duration` | double precision |  | Duration (hours) |
| `location_id` | integer |  | Room or floor |
| `kanban_state` | varchar |  | Status (normal: In progress, done: Ready for the next stage, blocked: Blocked) |
| `kanban_state_label` | varchar |  | Name of the status on screen |
| `wishlisted_by_default` | boolean |  | Is it in everyone's favorites? |
| `website_cta` | boolean |  | Show a button during the talk? |
| `website_cta_title` | varchar |  | Button text |
| `website_cta_url` | varchar |  | Address opened by the button |
| `website_cta_delay` | integer |  | Minute when the button appears |
| `youtube_video_url` | varchar |  | YouTube address [`website_event_track_live` module] |
| `is_youtube_replay` | boolean |  | Is it a recording rather than live? [`website_event_track_live` module] |
| `quiz_id` | integer |  | Quiz of the talk [`website_event_track_quiz` module] |
| `description` | jsonb |  | Description [translatable] |
| `priority` | varchar |  | Priority. Values: `0`, `1`, `2`, `3` |
| `contact_email` | varchar |  | Contact person's email |
| `contact_phone` | varchar |  | Contact person's phone |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |
| `stage_id` | [`event_track_stage`](#event_track_stage) | Equals event_track_stage.id |
| `location_id` | [`event_track_location`](#event_track_location) | Equals event_track_location.id |
| `quiz_id` | [`event_quiz`](#event_quiz) | Equals event_quiz.id |

## event_track_stage

Talk stages

> Odoo model `event.track.stage`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_visible_in_agenda` | boolean |  | Show it in the agenda? |
| `is_fully_accessible` | boolean |  | Is its page accessible? |
| `is_cancel` | boolean |  | Is it the cancelled stage? |
| `legend_normal` | jsonb |  | Name of the in-progress status [translatable] |
| `legend_done` | jsonb |  | Name of the ready status [translatable] |
| `legend_blocked` | jsonb |  | Name of the blocked status [translatable] |
| `mail_template_id` | integer |  | Email template |
| `description` | jsonb |  | Description [translatable] |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |

## event_track_location

Event rooms

> Odoo model `event.track.location`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `sequence` | integer |  | Sequence |

## event_track_tag

Talk tags

> Odoo model `event.track.tag`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `category_id` | integer |  | Tag category |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`event_track_tag_category`](#event_track_tag_category) | Equals event_track_tag_category.id |

## event_track_tag_category

Talk tag categories

> Odoo model `event.track.tag.category`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## event_track_visitor

Visitors' talk preferences

> Odoo model `event.track.visitor`, added by the `website_event_track` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Visitor's contact record |
| `track_id` | integer |  | Talk |
| `is_wishlisted` | boolean |  | Did they ask for a reminder? |
| `is_blacklisted` | boolean |  | Did they turn off the reminder? |
| `quiz_completed` | boolean |  | Did they complete the quiz? [`website_event_track_quiz` module] |
| `quiz_points` | integer |  | Quiz score [`website_event_track_quiz` module] |
| `visitor_id` | integer |  | Website visitor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `track_id` | [`event_track`](#event_track) | Equals event_track.id |
| `visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | Equals website_visitor.id |

## event_quiz

Talk quizzes

> Odoo model `event.quiz`, added by the `website_event_track_quiz` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `event_track_id` | integer |  | Talk |
| `repeatable` | boolean |  | Is the number of attempts unlimited? |
| `event_id` | integer |  | Event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `event_track_id` | [`event_track`](#event_track) | Equals event_track.id |
| `event_id` | [`event_event`](#event_event) | Equals event_event.id |

## event_quiz_question

Talk quiz questions

> Odoo model `event.quiz.question`, added by the `website_event_track_quiz` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Question [translatable] |
| `quiz_id` | integer |  | Quiz |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `quiz_id` | [`event_quiz`](#event_quiz) | Equals event_quiz.id |

## event_quiz_answer

Answer options of talk quiz questions

> Odoo model `event.quiz.answer`, added by the `website_event_track_quiz` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `question_id` | integer |  | Question |
| `text_value` | jsonb |  | Answer [translatable] |
| `is_correct` | boolean |  | Is it correct? |
| `awarded_points` | integer |  | Points granted |
| `comment` | jsonb |  | Explanation shown when selected [translatable] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `question_id` | [`event_quiz_question`](#event_quiz_question) | Equals event_quiz_question.id |
