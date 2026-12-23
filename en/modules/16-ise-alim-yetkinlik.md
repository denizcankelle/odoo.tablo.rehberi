# Recruitment and Skills

[← Home](../README.md) · [Türkçe](../../moduller/16-ise-alim-yetkinlik.md) · 16 tables

| Table | Description |
|---|---|
| [`hr_applicant`](#hr_applicant) | Job applications |
| [`hr_applicant_category`](#hr_applicant_category) | Application tags |
| [`hr_applicant_refuse_reason`](#hr_applicant_refuse_reason) | Application refusal reasons |
| [`hr_recruitment_stage`](#hr_recruitment_stage) | Recruitment stages |
| [`hr_recruitment_source`](#hr_recruitment_source) | Recruitment sources |
| [`hr_recruitment_degree`](#hr_recruitment_degree) | Education levels |
| [`hr_talent_pool`](#hr_talent_pool) | Talent pools |
| [`hr_job_platform`](#hr_job_platform) | Job board websites |
| [`hr_applicant_skill`](#hr_applicant_skill) | Applicants' skills |
| [`hr_employee_skill`](#hr_employee_skill) | Employees' skills |
| [`hr_job_skill`](#hr_job_skill) | Skills required by the job position |
| [`hr_skill`](#hr_skill) | Skills |
| [`hr_skill_level`](#hr_skill_level) | Skill levels |
| [`hr_skill_type`](#hr_skill_type) | Skill types |
| [`hr_resume_line`](#hr_resume_line) | Resume lines (experience, education) |
| [`hr_resume_line_type`](#hr_resume_line_type) | Resume line types |

## hr_applicant

Job applications

> Odoo model `hr.applicant`, added by the `hr_recruitment` module.

> There is no separate table for candidates; `hr_candidate` of 18.0 was removed in 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Applicant's contact record |
| `employee_id` | integer |  | Employee record created on hiring |
| `partner_name` | varchar |  | Applicant's name |
| `email_from` | varchar | 128 | Applicant's email |
| `partner_phone` | varchar | 32 | Applicant's phone |
| `stage_id` | integer |  | Recruitment stage |
| `last_stage_id` | integer |  | Previous stage |
| `type_id` | integer |  | Education level |
| `availability` | date |  | Date available to start |
| `salary_expected` | numeric |  | Expected salary |
| `salary_proposed` | numeric |  | Proposed salary |
| `refuse_reason_id` | integer |  | Refusal reason |
| `refuse_date` | timestamp |  | Refusal time |
| `delay_close` | double precision |  | Days until closing |
| `priority` | varchar |  | Evaluation (stars). Values: `0`, `1`, `2`, `3` |
| `linkedin_profile` | varchar |  | LinkedIn address |
| `applicant_notes` | text |  | Notes |
| `pool_applicant_id` | integer |  | Record in the talent pool |
| `matching_score` | integer |  | Score of the match with the position [`hr_recruitment_skills` module] |
| `probability` | double precision |  | Probability of being hired (percent) |
| `kanban_state` | varchar |  | Status (normal: In progress, done: Ready, waiting: Waiting, blocked: Blocked) |
| `partner_phone_sanitized` | varchar |  | Phone converted to international format |
| `salary_proposed_extra` | varchar |  | Proposed extra benefits |
| `salary_expected_extra` | varchar |  | Expected extra benefits |
| `schedule_pay` | varchar |  | Pay period (hourly: Hourly, daily: Daily, weekly: Weekly, biweekly: Every two weeks, monthly: Monthly, yearly: Yearly) |
| `applicant_properties` | jsonb |  | Values of the properties |
| `degree_score` | integer |  | Education score [`hr_recruitment_skills` module] |
| `skills_score` | integer |  | Skills score [`hr_recruitment_skills` module] |
| `phone_sanitized` | varchar |  | Phone converted to international format |
| `email_normalized` | varchar |  | Email address normalized for comparison |
| `recruiter_id` | integer |  | Recruiter |
| `date_closed` | timestamp |  | Closing time |
| `date_open` | timestamp |  | Time it was assigned to the salesperson |
| `date_last_stage_update` | timestamp |  | Time of the last stage change |
| `job_id` | integer |  | Job position |
| `department_id` | integer |  | Department |
| `duration_tracking` | jsonb |  | Time spent in each stage |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `utm_reference` | varchar |  | Record that is the marketing source (model,number) |
| `message_bounce` | integer |  | Number of bounced emails |
| `message_main_attachment_id` | integer |  | Main attachment |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `stage_id` | [`hr_recruitment_stage`](#hr_recruitment_stage) | Equals hr_recruitment_stage.id |
| `last_stage_id` | [`hr_recruitment_stage`](#hr_recruitment_stage) | Equals hr_recruitment_stage.id |
| `type_id` | [`hr_recruitment_degree`](#hr_recruitment_degree) | Equals hr_recruitment_degree.id |
| `refuse_reason_id` | [`hr_applicant_refuse_reason`](#hr_applicant_refuse_reason) | Equals hr_applicant_refuse_reason.id |
| `pool_applicant_id` | [`hr_applicant`](#hr_applicant) | Equals hr_applicant.id |
| `recruiter_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_applicant_category

Application tags

> Odoo model `hr.applicant.category`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## hr_applicant_refuse_reason

Application refusal reasons

> Odoo model `hr.applicant.refuse.reason`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `template_id` | integer |  | Email template |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |

## hr_recruitment_stage

Recruitment stages

> Odoo model `hr.recruitment.stage`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `hired_stage` | boolean |  | Is it the hired stage? |
| `requirements` | text |  | Requirements |
| `template_id` | integer |  | Email template |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `rotting_threshold_days` | integer |  | Number of days after which a record counts as stale |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_recruitment_source

Recruitment sources

> Odoo model `hr.recruitment.source`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `job_id` | integer |  | Job position |
| `alias_id` | integer |  | Linked email alias |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | Equals utm_medium.id |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | Equals utm_source.id |

## hr_recruitment_degree

Education levels

> Odoo model `hr.recruitment.degree`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `score` | double precision |  | Points |
| `sequence` | integer |  | Sequence |

## hr_talent_pool

Talent pools

> Odoo model `hr.talent.pool`, added by the `hr_recruitment` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `pool_manager` | integer |  | Pool manager |
| `description` | text |  | Description |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pool_manager` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_job_platform

Job board websites

> Odoo model `hr.job.platform`, added by the `hr_recruitment` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `regex` | varchar |  | Regular expression that finds the applicant's name |
| `email` | varchar |  | Email address |

## hr_applicant_skill

Applicants' skills

> Odoo model `hr.applicant.skill`, added by the `hr_recruitment_skills` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `skill_id` | integer |  | Skill |
| `skill_level_id` | integer |  | Skill level |
| `skill_type_id` | integer |  | Skill type |
| `valid_from` | date |  | Start of validity |
| `valid_to` | date |  | End of validity |
| `display_warning_message` | boolean |  | Show the warning? |
| `applicant_id` | integer |  | Applicant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `skill_id` | [`hr_skill`](#hr_skill) | Equals hr_skill.id |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | Equals hr_skill_level.id |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | Equals hr_skill_type.id |
| `applicant_id` | [`hr_applicant`](#hr_applicant) | Equals hr_applicant.id |

## hr_employee_skill

Employees' skills

> Odoo model `hr.employee.skill`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `skill_id` | integer |  | Skill |
| `skill_level_id` | integer |  | Skill level |
| `skill_type_id` | integer |  | Skill type |
| `valid_from` | date |  | Start of validity |
| `valid_to` | date |  | End of validity |
| `display_warning_message` | boolean |  | Show the warning? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `skill_id` | [`hr_skill`](#hr_skill) | Equals hr_skill.id |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | Equals hr_skill_level.id |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | Equals hr_skill_type.id |

## hr_job_skill

Skills required by the job position

> Odoo model `hr.job.skill`, added by the `hr_skills` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `skill_id` | integer |  | Skill |
| `skill_level_id` | integer |  | Skill level |
| `skill_type_id` | integer |  | Skill type |
| `valid_from` | date |  | Start of validity |
| `valid_to` | date |  | End of validity |
| `display_warning_message` | boolean |  | Show the warning? |
| `job_id` | integer |  | Job position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `skill_id` | [`hr_skill`](#hr_skill) | Equals hr_skill.id |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | Equals hr_skill_level.id |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | Equals hr_skill_type.id |
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | Equals hr_job.id |

## hr_skill

Skills

> Odoo model `hr.skill`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `skill_type_id` | integer |  | Skill type |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | Equals hr_skill_type.id |

## hr_skill_level

Skill levels

> Odoo model `hr.skill.level`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `level_progress` | integer |  | Percentage of the level |
| `default_level` | boolean |  | Is it the default? |
| `skill_type_id` | integer |  | Skill type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | Equals hr_skill_type.id |

## hr_skill_type

Skill types

> Odoo model `hr.skill.type`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_certification` | boolean |  | Is it a certification? |
| `levels_count` | integer |  | Number of levels |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

## hr_resume_line

Resume lines (experience, education)

> Odoo model `hr.resume.line`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `employee_id` | integer |  | Employee |
| `line_type_id` | integer |  | Type of the line |
| `course_type` | varchar |  | Course type (external: External, onsite: On site, elearning: eLearning) |
| `external_url` | varchar |  | Address of the course |
| `expiration_status` | varchar |  | Certification status (expired: Expired, expiring: Expiring soon, valid: Valid) [`hr_skills_survey` module] |
| `resume_line_properties` | jsonb |  | Values of the properties |
| `department_id` | integer |  | Department [`hr_skills_survey` module] |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `duration` | integer |  | Duration |
| `description` | jsonb |  | Description [translatable] |
| `event_id` | integer |  | Event [`hr_skills_event` module] |
| `survey_id` | integer |  | Survey [`hr_skills_survey` module] |
| `channel_id` | integer |  | Messaging channel [`hr_skills_slides` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `line_type_id` | [`hr_resume_line_type`](#hr_resume_line_type) | Equals hr_resume_line_type.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |

## hr_resume_line_type

Resume line types

> Odoo model `hr.resume.line.type`, added by the `hr_skills` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_course` | boolean |  | Is it training? |
| `resume_line_type_properties_definition` | jsonb |  | Definition of the properties on resume lines |
| `sequence` | integer |  | Sequence |
