# Employees and Working Schedules

[← Home](../README.md) · [Türkçe](../../moduller/14-calisan.md) · 18 tables

| Table | Description |
|---|---|
| [`hr_employee`](#hr_employee) | Employee records |
| [`hr_version`](#hr_version) | Employee details that change over time (contract, job, wage) |
| [`hr_department`](#hr_department) | Departments |
| [`hr_job`](#hr_job) | Job positions |
| [`hr_job_tag`](#hr_job_tag) | Job position tags |
| [`hr_employee_type`](#hr_employee_type) | Employee types |
| [`hr_employee_category`](#hr_employee_category) | Employee tags |
| [`hr_employee_location`](#hr_employee_location) | Employee's work location by day |
| [`hr_employee_departure`](#hr_employee_departure) | Employee departure records |
| [`hr_departure_reason`](#hr_departure_reason) | Employee departure reasons |
| [`hr_work_location`](#hr_work_location) | Work locations |
| [`hr_payroll_structure_type`](#hr_payroll_structure_type) | Salary structure types |
| [`hr_expense`](#hr_expense) | Expenses |
| [`hr_expense_product_job_position_limit`](#hr_expense_product_job_position_limit) | Expense limits by job position |
| [`resource_calendar`](#resource_calendar) | Working schedules |
| [`resource_calendar_attendance`](#resource_calendar_attendance) | Days and hours of the working schedule |
| [`resource_calendar_leaves`](#resource_calendar_leaves) | Public holidays and closed times in the schedule |
| [`resource_resource`](#resource_resource) | Resources: shared part of employee and work center records |

## hr_employee

Employee records

> Odoo model `hr.employee`, added by the `hr` module.

> Since 19.0 the department, job title, working schedule, wage and contract details are in `hr_version`; the current record is found through `current_version_id`. Contains personal data, so restrict access.

> Odoo also shows `hr.version` fields on this model, but they are stored in `hr_version`, linked through `version_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Employee name |
| `user_id` | integer |  | Odoo user |
| `resource_id` | integer |  | Resource record (name, schedule, user) |
| `current_version_id` | integer |  | Employee record version valid today |
| `company_id` | integer |  | Company |
| `work_contact_id` | integer |  | Work contact record |
| `legal_name` | varchar |  | Legal name |
| `place_of_birth` | varchar |  | Place of birth |
| `country_of_birth` | integer |  | Country of birth |
| `birthday_month` | varchar |  | Month of birth. Values: `0`, `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `10`, `11`, `12` |
| `salary_distribution` | jsonb |  | Split of the salary over bank accounts |
| `permit_no` | varchar |  | Work permit number |
| `visa_no` | varchar |  | Visa number |
| `work_permit_expiration_date` | date |  | Work permit expiration date |
| `certificate` | varchar |  | Education level |
| `study_field` | varchar |  | Field of study |
| `first_contract_date` | date |  | Date of the first contract |
| `hourly_cost` | numeric |  | Cost per hour |
| `parent_id` | integer |  | Manager |
| `coach_id` | integer |  | Coach |
| `barcode` | varchar |  | Badge number |
| `employee_properties` | jsonb |  | Values of the properties |
| `expense_manager_id` | integer |  | Approver of expenses [`hr_expense` module] |
| `attendance_manager_id` | integer |  | Approver of attendance [`hr_attendance` module] |
| `leave_manager_id` | integer |  | Approver of time off [`hr_holidays` module] |
| `last_attendance_id` | integer |  | Last attendance record [`hr_attendance` module] |
| `last_check_in` | timestamp |  | Last check-in time [`hr_attendance` module] |
| `last_check_out` | timestamp |  | Last check-out time [`hr_attendance` module] |
| `work_permit_scheduled_activity` | boolean |  | Was an activity created for the work permit expiration? |
| `id_card_name` | varchar |  | Name of the ID card file |
| `driving_license_name` | varchar |  | Name of the driving license file |
| `today_location_name` | varchar |  | Today's work location |
| `email_sent` | boolean |  | Did the employee send enough emails today? [`hr_presence` module] |
| `ip_connected` | boolean |  | Did the employee connect from the workplace IP address? [`hr_presence` module] |
| `manually_set_present` | boolean |  | Marked as present manually? [`hr_presence` module] |
| `manually_set_presence` | boolean |  | Was the presence status set manually? [`hr_presence` module] |
| `phone_sanitized` | varchar |  | Phone converted to international format |
| `contract_template_id` | integer |  | Contract template |
| `work_phone` | varchar |  | Work phone |
| `mobile_phone` | varchar |  | Work mobile |
| `work_email` | varchar |  | Work email |
| `private_phone` | varchar |  | Private phone |
| `private_email` | varchar |  | Private email |
| `lang` | varchar |  | Language |
| `birthday` | date |  | Date of birth |
| `birthday_public_display` | boolean |  | Show the birthday to employees? |
| `visa_expire` | date |  | Visa expiration date |
| `emergency_contact` | varchar |  | Emergency contact |
| `emergency_phone` | varchar |  | Emergency phone |
| `additional_note` | text |  | Additional note |
| `pin` | varchar |  | Employee's PIN code (do not include in reports) |
| `monday_location_id` | integer |  | Work location on Mondays |
| `tuesday_location_id` | integer |  | Work location on Tuesdays |
| `wednesday_location_id` | integer |  | Work location on Wednesdays |
| `thursday_location_id` | integer |  | Work location on Thursdays |
| `friday_location_id` | integer |  | Work location on Fridays |
| `saturday_location_id` | integer |  | Work location on Saturdays |
| `sunday_location_id` | integer |  | Work location on Sundays |
| `external_code` | varchar |  | Code in the external system [`hr_work_entry` module] |
| `message_main_attachment_id` | integer |  | Main attachment |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `resource_id` | [`resource_resource`](#resource_resource) | Equals resource_resource.id |
| `current_version_id` | [`hr_version`](#hr_version) | Equals hr_version.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `work_contact_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `country_of_birth` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `parent_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `coach_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `expense_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `attendance_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `leave_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `last_attendance_id` | [`hr_attendance`](15-izin-yoklama.md#hr_attendance) | Equals hr_attendance.id |
| `contract_template_id` | [`hr_version`](#hr_version) | Equals hr_version.id |
| `monday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `tuesday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `wednesday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `thursday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `friday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `saturday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `sunday_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |

## hr_version

Employee details that change over time (contract, job, wage)

> Odoo model `hr.version`, added by the `hr` module.

> New in 19.0, it replaced the `hr_contract` table. An employee can have several rows; for a given date, take the latest row whose `date_version` is on or before that date.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Record name |
| `employee_id` | integer |  | Employee; empty on contract templates |
| `date_version` | date |  | Date from which the details are valid |
| `last_modified_uid` | integer |  | Last changed by |
| `last_modified_date` | timestamp |  | Time of the last change |
| `identification_id` | varchar |  | Identification number |
| `passport_id` | varchar |  | Passport number |
| `passport_expiration_date` | date |  | Passport expiration date |
| `sex` | varchar |  | Gender (male: Male, female: Female) |
| `marital` | varchar |  | Marital status |
| `spouse_complete_name` | varchar |  | Spouse's name |
| `spouse_birthdate` | date |  | Spouse's date of birth |
| `children` | integer |  | Number of children |
| `country_id` | integer |  | Nationality |
| `distance_home_work` | integer |  | Home-work distance |
| `distance_home_work_unit` | varchar |  | Unit of the distance (kilometers: km, miles: mi) |
| `department_id` | integer |  | Department |
| `job_id` | integer |  | Job position |
| `job_title` | varchar |  | Job title |
| `address_id` | integer |  | Work address |
| `departure_id` | integer |  | Departure record |
| `resource_calendar_id` | integer |  | Working schedule |
| `contract_date_start` | date |  | Contract start |
| `contract_date_end` | date |  | Contract end; empty for open-ended contracts |
| `trial_date_end` | date |  | End of the trial period |
| `fixed_term` | boolean |  | Is it a fixed-term contract? |
| `structure_type_id` | integer |  | Salary structure type |
| `wage` | numeric |  | Gross monthly wage |
| `hr_responsible_id` | integer |  | HR responsible |
| `is_custom_job_title` | boolean |  | Was the job title typed manually? |
| `private_city_id` | integer |  | City record of the home address [`hr_address_extended` module] |
| `allocation_from_working_schedule_id` | integer |  | Time off allocation derived from the working schedule [`hr_holidays` module] |
| `private_street` | varchar |  | Home address |
| `private_street2` | varchar |  | Home address 2 |
| `private_city` | varchar |  | City of the home address |
| `private_state_id` | integer |  | State of the home address |
| `private_zip` | varchar |  | ZIP code of the home address |
| `private_country_id` | integer |  | Country of the home address |
| `km_home_work` | integer |  | Home-work distance (km) |
| `work_location_id` | integer |  | Work location |
| `tz` | varchar |  | Time zone |
| `contract_template_id` | integer |  | Contract template |
| `employee_type_id` | integer |  | Employee type |
| `attendance_based` | boolean |  | Computed from attendance? [`hr_attendance` module] |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `last_modified_uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `department_id` | [`hr_department`](#hr_department) | Equals hr_department.id |
| `job_id` | [`hr_job`](#hr_job) | Equals hr_job.id |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `departure_id` | [`hr_employee_departure`](#hr_employee_departure) | Equals hr_employee_departure.id |
| `resource_calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `structure_type_id` | [`hr_payroll_structure_type`](#hr_payroll_structure_type) | Equals hr_payroll_structure_type.id |
| `hr_responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `private_city_id` | [`res_city`](01-kisi-sirket-kullanici.md#res_city) | Equals res_city.id |
| `allocation_from_working_schedule_id` | [`hr_leave_allocation`](15-izin-yoklama.md#hr_leave_allocation) | Equals hr_leave_allocation.id |
| `private_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | Equals res_country_state.id |
| `private_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `work_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |
| `contract_template_id` | [`hr_version`](#hr_version) | Equals hr_version.id |
| `employee_type_id` | [`hr_employee_type`](#hr_employee_type) | Equals hr_employee_type.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_department

Departments

> Odoo model `hr.department`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `manager_id` | integer |  | Department manager |
| `master_department_id` | integer |  | Topmost department |
| `parent_id` | integer |  | Parent record |
| `note` | text |  | Note |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `display_name` | varchar |  | Display name [`website_hr_recruitment` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `manager_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `master_department_id` | [`hr_department`](#hr_department) | Equals hr_department.id |
| `parent_id` | [`hr_department`](#hr_department) | Equals hr_department.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_job

Job positions

> Odoo model `hr.job`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Position name [translatable] |
| `no_of_recruitment` | integer |  | Number of people to hire |
| `no_of_hired_employee` | integer |  | Number of people hired [`hr_recruitment` module] |
| `expected_degree` | integer |  | Expected education level [`hr_recruitment` module] |
| `description` | jsonb |  | Job description [translatable] |
| `salary_min` | numeric |  | Minimum salary [`hr_recruitment` module] |
| `salary_max` | numeric |  | Maximum salary [`hr_recruitment` module] |
| `payment_interval` | varchar |  | Pay period. Values: `hourly`, `daily`, `weekly`, `biweekly`, `monthly`, `yearly` [`hr_recruitment` module] |
| `job_properties` | jsonb |  | Values of the properties [`hr_recruitment` module] |
| `website_rating` | jsonb |  | Rating section of the job page [translatable, `website_hr_recruitment` module] |
| `job_details` | jsonb |  | Process details on the job page [translatable, `website_hr_recruitment` module] |
| `requirements` | text |  | Requirements |
| `recruiter_id` | integer |  | Recruiter |
| `department_id` | integer |  | Department |
| `employee_type_id` | integer |  | Employee type |
| `alias_id` | integer |  | Linked email alias [`hr_recruitment` module] |
| `address_id` | integer |  | Address (contact record) [`hr_recruitment` module] |
| `manager_id` | integer |  | Manager [`hr_recruitment` module] |
| `industry_id` | integer |  | Industry [`hr_recruitment` module] |
| `survey_id` | integer |  | Survey [`hr_recruitment_survey` module] |
| `website_id` | integer |  | Website where it applies; empty means all [`website_hr_recruitment` module] |
| `is_published` | boolean |  | Published on the website? [`website_hr_recruitment` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_hr_recruitment` module] |
| `published_date` | timestamp |  | Time of publication [`website_hr_recruitment` module] |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? [`website_hr_recruitment` module] |
| `website_meta_title` | jsonb |  | Search engine title [translatable, `website_hr_recruitment` module] |
| `website_meta_description` | jsonb |  | Search engine description [translatable, `website_hr_recruitment` module] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable, `website_hr_recruitment` module] |
| `website_meta_og_img` | varchar |  | Image for social media sharing [`website_hr_recruitment` module] |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable, `website_hr_recruitment` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen [`hr_recruitment` module] |
| `website_description` | jsonb |  | Description shown on the website [translatable, `website_hr_recruitment` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `expected_degree` | [`hr_recruitment_degree`](16-ise-alim-yetkinlik.md#hr_recruitment_degree) | Equals hr_recruitment_degree.id |
| `recruiter_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `department_id` | [`hr_department`](#hr_department) | Equals hr_department.id |
| `employee_type_id` | [`hr_employee_type`](#hr_employee_type) | Equals hr_employee_type.id |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `manager_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `industry_id` | [`res_partner_industry`](01-kisi-sirket-kullanici.md#res_partner_industry) | Equals res_partner_industry.id |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_job_tag

Job position tags

> Odoo model `hr.job.tag`, added by the `hr_recruitment` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## hr_employee_type

Employee types

> Odoo model `hr.employee.type`, added by the `hr` module.

> New in 20.0; in earlier versions contract types were in `hr_contract_type`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Code |
| `country_id` | integer |  | Country |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_employee_category

Employee tags

> Odoo model `hr.employee.category`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## hr_employee_location

Employee's work location by day

> Odoo model `hr.employee.location`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `date` | date |  | Date |
| `work_location_id` | integer |  | Work location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `work_location_id` | [`hr_work_location`](#hr_work_location) | Equals hr_work_location.id |

## hr_employee_departure

Employee departure records

> Odoo model `hr.employee.departure`, added by the `hr` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `departure_reason_id` | integer |  | Departure reason |
| `departure_description` | text |  | Departure description |
| `departure_date` | date |  | Departure date |
| `dismissal_date` | date |  | Notice date |
| `action_date` | date |  | Date the employee will be archived |
| `apply_date` | date |  | Date the action was applied |
| `last_contract_date_end` | date |  | End of the last contract |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `departure_reason_id` | [`hr_departure_reason`](#hr_departure_reason) | Equals hr_departure_reason.id |

## hr_departure_reason

Employee departure reasons

> Odoo model `hr.departure.reason`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `country_id` | integer |  | Country |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## hr_work_location

Work locations

> Odoo model `hr.work.location`, added by the `hr` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `location_type` | varchar |  | Type (home: Home, office: Office, other: Other) |
| `location_number` | varchar |  | Location number |
| `address_id` | integer |  | Address (contact record) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_payroll_structure_type

Salary structure types

> Odoo model `hr.payroll.structure.type`, added by the `hr` module.

> Payroll computation is in the Enterprise edition; Community has no payroll table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `default_resource_calendar_id` | integer |  | Default working schedule |
| `country_id` | integer |  | Country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `default_resource_calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## hr_expense

Expenses

> Odoo model `hr.expense`, added by the `hr_expense` module.

> The expense report table (`hr_expense_sheet`) was removed in 19.0; each expense is approved on its own.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Description |
| `product_id` | integer |  | Expense type |
| `employee_id` | integer |  | Employee who incurred the expense |
| `date` | date |  | Expense date |
| `state` | varchar |  | Status (draft: Draft, submitted: Submitted, approved: Approved, posted: Posted, in_payment: In payment, paid: Paid, refused: Refused) |
| `approval_state` | varchar |  | Approval status (submitted: Submitted, approved: Approved, refused: Refused) |
| `approval_date` | timestamp |  | Approval time |
| `split_expense_origin_id` | integer |  | Original expense that was split |
| `total_amount` | numeric |  | Amount including tax (company currency) |
| `total_amount_currency` | numeric |  | Amount including tax (expense currency) |
| `untaxed_amount` | numeric |  | Amount excluding tax (company currency) |
| `untaxed_amount_currency` | numeric |  | Amount excluding tax (expense currency) |
| `tax_amount` | numeric |  | Tax (company currency) |
| `tax_amount_currency` | numeric |  | Tax (expense currency) |
| `price_unit` | double precision |  | Unit price |
| `payment_mode` | varchar |  | Paid by (own_account: Employee, company_account: Company card) |
| `manager_id` | integer |  | Approver |
| `account_move_id` | integer |  | Journal entry |
| `sale_order_id` | integer |  | Sales order to reinvoice to [`sale_expense` module] |
| `former_sheet_id` | integer |  | Number of the expense report in the old version |
| `has_existing_bill` | boolean |  | Is there already a bill? |
| `existing_bill_id` | integer |  | Existing bill |
| `attach_receipts_to_invoice` | boolean |  | Attach receipts to the customer invoice? [`sale_expense` module] |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage |
| `department_id` | integer |  | Department |
| `product_uom_id` | integer |  | Unit of measure |
| `quantity` | numeric |  | Quantity |
| `description` | text |  | Description |
| `last_notification_date` | timestamp |  | Time of the last notification |
| `currency_id` | integer |  | Currency |
| `payment_method_line_id` | integer |  | Payment method on the journal |
| `vendor_id` | integer |  | Vendor |
| `account_id` | integer |  | Account |
| `sale_order_line_id` | integer |  | Sales order line [`sale_expense` module] |
| `message_main_attachment_id` | integer |  | Main attachment |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `employee_id` | [`hr_employee`](#hr_employee) | Equals hr_employee.id |
| `split_expense_origin_id` | [`hr_expense`](#hr_expense) | Equals hr_expense.id |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `existing_bill_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `department_id` | [`hr_department`](#hr_department) | Equals hr_department.id |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | Equals account_payment_method_line.id |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_expense_product_job_position_limit

Expense limits by job position

> Odoo model `hr.expense.product.job.position.limit`, added by the `hr_expense` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `limit_amount` | numeric |  | Upper limit |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |

## resource_calendar

Working schedules

> Odoo model `resource.calendar`, added by the `resource` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `full_time_required_hours` | double precision |  | Weekly full-time hours |
| `days_per_week` | numeric |  | Days per week |
| `hours_per_day` | numeric |  | Average hours per day |
| `hours_per_week` | numeric |  | Hours per week |
| `work_time_rate` | double precision |  | Ratio to full time |
| `calendar_type` | varchar |  | Type (fixed: Fixed, variable: Variable, undefined: Undefined) |
| `reference_calendar_id` | integer |  | Full-time schedule used for comparison |
| `leave_accrual_plan_id` | integer |  | Accrual plan linked to the schedule [`hr_holidays` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `reference_calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `leave_accrual_plan_id` | [`hr_leave_accrual_plan`](15-izin-yoklama.md#hr_leave_accrual_plan) | Equals hr_leave_accrual_plan.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## resource_calendar_attendance

Days and hours of the working schedule

> Odoo model `resource.calendar.attendance`, added by the `resource` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `date` | date |  | Date |
| `dayofweek` | varchar |  | Day (0: Monday, 1: Tuesday, 2: Wednesday, 3: Thursday, 4: Friday, 5: Saturday, 6: Sunday) |
| `day_period` | varchar |  | Part of the day (morning: Morning, afternoon: Afternoon, full_day: Full day) |
| `duration_hours` | double precision |  | Duration (hours) |
| `duration_based` | boolean |  | Defined by duration instead of a time range? |
| `recurrency_type` | varchar |  | Recurrence type (days: Days, weeks: Weeks) |
| `recurrency_interval` | integer |  | Repeat interval |
| `recurrency_end_type` | varchar |  | End of the recurrence (forever: Forever, times: Number of repetitions, date: Date) |
| `recurrency_count` | integer |  | Number of repetitions |
| `recurrency_until` | date |  | Date the recurrence ends |
| `recurrency_excluded_occurences` | jsonb |  | Days excluded from the recurrence |
| `hour_from` | double precision |  | Start hour (9.5 = 09:30) |
| `hour_to` | double precision |  | End hour (17.5 = 17:30) |
| `calendar_id` | integer |  | Working schedule |
| `recurrency` | boolean |  | Does it repeat? |
| `work_entry_type_id` | integer |  | Work entry type [`hr_work_entry` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | Equals hr_work_entry_type.id |

## resource_calendar_leaves

Public holidays and closed times in the schedule

> Odoo model `resource.calendar.leaves`, added by the `resource` module.

> If `resource_id` is empty the record applies to everyone (public holiday); if set, it is the time off of a single employee.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Reason |
| `date_from` | timestamp |  | Start time (UTC) |
| `date_to` | timestamp |  | End time (UTC) |
| `calendar_id` | integer |  | Working schedule |
| `resource_id` | integer |  | Resource record |
| `count_as` | varchar |  | How is the time counted?. Values: `absence`, `working_time` |
| `work_entry_type_id` | integer |  | Work entry type [`hr_work_entry` module] |
| `holiday_id` | integer |  | Time off record [`hr_holidays` module] |
| `elligible_for_accrual_rate` | boolean |  | Counts as worked time in time off accrual? [`hr_holidays` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `resource_id` | [`resource_resource`](#resource_resource) | Equals resource_resource.id |
| `work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `holiday_id` | [`hr_leave`](15-izin-yoklama.md#hr_leave) | Equals hr_leave.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## resource_resource

Resources: shared part of employee and work center records

> Odoo model `resource.resource`, added by the `resource` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `user_id` | integer |  | User (responsible) |
| `resource_type` | varchar |  | Type (user: Person, material: Machine) |
| `time_efficiency` | double precision |  | Efficiency (percent) |
| `calendar_id` | integer |  | Working schedule |
| `tz` | varchar |  | Time zone |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `calendar_id` | [`resource_calendar`](#resource_calendar) | Equals resource_calendar.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
