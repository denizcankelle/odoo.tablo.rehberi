# Time Off and Attendance

[← Home](../README.md) · [Türkçe](../../moduller/15-izin-yoklama.md) · 10 tables

| Table | Description |
|---|---|
| [`hr_leave`](#hr_leave) | Time off requests |
| [`hr_leave_allocation`](#hr_leave_allocation) | Time off allocations |
| [`hr_work_entry_type`](#hr_work_entry_type) | Work entry types: work, overtime and time off types |
| [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | Accrual plans |
| [`hr_leave_accrual_level`](#hr_leave_accrual_level) | Accrual levels |
| [`hr_leave_mandatory_day`](#hr_leave_mandatory_day) | Mandatory working days (days when time off cannot be taken) |
| [`hr_attendance`](#hr_attendance) | Attendance: check-in and check-out records |
| [`hr_time_rule`](#hr_time_rule) | Time rules (such as overtime) |
| [`hr_time_rule_allocation_log`](#hr_time_rule_allocation_log) | Time off allocations granted by time rules |
| [`hr_user_work_entry_employee`](#hr_user_work_entry_employee) | Employees a user follows in the work entry calendar |

## hr_leave

Time off requests

> Odoo model `hr.leave`, added by the `hr_holidays` module.

> Fields starting with `request_` are the local dates entered by the employee; `date_from` and `date_to` are UTC times. Use `request_date_from` in time off reports.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `state` | varchar |  | Status (confirm: To approve, validate1: Second approval, validate: Approved, refuse: Refused, cancel: Cancelled) |
| `user_id` | integer |  | User (responsible) |
| `private_name` | varchar |  | Description of the time off |
| `date_from` | timestamp |  | Start time (UTC) |
| `date_to` | timestamp |  | End time (UTC) |
| `number_of_days` | double precision |  | Number of days |
| `number_of_hours` | double precision |  | Number of hours |
| `request_date_from` | date |  | First day requested |
| `request_date_to` | date |  | Last day requested |
| `request_hour_from` | double precision |  | Requested start hour |
| `request_hour_to` | double precision |  | Requested end hour |
| `request_date_from_period` | varchar |  | Half of the first day (am: Morning, pm: Afternoon) |
| `request_date_to_period` | varchar |  | Half of the last day (am: Morning, pm: Afternoon) |
| `request_duration` | varchar |  | Duration type (full: Full day, am: Morning, pm: Afternoon, specific: Specific hours) |
| `meeting_id` | integer |  | Calendar record |
| `first_approver_id` | integer |  | First approver |
| `source_leave_id` | integer |  | Original time off that was split |
| `notes` | text |  | HR notes |
| `is_time_rule_trimmed` | boolean |  | Did a time rule shorten the time off? |
| `work_entry_type_id` | integer |  | Work entry type |
| `employee_company_id` | integer |  | Employee's company |
| `department_id` | integer |  | Department |
| `resource_calendar_id` | integer |  | Working schedule |
| `second_approver_id` | integer |  | Employee who gave the second approval |
| `time_rule_id` | integer |  | Time rule applied |
| `message_main_attachment_id` | integer |  | Main attachment |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `meeting_id` | [`calendar_event`](20-takvim.md#calendar_event) | Equals calendar_event.id |
| `first_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `source_leave_id` | [`hr_leave`](#hr_leave) | Equals hr_leave.id |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `employee_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `second_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `time_rule_id` | [`hr_time_rule`](#hr_time_rule) | Equals hr_time_rule.id |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | Equals ir_attachment.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_leave_allocation

Time off allocations

> Odoo model `hr.leave.allocation`, added by the `hr_holidays` module.

> Remaining time off: approved allocations minus approved time off. Only meaningful for work entry types that require an allocation.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Description |
| `employee_id` | integer |  | Employee |
| `state` | varchar |  | Status (confirm: To approve, validate1: Second approval, validate: Approved, refuse: Refused) |
| `date_from` | date |  | Start of the allocation's validity |
| `date_to` | date |  | End of the allocation's validity; empty means no limit |
| `number_of_days` | double precision |  | Number of days granted |
| `approver_id` | integer |  | First approver |
| `last_accrual` | date |  | Date of the last accrual |
| `lastcall` | date |  | Date of the last accrual computation |
| `nextcall` | date |  | Date of the next accrual computation |
| `yearly_accrued_days` | double precision |  | Days accrued during the year |
| `carried_over_days_expiration_date` | date |  | Expiration date of carried-over days |
| `previous_carryover_number_of_days` | double precision |  | Number of days in the previous carryover |
| `work_entry_type_id` | integer |  | Work entry type |
| `employee_company_id` | integer |  | Employee's company |
| `manager_id` | integer |  | Manager |
| `notes` | text |  | Notes |
| `number_of_hours` | double precision |  | Number of hours |
| `second_approver_id` | integer |  | Employee who gave the second approval |
| `department_id` | integer |  | Department |
| `accrual_plan_id` | integer |  | Accrual plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `employee_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `manager_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `second_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `accrual_plan_id` | [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | Equals hr_leave_accrual_plan.id |

## hr_work_entry_type

Work entry types: work, overtime and time off types

> Odoo model `hr.work.entry.type`, added by the `hr_work_entry` module.

> In 20.0 time off types were moved here as well; in earlier versions they were in `hr_leave_type`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Payroll code |
| `count_as` | varchar |  | How is it counted? (working_time: Working time, absence: Absence) |
| `request_unit` | varchar |  | Unit for requesting time off (day: Day, half_day: Half day, hour: Hour) [`hr_holidays` module] |
| `unit_of_measure` | varchar |  | Unit of the allocation (day: Day, hour: Hour) [`hr_holidays` module] |
| `requires_allocation` | boolean |  | Is a prior allocation required? [`hr_holidays` module] |
| `leave_validation_type` | varchar |  | Time off approval (no_validation: No approval, hr: HR, manager: Manager, both: Manager and HR) [`hr_holidays` module] |
| `allocation_validation_type` | varchar |  | Allocation approval (no_validation: No approval, hr: HR, manager: Manager, both: Manager and HR) [`hr_holidays` module] |
| `employee_requests` | boolean |  | Can employees request an allocation? [`hr_holidays` module] |
| `unpaid` | boolean |  | Is it unpaid? [`hr_holidays` module] |
| `include_public_holidays_in_duration` | boolean |  | Count public holidays as time off too? [`hr_holidays` module] |
| `support_document` | boolean |  | Ask for a supporting document? [`hr_holidays` module] |
| `count_days_as` | varchar |  | Day counting (working: Working days, calendar: Calendar days) [`hr_holidays` module] |
| `allows_negative` | boolean |  | Is a negative balance allowed? [`hr_holidays` module] |
| `max_allowed_negative` | integer |  | Maximum negative balance [`hr_holidays` module] |
| `time_off_selectable` | boolean |  | Can it be selected as time off? [`hr_holidays` module] |
| `amount_rate` | double precision |  | Pay multiplier |
| `display_code` | jsonb | 3 | Short code shown in the calendar [translatable] |
| `resource_calendar_selectable` | boolean |  | Can it be selected in the working schedule? |
| `create_calendar_meeting` | boolean |  | Show the time off in the calendar? [`hr_holidays` module] |
| `hide_on_dashboard` | boolean |  | Hide on the time off dashboard? [`hr_holidays` module] |
| `leave_notif_subtype_id` | integer |  | Subtype of the time off notification [`hr_holidays` module] |
| `allocation_notif_subtype_id` | integer |  | Subtype of the allocation notification [`hr_holidays` module] |
| `allow_request_on_top` | boolean |  | Can it be requested on top of other time off? [`hr_holidays` module] |
| `external_code` | varchar |  | Code in the external system |
| `country_id` | integer |  | Country |
| `description` | jsonb |  | Description [translatable] |
| `elligible_for_accrual_rate` | boolean |  | Counts as worked time in time off accrual? [`hr_holidays` module] |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `leave_notif_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | Equals mail_message_subtype.id |
| `allocation_notif_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | Equals mail_message_subtype.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |

## hr_leave_accrual_plan

Accrual plans

> Odoo model `hr.leave.accrual.plan`, added by the `hr_holidays` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `transition_mode` | varchar |  | Level transition (immediately: Immediately, end_of_accrual: At the end of the accrual period) |
| `is_based_on_worked_time` | boolean |  | Is it based on worked time? |
| `accrued_gain_time` | varchar |  | When time is accrued (start: Start of the period, end: End of the period) |
| `can_be_carryover` | boolean |  | Is it carried over to the next year? |
| `carryover_date` | varchar |  | Carryover time (year_start: Start of the year, allocation: Allocation date, other: Specific day) |
| `carryover_day` | varchar |  | Day of the carryover |
| `carryover_month` | varchar |  | Month of the carryover (1: January, 2: February, 3: March, 4: April, 5: May, 6: June, 7: July, 8: August, 9: September, 10: October, 11: November, 12: December) |
| `work_entry_type_id` | integer |  | Work entry type |
| `added_value_type` | varchar |  | Unit of the accrual. Values: `day`, `hour` |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_leave_accrual_level

Accrual levels

> Odoo model `hr.leave.accrual.level`, added by the `hr_holidays` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `start_count` | integer |  | Time after which the level starts |
| `start_type` | varchar |  | Unit of the time (day: Day, month: Month, year: Year) |
| `added_value` | numeric |  | Amount accrued |
| `added_value_type` | varchar |  | Unit of the accrued amount (day: Day, hour: Hour) |
| `frequency` | varchar |  | Accrual frequency (hourly: Hourly, daily: Daily, weekly: Weekly, bimonthly: Twice a month, monthly: Monthly, biyearly: Twice a year, yearly: Yearly, worked_hours: Per hour worked) |
| `cap_accrued_time` | boolean |  | Is there a cap on the accumulated time? |
| `maximum_leave` | numeric |  | Maximum amount to accumulate |
| `cap_accrued_time_yearly` | boolean |  | Is there a yearly accrual cap? |
| `maximum_leave_yearly` | numeric |  | Maximum amount accrued per year |
| `action_with_unused_accruals` | varchar |  | Unused time (lost: Lost, all: Carried over) |
| `max_carriedover_duration` | integer |  | Maximum duration carried over |
| `milestone_date` | varchar |  | Start of the level (creation: When allocated, after: After a given time) |
| `week_day` | varchar |  | Day of the weekly accrual (0: Monday, 1: Tuesday, 2: Wednesday, 3: Thursday, 4: Friday, 5: Saturday, 6: Sunday) |
| `first_day` | varchar |  | First day for accrual twice a month |
| `second_day` | varchar |  | Second day for accrual twice a month |
| `first_month` | varchar |  | First month for accrual twice a year (1: January, 2: February, 3: March, 4: April, 5: May, 6: June) |
| `first_month_day` | varchar |  | Day of the first month for accrual twice a year |
| `second_month` | varchar |  | Second month for accrual twice a year (7: July, 8: August, 9: September, 10: October, 11: November, 12: December) |
| `second_month_day` | varchar |  | Day of the second month for accrual twice a year |
| `yearly_month` | varchar |  | Month of the yearly accrual (1: January, 2: February, 3: March, 4: April, 5: May, 6: June, 7: July, 8: August, 9: September, 10: October, 11: November, 12: December) |
| `yearly_day` | varchar |  | Day of the yearly accrual |
| `carryover_options` | varchar |  | Carryover limit (unlimited: Unlimited, limited: Limited) |
| `accrual_validity` | boolean |  | Do carried-over days expire? |
| `accrual_validity_count` | integer |  | Validity period of the carried-over days |
| `accrual_validity_type` | varchar |  | Unit of the validity period (day: Day, month: Month) |
| `accrual_plan_id` | integer |  | Accrual plan |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `accrual_plan_id` | [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | Equals hr_leave_accrual_plan.id |

## hr_leave_mandatory_day

Mandatory working days (days when time off cannot be taken)

> Odoo model `hr.leave.mandatory.day`, added by the `hr_holidays` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `start_date` | date |  | Start |
| `end_date` | date |  | End |
| `resource_calendar_id` | integer |  | Working schedule |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_attendance

Attendance: check-in and check-out records

> Odoo model `hr.attendance`, added by the `hr_attendance` module.

> Times are in UTC. If `check_out` is empty, the employee is still checked in.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `date` | date |  | Attendance day |
| `state` | varchar |  | Status (draft: Draft, validated: Approved, refused: Refused) |
| `check_in` | timestamp |  | Check-in time (UTC) |
| `check_out` | timestamp |  | Check-out time (UTC) |
| `worked_hours` | double precision |  | Time worked (hours) |
| `break_duration` | double precision |  | Break duration |
| `in_mode` | varchar |  | Check-in method (kiosk: Kiosk, systray: Odoo menu, manual: Manual, technical: System) |
| `out_mode` | varchar |  | Check-out method (kiosk: Kiosk, systray: Odoo menu, manual: Manual, technical: System, auto_check_out: Automatic) |
| `in_ip_address` | varchar |  | IP address at check-in |
| `out_ip_address` | varchar |  | IP address at check-out |
| `in_location` | varchar |  | Location at check-in |
| `out_location` | varchar |  | Location at check-out |
| `source_attendance_id` | integer |  | Source attendance record |
| `in_latitude` | numeric |  | Latitude at check-in |
| `in_longitude` | numeric |  | Longitude at check-in |
| `in_browser` | varchar |  | Browser at check-in |
| `out_latitude` | numeric |  | Latitude at check-out |
| `out_longitude` | numeric |  | Longitude at check-out |
| `out_browser` | varchar |  | Browser at check-out |
| `day_of_date` | varchar |  | Day of the week (0: Monday, 1: Tuesday, 2: Wednesday, 3: Thursday, 4: Friday, 5: Saturday, 6: Sunday) |
| `source_stale` | boolean |  | Did the source record change later? |
| `work_entry_type_id` | integer |  | Work entry type |
| `time_rule_id` | integer |  | Time rule applied |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `source_attendance_id` | [`hr_attendance`](#hr_attendance) | Equals hr_attendance.id |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `time_rule_id` | [`hr_time_rule`](#hr_time_rule) | Equals hr_time_rule.id |

## hr_time_rule

Time rules (such as overtime)

> Odoo model `hr.time.rule`, added by the `hr_work_entry` module.

> New in 20.0; it replaced the `hr_attendance_overtime_rule` table of 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Rule name |
| `week_start` | varchar |  | First day of the week (0: Monday, 1: Tuesday, 2: Wednesday, 3: Thursday, 4: Friday, 5: Saturday, 6: Sunday) |
| `threshold_operator` | varchar |  | Condition (exceed: If exceeded, less_than: If less) |
| `expected_hours` | double precision |  | Usual working hours |
| `quantity_period` | varchar |  | Period (day: Day, week: Week) |
| `timing_start` | double precision |  | Start hour |
| `timing_stop` | double precision |  | End hour |
| `employee_tolerance` | double precision |  | Tolerance in favor of the employee |
| `employer_tolerance` | double precision |  | Tolerance in favor of the employer |
| `apply_on_public_holidays` | boolean |  | Apply on public holidays? |
| `leave_compensation_rate` | double precision |  | Rate granted as time off [`hr_holidays` module] |
| `allocation_type_id` | integer |  | Time off type granted in return [`hr_holidays` module] |
| `employee_domain` | varchar |  | Filter of the employees the rule applies to |
| `working_hours_mode` | varchar |  | Basis of the usual hours (schedule_day: Day in the schedule, schedule_week: Week in the schedule, day: Fixed hours per day, week: Fixed hours per week) |
| `calendar_source` | varchar |  | Schedule compared with (employee: Employee's schedule, reference: Specified schedule) |
| `apply_monday` | boolean |  | Apply on Mondays? |
| `apply_tuesday` | boolean |  | Apply on Tuesdays? |
| `apply_wednesday` | boolean |  | Apply on Wednesdays? |
| `apply_thursday` | boolean |  | Apply on Thursdays? |
| `apply_friday` | boolean |  | Apply on Fridays? |
| `apply_saturday` | boolean |  | Apply on Saturdays? |
| `apply_sunday` | boolean |  | Apply on Sundays? |
| `description` | text |  | Description |
| `country_id` | integer |  | Country |
| `resource_calendar_id` | integer |  | Working schedule |
| `work_entry_type_id` | integer |  | Work entry type |
| `amount_rate` | double precision |  | Pay rate |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `allocation_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | Equals hr_work_entry_type.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## hr_time_rule_allocation_log

Time off allocations granted by time rules

> Odoo model `hr.time.rule.allocation.log`, added by the `hr_holidays` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `allocation_id` | integer |  | Allocation |
| `days` | double precision |  | Days granted |
| `res_model` | varchar |  | Model name of the related record |
| `res_id` | integer |  | Number of the related record; the model field tells its table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `allocation_id` | [`hr_leave_allocation`](#hr_leave_allocation) | Equals hr_leave_allocation.id |

## hr_user_work_entry_employee

Employees a user follows in the work entry calendar

> Odoo model `hr.user.work.entry.employee`, added by the `hr_work_entry` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `employee_id` | integer |  | Employee |
| `user_id` | integer |  | User |
| `is_checked` | boolean |  | Is it checked? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
