# Gamification

[← Home](../README.md) · [Türkçe](../../moduller/30-oyunlastirma.md) · 8 tables

| Table | Description |
|---|---|
| [`gamification_challenge`](#gamification_challenge) | Challenges (sets of goals) |
| [`gamification_challenge_line`](#gamification_challenge_line) | Goals of the challenge |
| [`gamification_goal`](#gamification_goal) | Users' goals |
| [`gamification_goal_definition`](#gamification_goal_definition) | Goal definitions |
| [`gamification_badge`](#gamification_badge) | Badges |
| [`gamification_badge_user`](#gamification_badge_user) | Badges granted to users |
| [`gamification_karma_rank`](#gamification_karma_rank) | Ranks based on points |
| [`gamification_karma_tracking`](#gamification_karma_tracking) | User point movements |

## gamification_challenge

Challenges (sets of goals)

> Odoo model `gamification.challenge`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Challenge name [translatable] |
| `state` | varchar |  | Status (draft: Draft, inprogress: In progress, done: Done) |
| `manager_id` | integer |  | Responsible |
| `user_domain` | varchar |  | Filter that selects the participants |
| `period` | varchar |  | Recurrence (once: Once, daily: Daily, weekly: Weekly, monthly: Monthly, yearly: Yearly) |
| `start_date` | date |  | Start date |
| `end_date` | date |  | End date |
| `reward_id` | integer |  | Badge given to everyone who reaches the goal |
| `reward_first_id` | integer |  | Badge given to the first place |
| `reward_second_id` | integer |  | Badge given to the second place |
| `reward_third_id` | integer |  | Badge given to the third place |
| `reward_failure` | boolean |  | Give badges to the best even if the goal is not reached? |
| `reward_realtime` | boolean |  | Give the badge as soon as the goal is reached? |
| `visibility_mode` | varchar |  | Display (personal: Personal, ranking: Leaderboard) |
| `report_message_frequency` | varchar |  | Report frequency (never: None, onchange: On change, daily: Daily, weekly: Weekly, monthly: Monthly, yearly: Yearly) |
| `report_message_group_id` | integer |  | Channel the report is sent to |
| `report_template_id` | integer |  | Report email template |
| `remind_update_delay` | integer |  | Number of days before a reminder for goals not updated |
| `last_report_date` | date |  | Date of the last report |
| `next_report_date` | date |  | Date of the next report |
| `challenge_category` | varchar |  | Where it appears (hr: Human resources, other: Settings, certification: Certifications, forum: Forum, slides: eLearning) |
| `description` | jsonb |  | Description [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `reward_id` | [`gamification_badge`](#gamification_badge) | Equals gamification_badge.id |
| `reward_first_id` | [`gamification_badge`](#gamification_badge) | Equals gamification_badge.id |
| `reward_second_id` | [`gamification_badge`](#gamification_badge) | Equals gamification_badge.id |
| `reward_third_id` | [`gamification_badge`](#gamification_badge) | Equals gamification_badge.id |
| `report_message_group_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `report_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |

## gamification_challenge_line

Goals of the challenge

> Odoo model `gamification.challenge.line`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `challenge_id` | integer |  | Challenge |
| `definition_id` | integer |  | Goal definition |
| `target_goal` | double precision |  | Target value |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | Equals gamification_challenge.id |
| `definition_id` | [`gamification_goal_definition`](#gamification_goal_definition) | Equals gamification_goal_definition.id |

## gamification_goal

Users' goals

> Odoo model `gamification.goal`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `state` | varchar |  | Status (draft: Draft, inprogress: In progress, reached: Reached, failed: Failed, canceled: Cancelled) |
| `user_id` | integer |  | User |
| `definition_id` | integer |  | Goal definition |
| `line_id` | integer |  | Challenge line |
| `challenge_id` | integer |  | Challenge |
| `start_date` | date |  | Start date |
| `end_date` | date |  | End date |
| `target_goal` | double precision |  | Target value |
| `current` | double precision |  | Value reached |
| `to_update` | boolean |  | Does it need to be updated manually? |
| `closed` | boolean |  | Is it closed? |
| `remind_update_delay` | integer |  | Reminder delay (days) |
| `last_update` | date |  | Date of the last update |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `definition_id` | [`gamification_goal_definition`](#gamification_goal_definition) | Equals gamification_goal_definition.id |
| `line_id` | [`gamification_challenge_line`](#gamification_challenge_line) | Equals gamification_challenge_line.id |
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | Equals gamification_challenge.id |

## gamification_goal_definition

Goal definitions

> Odoo model `gamification.goal.definition`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Goal name [translatable] |
| `monetary` | boolean |  | Is the value monetary? |
| `suffix` | jsonb |  | Unit (e.g. pieces) [translatable] |
| `computation_mode` | varchar |  | Computation (manually: Manual, count: Number of records, sum: Sum of a field, python: Python code) |
| `display_mode` | varchar |  | Display (progress: Progress, boolean: Done or not done) |
| `model_id` | integer |  | Model being measured |
| `field_id` | integer |  | Field that is summed |
| `field_date_id` | integer |  | Date field that determines the period |
| `domain` | varchar |  | Record filter |
| `batch_mode` | boolean |  | Compute all users with a single query? |
| `batch_distinctive_field` | integer |  | Field that shows which user a record belongs to |
| `batch_user_expression` | varchar |  | User expression compared with this field |
| `compute_code` | text |  | Python computation code |
| `condition` | varchar |  | Direction of success (higher: Higher is better, lower: Lower is better) |
| `action_id` | integer |  | Screen opened to update the goal |
| `res_id_field` | varchar |  | Field that finds the user record on the opened screen |
| `description` | text |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | Equals ir_model.id |
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `field_date_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `batch_distinctive_field` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | Equals ir_act_window.id |

## gamification_badge

Badges

> Odoo model `gamification.badge`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Badge name [translatable] |
| `level` | varchar |  | Level (bronze: Bronze, silver: Silver, gold: Gold) |
| `rule_auth` | varchar |  | Who can grant it? (everyone: Everyone, users: Selected people, having: People who have specific badges, nobody: Challenges only) |
| `rule_max` | boolean |  | Is there a monthly limit on granting it? |
| `rule_max_number` | integer |  | Monthly limit per person |
| `survey_id` | integer |  | Survey that earns the badge [`survey` module] |
| `description` | jsonb |  | Description [translatable] |
| `is_published` | boolean |  | Published on the website? [`website_profile` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_profile` module] |
| `published_date` | timestamp |  | Time of publication [`website_profile` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |

## gamification_badge_user

Badges granted to users

> Odoo model `gamification.badge.user`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee who received the badge [`hr_gamification` module] |
| `user_id` | integer |  | Received by |
| `sender_id` | integer |  | Granted by |
| `badge_id` | integer |  | Badge |
| `challenge_id` | integer |  | Challenge that earned the badge |
| `comment` | text |  | Description |
| `level` | varchar |  | Level of the badge (bronze: Bronze, silver: Silver, gold: Gold) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `sender_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `badge_id` | [`gamification_badge`](#gamification_badge) | Equals gamification_badge.id |
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | Equals gamification_challenge.id |

## gamification_karma_rank

Ranks based on points

> Odoo model `gamification.karma.rank`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Rank name [translatable] |
| `description_motivational` | jsonb |  | Motivational text [translatable] |
| `karma_min` | integer |  | Points needed for the rank |
| `description` | jsonb |  | Description [translatable] |

## gamification_karma_tracking

User point movements

> Odoo model `gamification.karma.tracking`, added by the `gamification` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User |
| `old_value` | integer |  | Previous points |
| `new_value` | integer |  | New points |
| `consolidated` | boolean |  | Is it a monthly consolidation record? |
| `tracking_date` | timestamp |  | Transaction time |
| `reason` | text |  | Description |
| `origin_ref` | varchar |  | Source of the points (model,number) |
| `origin_ref_model_name` | varchar |  | Model of the source |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
