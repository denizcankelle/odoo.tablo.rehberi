# Analytic Accounting

[← Home](../README.md) · [Türkçe](../../moduller/03-analitik.md) · 6 tables

| Table | Description |
|---|---|
| [`account_analytic_account`](#account_analytic_account) | Analytic accounts (cost center, project) |
| [`account_analytic_line`](#account_analytic_line) | Analytic items and timesheets |
| [`account_analytic_plan`](#account_analytic_plan) | Analytic plans |
| [`account_analytic_applicability`](#account_analytic_applicability) | Applicability rules of analytic plans |
| [`account_analytic_distribution_model`](#account_analytic_distribution_model) | Rules that fill in the analytic distribution automatically |
| [`account_analytic_line_calendar_employee`](#account_analytic_line_calendar_employee) | Employees shown in the timesheet calendar |

## account_analytic_account

Analytic accounts (cost center, project)

> Odoo model `account.analytic.account`, added by the `analytic` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Reference code |
| `partner_id` | integer |  | Contact or company |
| `plan_id` | integer |  | Analytic plan |
| `root_plan_id` | integer |  | Root plan |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `plan_id` | [`account_analytic_plan`](#account_analytic_plan) | Equals account_analytic_plan.id |
| `root_plan_id` | [`account_analytic_plan`](#account_analytic_plan) | Equals account_analytic_plan.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_analytic_line

Analytic items and timesheets

> Odoo model `account.analytic.line`, added by the `analytic` module.

> Rows with `project_id` set are timesheets; the time is in `unit_amount` and can be in hours or days depending on the company's unit. Costs are negative, revenues positive.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Description |
| `code` | varchar | 8 | Code [`account` module] |
| `order_id` | integer |  | Sales order [`sale` module] |
| `product_id` | integer |  | Product variant [`account` module] |
| `partner_id` | integer |  | Contact |
| `employee_id` | integer |  | Employee [`hr_timesheet` module] |
| `date` | date |  | Date |
| `user_id` | integer |  | User |
| `amount` | numeric |  | Amount (company currency); costs negative, revenues positive |
| `unit_amount` | double precision |  | Quantity; the time spent on timesheets |
| `account_id` | integer |  | Analytic account in the project plan |
| `category` | varchar |  | Source. Values: `other`, `invoice`, `vendor_bill`, `manufacturing_order`, `picking_entry`, `expense` |
| `general_account_id` | integer |  | Account [`account` module] |
| `move_line_id` | integer |  | Source journal item [`account` module] |
| `parent_task_id` | integer |  | Parent task [`hr_timesheet` module] |
| `reinvoice_move_id` | integer |  | Invoice where it was reinvoiced [`sale` module] |
| `so_line` | integer |  | Sales order line [`sale` module] |
| `global_leave_id` | integer |  | Public holiday record [`project_timesheet_holidays` module] |
| `billable_type` | varchar |  | Billable type [`sale_project` module] |
| `category_report` | varchar |  | Report type (revenues: Revenue, costs: Cost) [`sale_project` module] |
| `is_so_line_edited` | boolean |  | Was the order line changed manually? [`sale_timesheet` module] |
| `product_uom_id` | integer |  | Unit of measure |
| `currency_id` | integer |  | Currency |
| `journal_id` | integer |  | Journal [`account` module] |
| `ref` | varchar |  | Reference [`account` module] |
| `task_id` | integer |  | Task [`hr_timesheet` module] |
| `project_id` | integer |  | Project [`hr_timesheet` module] |
| `department_id` | integer |  | Department [`hr_timesheet` module] |
| `manager_id` | integer |  | Manager [`hr_timesheet` module] |
| `holiday_id` | integer |  | Time off record [`project_timesheet_holidays` module] |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence [`hr_timesheet` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `account_id` | [`account_analytic_account`](#account_analytic_account) | Equals account_analytic_account.id |
| `general_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |
| `parent_task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `reinvoice_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `so_line` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `global_leave_id` | [`resource_calendar_leaves`](14-calisan.md#resource_calendar_leaves) | Equals resource_calendar_leaves.id |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `manager_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `holiday_id` | [`hr_leave`](15-izin-yoklama.md#hr_leave) | Equals hr_leave.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_analytic_plan

Analytic plans

> Odoo model `account.analytic.plan`, added by the `analytic` module.

> For each root plan other than the project plan, a column such as `x_plan5_id` is added to `account_analytic_line`; the digit is the plan number.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `default_applicability` | jsonb |  | Default applicability (optional: Optional, mandatory: Mandatory, unavailable: Unavailable) [per company] |
| `description` | text |  | Description |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `complete_name` | varchar |  | Full name including parent records |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`account_analytic_plan`](#account_analytic_plan) | Equals account_analytic_plan.id |

## account_analytic_applicability

Applicability rules of analytic plans

> Odoo model `account.analytic.applicability`, added by the `analytic` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `analytic_plan_id` | integer |  | Analytic plan |
| `business_domain` | varchar |  | Document domain (invoice: Customer invoice, bill: Vendor bill, expense: Expense, timesheet: Timesheet, purchase_order: Purchase order, sale_order: Sales order, manufacturing_order: Manufacturing order, stock_picking: Transfer, general: Miscellaneous) |
| `applicability` | varchar |  | Applicability (optional: Optional, mandatory: Mandatory, unavailable: Unavailable) |
| `account_prefix` | varchar |  | Account code prefix the rule applies to [`account` module] |
| `product_categ_id` | integer |  | Product category [`account` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `analytic_plan_id` | [`account_analytic_plan`](#account_analytic_plan) | Equals account_analytic_plan.id |
| `product_categ_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_analytic_distribution_model

Rules that fill in the analytic distribution automatically

> Odoo model `account.analytic.distribution.model`, added by the `analytic` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant [`account` module] |
| `partner_id` | integer |  | Contact or company |
| `partner_category_id` | integer |  | Contact tag |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `account_prefix` | varchar |  | Account code prefix the rule applies to [`account` module] |
| `product_categ_id` | integer |  | Product category [`account` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | Equals res_partner_category.id |
| `product_categ_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## account_analytic_line_calendar_employee

Employees shown in the timesheet calendar

> Odoo model `account.analytic.line.calendar.employee`, added by the `hr_timesheet` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `user_id` | integer |  | User |
| `checked` | boolean |  | Is it checked? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
