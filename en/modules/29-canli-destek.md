# Live Chat

[← Home](../README.md) · [Türkçe](../../moduller/29-canli-destek.md) · 8 tables

| Table | Description |
|---|---|
| [`im_livechat_channel`](#im_livechat_channel) | Live chat channels |
| [`im_livechat_channel_rule`](#im_livechat_channel_rule) | Rules for showing live chat on pages |
| [`im_livechat_channel_member_history`](#im_livechat_channel_member_history) | Participant history of live chat sessions |
| [`im_livechat_expertise`](#im_livechat_expertise) | Expertise of live chat agents |
| [`chatbot_script`](#chatbot_script) | Chatbots |
| [`chatbot_script_step`](#chatbot_script_step) | Steps of the chatbot |
| [`chatbot_script_answer`](#chatbot_script_answer) | Answer options of the chatbot |
| [`chatbot_message`](#chatbot_message) | Answers in chatbot conversations |

## im_livechat_channel

Live chat channels

> Odoo model `im_livechat.channel`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Channel name |
| `button_text` | jsonb |  | Button text [translatable] |
| `default_message` | jsonb |  | Welcome message [translatable] |
| `header_background_color` | varchar |  | Color of the window header |
| `title_color` | varchar |  | Text color of the window header |
| `button_background_color` | varchar |  | Button color |
| `button_text_color` | varchar |  | Text color of the button |
| `max_sessions_mode` | varchar |  | Sessions per agent (unlimited: Unlimited, limited: Limited) |
| `max_sessions` | integer |  | Maximum sessions per agent |
| `block_assignment_during_call` | boolean |  | Stop assigning chats to agents who are in a call? |
| `review_link` | varchar |  | Review address shown to satisfied visitors |

## im_livechat_channel_rule

Rules for showing live chat on pages

> Odoo model `im_livechat.channel.rule`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `channel_id` | integer |  | Live chat channel |
| `regex_url` | varchar |  | Address pattern the rule applies to |
| `action` | varchar |  | Button (display_button: Show, display_button_and_text: Show with a notification, auto_popup: Open automatically, hide_button: Hide) |
| `auto_popup_timer` | integer |  | Time before opening automatically (seconds) |
| `chatbot_script_id` | integer |  | Chatbot |
| `chatbot_enabled_condition` | varchar |  | When the chatbot runs (always: Always, only_if_no_operator: If no agent is available, only_if_operator: If an agent is available) |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `channel_id` | [`im_livechat_channel`](#im_livechat_channel) | Equals im_livechat_channel.id |
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | Equals chatbot_script.id |

## im_livechat_channel_member_history

Participant history of live chat sessions

> Odoo model `im_livechat.channel.member.history`, added by the `im_livechat` module.

> The session itself is the `discuss_channel` record with `channel_type = 'livechat'`. Agent time and response speed reports come from this table.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Participant's contact record |
| `channel_id` | integer |  | Conversation |
| `member_id` | integer |  | Channel member record |
| `livechat_member_type` | varchar |  | Participant type (agent: Agent, visitor: Visitor, bot: Chatbot) |
| `guest_id` | integer |  | Guest visitor |
| `chatbot_script_id` | integer |  | Chatbot |
| `session_duration_hour` | double precision |  | Session duration (hours) |
| `rating` | varchar |  | Visitor's rating (1: Dissatisfied, 3: Neutral, 5: Satisfied) |
| `has_call` | double precision |  | Voice call ratio (1: Yes, 0: No) |
| `call_duration_hour` | double precision |  | Voice call duration (hours) |
| `message_count` | integer |  | Number of messages |
| `help_status` | varchar |  | Help status (requested: Requested, provided: Provided) |
| `response_time_hour` | double precision |  | First response time (hours) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `member_id` | [`discuss_channel_member`](21-mesajlasma.md#discuss_channel_member) | Equals discuss_channel_member.id |
| `guest_id` | [`mail_guest`](21-mesajlasma.md#mail_guest) | Equals mail_guest.id |
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | Equals chatbot_script.id |

## im_livechat_expertise

Expertise of live chat agents

> Odoo model `im_livechat.expertise`, added by the `im_livechat` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `color` | integer |  | Number of the color used on screen |

## chatbot_script

Chatbots

> Odoo model `chatbot.script`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `title` | jsonb |  | Name of the chatbot [translatable] |
| `operator_partner_id` | integer |  | Contact that represents the chatbot in messaging |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `operator_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## chatbot_script_step

Steps of the chatbot

> Odoo model `chatbot.script.step`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `message` | jsonb |  | Message sent [translatable] |
| `chatbot_script_id` | integer |  | Chatbot |
| `step_type` | varchar |  | Step type (text: Text, question_selection: Question with options, question_email: Email question, question_phone: Phone question, forward_operator: Forward to an agent, free_input_single: Single-line answer, free_input_multi: Multi-line answer, create_lead: Create a lead) |
| `crm_team_id` | integer |  | Sales team the lead is given to [`crm_livechat` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | Equals chatbot_script.id |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## chatbot_script_answer

Answer options of the chatbot

> Odoo model `chatbot.script.answer`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Option [translatable] |
| `redirect_link` | varchar |  | Address opened when selected |
| `script_step_id` | integer |  | Step it belongs to |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `script_step_id` | [`chatbot_script_step`](#chatbot_script_step) | Equals chatbot_script_step.id |

## chatbot_message

Answers in chatbot conversations

> Odoo model `chatbot.message`, added by the `im_livechat` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Conversation |
| `mail_message_id` | integer |  | Message |
| `script_step_id` | integer |  | Step of the chatbot |
| `user_script_answer_id` | integer |  | Selected answer |
| `user_raw_script_answer_id` | integer |  | Number of the selected answer; kept even if the option is deleted |
| `user_raw_answer` | text |  | Answer typed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | Equals mail_message.id |
| `script_step_id` | [`chatbot_script_step`](#chatbot_script_step) | Equals chatbot_script_step.id |
| `user_script_answer_id` | [`chatbot_script_answer`](#chatbot_script_answer) | Equals chatbot_script_answer.id |
