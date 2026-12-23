# Projects and Tasks

[← Home](../README.md) · [Türkçe](../../moduller/13-proje.md) · 12 tables

| Table | Description |
|---|---|
| [`project_project`](#project_project) | Projects |
| [`project_project_stage`](#project_project_stage) | Project stages |
| [`project_task`](#project_task) | Tasks |
| [`project_task_type`](#project_task_type) | Task stages |
| [`project_task_user_rel`](#project_task_user_rel) | Assignees and personal stages of tasks |
| [`project_task_recurrence`](#project_task_recurrence) | Task recurrence rules |
| [`project_milestone`](#project_milestone) | Milestones |
| [`project_update`](#project_update) | Project status updates |
| [`project_tags`](#project_tags) | Task and project tags |
| [`project_role`](#project_role) | Project roles |
| [`project_collaborator`](#project_collaborator) | External people invited to the project |
| [`project_sale_line_employee_map`](#project_sale_line_employee_map) | Billing rates by employee |

## project_project

Projects

> Odoo model `project.project`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Project name [translatable] |
| `partner_id` | integer |  | Customer |
| `date` | date |  | End date |
| `user_id` | integer |  | Project manager |
| `account_id` | integer |  | Analytic account of the project |
| `stage_id` | integer |  | Project stage |
| `date_start` | date |  | Start date |
| `allocated_hours` | double precision |  | Allocated time [`hr_timesheet` module] |
| `label_tasks` | jsonb |  | Name used for tasks in the project [translatable] |
| `privacy_visibility` | varchar |  | Who can see it? (followers: Team, invited_users: Team and invited users, employees: All employees, portal: Employees and portal users) |
| `allow_task_dependencies` | boolean |  | Can tasks depend on each other? |
| `allow_milestones` | boolean |  | Use milestones? |
| `allow_recurring_tasks` | boolean |  | Allow recurring tasks? |
| `allow_timesheets` | boolean |  | Use timesheets? [`hr_timesheet` module] |
| `allow_billable` | boolean |  | Is it billable? [`sale_project` module] |
| `task_properties_definition` | jsonb |  | Definition of the properties on tasks |
| `last_update_id` | integer |  | Last status update |
| `last_update_status` | varchar |  | Last status (on_track: On track, at_risk: At risk, off_track: Off track, on_hold: On hold, done: Done, to_define: Not set) |
| `sale_line_id` | integer |  | Sales order line [`sale_project` module] |
| `reinvoiced_sale_order_id` | integer |  | Order that expenses are reinvoiced to [`sale_project` module] |
| `timesheet_product_id` | integer |  | Product used when invoicing timesheets [`sale_timesheet` module] |
| `lead_id` | integer |  | Source opportunity [`crm_sale_project` module] |
| `billing_type` | varchar |  | Billing (not_billable: Not billable, manually: Billed manually) [`sale_timesheet` module] |
| `alias_id` | integer |  | Linked email alias |
| `description` | text |  | Description |
| `date_last_stage_update` | timestamp |  | Time of the last stage change |
| `is_template` | boolean |  | Is it a template? |
| `duration_tracking` | jsonb |  | Time spent in each stage |
| `access_token` | varchar |  | Security token used for access through an external link |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | Equals account_analytic_account.id |
| `stage_id` | [`project_project_stage`](#project_project_stage) | Equals project_project_stage.id |
| `last_update_id` | [`project_update`](#project_update) | Equals project_update.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `reinvoiced_sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `timesheet_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | Equals crm_lead.id |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## project_project_stage

Project stages

> Odoo model `project.project.stage`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `mail_template_id` | integer |  | Email template |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `rotting_threshold_days` | integer |  | Number of days after which a record counts as stale |
| `sms_template_id` | integer |  | SMS template [`project_sms` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## project_task

Tasks

> Odoo model `project.task`, added by the `project` module.

> The assignees of a task are not in a single field but in `project_task_user_rel`. Closed tasks have a `state` of `1_done` or `1_canceled`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Task name |
| `partner_id` | integer |  | Customer |
| `state` | varchar |  | Status (01_in_progress: In progress, 02_changes_requested: Changes requested, 03_approved: Approved, 04_waiting_normal: Waiting for another task, 1_done: Done, 1_canceled: Cancelled) |
| `description` | text |  | Description |
| `project_id` | integer |  | Project; empty means a private task |
| `stage_id` | integer |  | Kanban stage |
| `parent_id` | integer |  | Parent task |
| `priority` | varchar |  | Priority (0: Low, 1: Medium, 2: High, 3: Urgent) |
| `date_assign` | timestamp |  | Time it was assigned |
| `date_end` | timestamp |  | End time |
| `date_deadline` | timestamp |  | Deadline |
| `display_in_project` | boolean |  | Show separately in the project? |
| `task_properties` | jsonb |  | Values of the properties |
| `allocated_hours` | double precision |  | Allocated time (hours) |
| `working_hours_open` | numeric |  | Working hours until assignment |
| `working_hours_close` | numeric |  | Working hours until closing |
| `working_days_open` | double precision |  | Working days until assignment |
| `working_days_close` | double precision |  | Working days until closing |
| `milestone_id` | integer |  | Milestone |
| `recurring_task` | boolean |  | Is it recurrent? |
| `effective_hours` | double precision |  | Time spent (hours) [`hr_timesheet` module] |
| `subtask_effective_hours` | double precision |  | Time spent on subtasks [`hr_timesheet` module] |
| `total_hours_spent` | double precision |  | Time spent including subtasks [`hr_timesheet` module] |
| `overtime` | double precision |  | Time spent beyond the allocated time [`hr_timesheet` module] |
| `sale_line_id` | integer |  | Sales order line [`sale_project` module] |
| `displayed_image_id` | integer |  | Cover image |
| `html_field_history` | jsonb |  | Previous versions of the description |
| `has_template_ancestor` | boolean |  | Is it under a template task? |
| `partner_company_name` | varchar |  | Company name entered in the web form [`website_project` module] |
| `date_last_stage_update` | timestamp |  | Time of the last stage change |
| `partner_phone` | varchar |  | Contact's phone |
| `email_from` | varchar |  | Sender's email address |
| `recurrence_id` | integer |  | Recurrence rule |
| `display_name` | varchar |  | Display name |
| `is_template` | boolean |  | Is it a template? |
| `remaining_hours` | double precision |  | Remaining time (hours) [`hr_timesheet` module] |
| `progress` | double precision |  | Progress (percent) [`hr_timesheet` module] |
| `partner_name` | varchar |  | Contact's name [`website_project` module] |
| `sale_order_id` | integer |  | Sales order [`sale_project` module] |
| `duration_tracking` | jsonb |  | Time spent in each stage |
| `rating_last_value` | double precision |  | Last rating received |
| `access_token` | varchar |  | Security token used for access through an external link |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `project_id` | [`project_project`](#project_project) | Equals project_project.id |
| `stage_id` | [`project_task_type`](#project_task_type) | Equals project_task_type.id |
| `parent_id` | [`project_task`](#project_task) | Equals project_task.id |
| `milestone_id` | [`project_milestone`](#project_milestone) | Equals project_milestone.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `displayed_image_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `recurrence_id` | [`project_task_recurrence`](#project_task_recurrence) | Equals project_task_recurrence.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## project_task_type

Task stages

> Odoo model `project.task.type`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `user_id` | integer |  | Owner of the personal stage; empty for project stages |
| `rating_active` | boolean |  | Ask the customer for a rating? |
| `rating_template_id` | integer |  | Rating request email |
| `auto_validation_state` | boolean |  | Change the status based on the rating? |
| `rating_request_deadline` | timestamp |  | Time of the next rating request |
| `rating_status` | varchar |  | When to ask for a rating (stage: On reaching this stage, periodic: Periodically) |
| `rating_status_period` | varchar |  | Rating request frequency (daily: Daily, weekly: Weekly, bimonthly: Twice a month, monthly: Monthly, quarterly: Quarterly, yearly: Yearly) |
| `mail_template_id` | integer |  | Email template |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `rotting_threshold_days` | integer |  | Number of days after which a record counts as stale |
| `sms_template_id` | integer |  | SMS template [`project_sms` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `rating_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |

## project_task_user_rel

Assignees and personal stages of tasks

> Odoo model `project.task.stage.personal`, added by the `project` module. The table name differs from the model name.

> There is one row for each assignee of a task.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Responsible user |
| `task_id` | integer |  | Task |
| `stage_id` | integer |  | Personal stage of the user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `task_id` | [`project_task`](#project_task) | Equals project_task.id |
| `stage_id` | [`project_task_type`](#project_task_type) | Equals project_task_type.id |

## project_task_recurrence

Task recurrence rules

> Odoo model `project.task.recurrence`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `repeat_interval` | integer |  | Repeat interval |
| `repeat_unit` | varchar |  | Unit of the repeat interval. Values: `day`, `week`, `month`, `year` |
| `repeat_type` | varchar |  | End of the recurrence (forever: Forever, until: Until a date) |
| `repeat_until` | date |  | Date the recurrence ends |

## project_milestone

Milestones

> Odoo model `project.milestone`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `is_reached` | boolean |  | Was it reached? |
| `reached_date` | date |  | Date it was reached |
| `quantity_percentage` | double precision |  | Share of the order to be invoiced [`sale_project` module] |
| `deadline` | date |  | Target date |
| `project_id` | integer |  | Project |
| `sale_line_id` | integer |  | Sales order line [`sale_project` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `project_id` | [`project_project`](#project_project) | Equals project_project.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |

## project_update

Project status updates

> Odoo model `project.update`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `date` | date |  | Date |
| `user_id` | integer |  | Author of the update |
| `status` | varchar |  | Status (on_track: On track, at_risk: At risk, off_track: Off track, on_hold: On hold, done: Done) |
| `task_count` | integer |  | Number of tasks |
| `closed_task_count` | integer |  | Number of closed tasks |
| `allocated_time` | integer |  | Allocated time [`hr_timesheet` module] |
| `timesheet_time` | integer |  | Time spent [`hr_timesheet` module] |
| `progress` | integer |  | Progress (percent) |
| `description` | text |  | Description |
| `project_id` | integer |  | Project |
| `uom_id` | integer |  | Unit of measure [`hr_timesheet` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `project_id` | [`project_project`](#project_project) | Equals project_project.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## project_tags

Task and project tags

> Odoo model `project.tags`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `color` | integer |  | Number of the color used on screen |

## project_role

Project roles

> Odoo model `project.role`, added by the `project` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |

## project_collaborator

External people invited to the project

> Odoo model `project.collaborator`, added by the `project` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact or company |
| `access_mode` | varchar |  | Access (view: View, edit: Edit, advanced_edit: Advanced edit) |
| `project_id` | integer |  | Project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `project_id` | [`project_project`](#project_project) | Equals project_project.id |

## project_sale_line_employee_map

Billing rates by employee

> Odoo model `project.sale.line.employee.map`, added by the `sale_timesheet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `sale_line_id` | integer |  | Sales order line |
| `price_unit` | double precision |  | Hourly rate |
| `cost` | numeric |  | Hourly cost of the employee |
| `is_cost_changed` | boolean |  | Was the cost changed manually? |
| `project_id` | integer |  | Project |
| `currency_id` | integer |  | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `project_id` | [`project_project`](#project_project) | Equals project_project.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
