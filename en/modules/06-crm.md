# CRM and Campaigns

[← Home](../README.md) · [Türkçe](../../moduller/06-crm.md) · 21 tables

| Table | Description |
|---|---|
| [`crm_lead`](#crm_lead) | Leads and opportunities |
| [`crm_stage`](#crm_stage) | Opportunity stages |
| [`crm_lost_reason`](#crm_lost_reason) | Reasons for losing an opportunity |
| [`crm_recurring_plan`](#crm_recurring_plan) | Recurring revenue plans |
| [`crm_lead_scoring_frequency`](#crm_lead_scoring_frequency) | Win and loss counts used in probability prediction |
| [`crm_lead_scoring_frequency_field`](#crm_lead_scoring_frequency_field) | Fields used in probability prediction |
| [`utm_campaign`](#utm_campaign) | Marketing campaigns (UTM) |
| [`utm_medium`](#utm_medium) | Marketing mediums (UTM), such as email or banner |
| [`utm_source`](#utm_source) | Marketing sources (UTM), such as a search engine or newsletter |
| [`utm_stage`](#utm_stage) | Campaign stages |
| [`utm_tag`](#utm_tag) | Campaign tags |
| [`link_tracker`](#link_tracker) | Tracked short links |
| [`link_tracker_code`](#link_tracker_code) | Short link codes |
| [`link_tracker_click`](#link_tracker_click) | Short link clicks |
| [`crm_iap_lead_mining_request`](#crm_iap_lead_mining_request) | Lead search requests |
| [`crm_iap_lead_industry`](#crm_iap_lead_industry) | Industries used in lead search |
| [`crm_iap_lead_industry_division`](#crm_iap_lead_industry_division) | Main industries used in lead search |
| [`crm_iap_lead_role`](#crm_iap_lead_role) | Job roles used in lead search |
| [`crm_iap_lead_seniority`](#crm_iap_lead_seniority) | Seniority levels used in lead search |
| [`crm_reveal_rule`](#crm_reveal_rule) | Rules for generating leads from website visitors |
| [`crm_reveal_view`](#crm_reveal_view) | Website visits waiting for lead generation |

## crm_lead

Leads and opportunities

> Odoo model `crm.lead`, added by the `crm` module.

> Lost opportunities are archived (`active = false`) and their probability becomes 0; to see them in a report, do not filter on `active`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Opportunity name |
| `partner_id` | integer |  | Customer; can be empty at the lead stage |
| `type` | varchar |  | Type (lead: Lead, opportunity: Opportunity) |
| `user_id` | integer |  | Salesperson |
| `partner_name` | varchar |  | Company name (text) |
| `contact_name` | varchar |  | Contact person's name (text) |
| `priority` | varchar |  | Priority (0-3 stars) |
| `referred` | varchar |  | Referred by |
| `expected_revenue` | numeric |  | Expected revenue |
| `prorated_revenue` | numeric |  | Expected revenue multiplied by the probability |
| `recurring_revenue` | numeric |  | Expected recurring revenue |
| `recurring_plan` | integer |  | Recurring plan |
| `recurring_revenue_monthly` | numeric |  | Expected monthly recurring revenue |
| `recurring_revenue_monthly_prorated` | numeric |  | Monthly recurring revenue multiplied by the probability |
| `recurring_revenue_prorated` | numeric |  | Recurring revenue multiplied by the probability |
| `date_deadline` | date |  | Expected closing date |
| `date_automation_last` | timestamp |  | Time of the last automated action |
| `day_open` | double precision |  | Days until assignment |
| `day_close` | double precision |  | Days until closing |
| `date_conversion` | timestamp |  | Time it was converted to an opportunity |
| `date_closed` | timestamp |  | Time it was won or lost |
| `email_domain_criterion` | varchar |  | Email domain used to find similar records |
| `phone_state` | varchar |  | Is the phone valid? (correct: Valid, incorrect: Invalid) |
| `email_state` | varchar |  | Is the email valid? (correct: Valid, incorrect: Invalid) |
| `automated_probability` | double precision |  | Probability computed by the system |
| `won_status` | varchar |  | Outcome (won: Won, lost: Lost, pending: Pending) |
| `lost_reason_id` | integer |  | Lost reason |
| `lead_properties` | jsonb |  | Values of the properties |
| `event_lead_rule_id` | integer |  | Event rule that created the lead [`event_crm` module] |
| `origin_channel_id` | integer |  | Live chat conversation the opportunity was created from [`crm_livechat` module] |
| `reveal_id` | varchar |  | Identifier at the enrichment service [`iap_crm` module] |
| `iap_enrich_done` | boolean |  | Was the company information completed? [`crm_iap_enrich` module] |
| `lead_mining_request_id` | integer |  | Search request that generated the lead [`crm_iap_mine` module] |
| `reveal_ip` | varchar |  | IP address where the lead was found [`website_crm_iap_reveal` module] |
| `reveal_iap_credits` | integer |  | Service credits spent [`website_crm_iap_reveal` module] |
| `reveal_rule_id` | integer |  | Visitor rule that generated the lead [`website_crm_iap_reveal` module] |
| `partner_latitude` | numeric |  | Latitude [`website_crm_partner_assign` module] |
| `partner_longitude` | numeric |  | Longitude [`website_crm_partner_assign` module] |
| `partner_assigned_id` | integer |  | Partner the opportunity was assigned to [`website_crm_partner_assign` module] |
| `date_partner_assign` | date |  | Date it was assigned to the partner [`website_crm_partner_assign` module] |
| `phone_sanitized` | varchar |  | Phone converted to international format |
| `email_normalized` | varchar |  | Email address normalized for comparison |
| `team_id` | integer |  | Sales team |
| `description` | text |  | Description |
| `stage_id` | integer |  | Stage |
| `date_open` | timestamp |  | Time it was assigned to the salesperson |
| `date_last_stage_update` | timestamp |  | Time of the last stage change |
| `function` | varchar |  | Job position |
| `email_from` | varchar |  | Sender's email address |
| `phone` | varchar |  | Phone |
| `website` | varchar |  | Website address |
| `lang_id` | integer |  | Language |
| `street` | varchar |  | Address |
| `street2` | varchar |  | Address 2 |
| `zip` | varchar |  | ZIP code |
| `city` | varchar |  | City or district |
| `state_id` | integer |  | State / province |
| `country_id` | integer |  | Country |
| `probability` | double precision |  | Probability of winning (percent) |
| `event_id` | integer |  | Event [`event_crm` module] |
| `duration_tracking` | jsonb |  | Time spent in each stage |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `utm_reference` | varchar |  | Record that is the marketing source (model,number) |
| `message_bounce` | integer |  | Number of bounced emails |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `recurring_plan` | [`crm_recurring_plan`](#crm_recurring_plan) | Equals crm_recurring_plan.id |
| `lost_reason_id` | [`crm_lost_reason`](#crm_lost_reason) | Equals crm_lost_reason.id |
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | Equals event_lead_rule.id |
| `origin_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | Equals discuss_channel.id |
| `lead_mining_request_id` | [`crm_iap_lead_mining_request`](#crm_iap_lead_mining_request) | Equals crm_iap_lead_mining_request.id |
| `reveal_rule_id` | [`crm_reveal_rule`](#crm_reveal_rule) | Equals crm_reveal_rule.id |
| `partner_assigned_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `stage_id` | [`crm_stage`](#crm_stage) | Equals crm_stage.id |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](#utm_source) | Equals utm_source.id |
| `medium_id` | [`utm_medium`](#utm_medium) | Equals utm_medium.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## crm_stage

Opportunity stages

> Odoo model `crm.stage`, added by the `crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_won` | boolean |  | Is it the won stage? |
| `rotting_threshold_days` | integer |  | Number of days after which a record counts as stale |
| `requirements` | text |  | Requirements |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `sequence` | integer |  | Sequence |

## crm_lost_reason

Reasons for losing an opportunity

> Odoo model `crm.lost.reason`, added by the `crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## crm_recurring_plan

Recurring revenue plans

> Odoo model `crm.recurring.plan`, added by the `crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `number_of_months` | integer |  | Number of months |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

## crm_lead_scoring_frequency

Win and loss counts used in probability prediction

> Odoo model `crm.lead.scoring.frequency`, added by the `crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `variable` | varchar |  | Name of the domain or field |
| `value` | varchar |  | Value of the field |
| `won_count` | numeric |  | Number won |
| `lost_count` | numeric |  | Number lost |
| `team_id` | integer |  | Sales team |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## crm_lead_scoring_frequency_field

Fields used in probability prediction

> Odoo model `crm.lead.scoring.frequency.field`, added by the `crm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `field_id` | integer |  | Field definition |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |

## utm_campaign

Marketing campaigns (UTM)

> Odoo model `utm.campaign`, added by the `utm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Technical name |
| `user_id` | integer |  | User (responsible) |
| `title` | jsonb |  | Campaign name [translatable] |
| `is_auto_campaign` | boolean |  | Was it created automatically? |
| `ab_testing_completed` | boolean |  | Is the A/B test finished? [`mass_mailing` module] |
| `ab_testing_winner_mailing_id` | integer |  | Winning mailing of the A/B test [`mass_mailing` module] |
| `ab_testing_schedule_datetime` | timestamp |  | Time the winner will be sent [`mass_mailing` module] |
| `ab_testing_winner_selection` | varchar |  | Criterion for the email winner (manual: Manual, opened_ratio: Open rate, clicks_ratio: Click rate, replied_ratio: Reply rate, crm_lead_count: Leads, sale_quotation_count: Quotations, sale_invoiced_amount: Invoiced amount) [`mass_mailing` module] |
| `ab_testing_sms_winner_selection` | varchar |  | Criterion for the SMS winner (manual: Manual, clicks_ratio: Click rate, crm_lead_count: Leads, sale_quotation_count: Quotations, sale_invoiced_amount: Invoiced amount) [`mass_mailing_sms` module] |
| `stage_id` | integer |  | Stage |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `ab_testing_winner_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `stage_id` | [`utm_stage`](#utm_stage) | Equals utm_stage.id |

## utm_medium

Marketing mediums (UTM), such as email or banner

> Odoo model `utm.medium`, added by the `utm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## utm_source

Marketing sources (UTM), such as a search engine or newsletter

> Odoo model `utm.source`, added by the `utm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |

## utm_stage

Campaign stages

> Odoo model `utm.stage`, added by the `utm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## utm_tag

Campaign tags

> Odoo model `utm.tag`, added by the `utm` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `color` | integer |  | Number of the color used on screen |

## link_tracker

Tracked short links

> Odoo model `link.tracker`, added by the `link_tracker` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `count` | integer |  | Number of clicks |
| `label` | varchar |  | Button label |
| `url` | varchar |  | Web address |
| `title` | varchar |  | Title |
| `mass_mailing_id` | integer |  | Mass mailing [`mass_mailing` module] |
| `campaign_id` | integer |  | Marketing campaign (UTM) |
| `source_id` | integer |  | Marketing source (UTM) |
| `medium_id` | integer |  | Marketing medium (UTM) |
| `utm_reference` | varchar |  | Record that is the marketing source (model,number) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | Equals utm_campaign.id |
| `source_id` | [`utm_source`](#utm_source) | Equals utm_source.id |
| `medium_id` | [`utm_medium`](#utm_medium) | Equals utm_medium.id |

## link_tracker_code

Short link codes

> Odoo model `link.tracker.code`, added by the `link_tracker` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar |  | Code |
| `link_id` | integer |  | Tracked link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `link_id` | [`link_tracker`](#link_tracker) | Equals link_tracker.id |

## link_tracker_click

Short link clicks

> Odoo model `link.tracker.click`, added by the `link_tracker` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `link_id` | integer |  | Tracked link |
| `ip` | varchar |  | IP address |
| `country_id` | integer |  | Country |
| `mailing_trace_id` | integer |  | Mailing trace [`mass_mailing` module] |
| `mass_mailing_id` | integer |  | Mass mailing [`mass_mailing` module] |
| `campaign_id` | integer |  | Marketing campaign (UTM) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `link_id` | [`link_tracker`](#link_tracker) | Equals link_tracker.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `mailing_trace_id` | [`mailing_trace`](23-anket-bulten.md#mailing_trace) | Equals mailing_trace.id |
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | Equals mailing_mailing.id |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | Equals utm_campaign.id |

## crm_iap_lead_mining_request

Lead search requests

> Odoo model `crm.iap.lead.mining.request`, added by the `crm_iap_mine` module.

> Fetches companies matching the criteria through a paid Odoo service.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Request number |
| `state` | varchar |  | Status (draft: Draft, error: Error, done: Done) |
| `user_id` | integer |  | User (responsible) |
| `lead_number` | integer |  | Number of leads requested |
| `error_type` | varchar |  | Error (credits: Insufficient credits, no_result: No result) |
| `lead_type` | varchar |  | Record to create (lead: Lead, opportunity: Opportunity) |
| `filter_on_size` | boolean |  | Filter by number of employees? |
| `company_size_min` | integer |  | Minimum number of employees |
| `company_size_max` | integer |  | Maximum number of employees |
| `team_id` | integer |  | Sales team |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |

## crm_iap_lead_industry

Industries used in lead search

> Odoo model `crm.iap.lead.industry`, added by the `crm_iap_mine` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sic_group` | integer |  | SIC industry group number |
| `division_id` | integer |  | Main industry |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `division_id` | [`crm_iap_lead_industry_division`](#crm_iap_lead_industry_division) | Equals crm_iap_lead_industry_division.id |

## crm_iap_lead_industry_division

Main industries used in lead search

> Odoo model `crm.iap.lead.industry.division`, added by the `crm_iap_mine` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Code |
| `sequence` | integer |  | Sequence |

## crm_iap_lead_role

Job roles used in lead search

> Odoo model `crm.iap.lead.role`, added by the `crm_iap_mine` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `reveal_id` | varchar |  | Code at the service |
| `color` | integer |  | Number of the color used on screen |

## crm_iap_lead_seniority

Seniority levels used in lead search

> Odoo model `crm.iap.lead.seniority`, added by the `crm_iap_mine` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `reveal_id` | varchar |  | Code at the service |

## crm_reveal_rule

Rules for generating leads from website visitors

> Odoo model `crm.reveal.rule`, added by the `website_crm_iap_reveal` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Rule name |
| `user_id` | integer |  | User (responsible) |
| `regex_url` | varchar |  | Pattern of the tracked page address |
| `filter_on_size` | boolean |  | Filter by number of employees? |
| `company_size_min` | integer |  | Minimum number of employees |
| `company_size_max` | integer |  | Maximum number of employees |
| `contact_filter_type` | varchar |  | Contact filter (role: Role, seniority: Seniority) |
| `preferred_role_id` | integer |  | Preferred role |
| `seniority_id` | integer |  | Seniority |
| `extra_contacts` | integer |  | Number of contacts requested |
| `lead_for` | varchar |  | Information to fetch (companies: Companies, people: Companies and their contacts) |
| `lead_type` | varchar |  | Record to create (lead: Lead, opportunity: Opportunity) |
| `suffix` | varchar |  | Suffix added to the lead name |
| `priority` | varchar |  | Priority |
| `team_id` | integer |  | Sales team |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `website_id` | integer |  | Website where it applies; empty means all |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `preferred_role_id` | [`crm_iap_lead_role`](#crm_iap_lead_role) | Equals crm_iap_lead_role.id |
| `seniority_id` | [`crm_iap_lead_seniority`](#crm_iap_lead_seniority) | Equals crm_iap_lead_seniority.id |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## crm_reveal_view

Website visits waiting for lead generation

> Odoo model `crm.reveal.view`, added by the `website_crm_iap_reveal` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reveal_ip` | varchar |  | Visitor's IP address |
| `reveal_rule_id` | integer |  | Rule |
| `reveal_state` | varchar |  | Status (to_process: To process, not_found: Not found) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reveal_rule_id` | [`crm_reveal_rule`](#crm_reveal_rule) | Equals crm_reveal_rule.id |
