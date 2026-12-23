# Repairs and Maintenance

[← Home](../README.md) · [Türkçe](../../moduller/11-onarim-bakim.md) · 8 tables

| Table | Description |
|---|---|
| [`repair_order`](#repair_order) | Repair orders |
| [`repair_service_line`](#repair_service_line) | Services provided in repairs |
| [`repair_tags`](#repair_tags) | Repair tags |
| [`maintenance_equipment`](#maintenance_equipment) | Equipment under maintenance |
| [`maintenance_equipment_category`](#maintenance_equipment_category) | Equipment categories |
| [`maintenance_request`](#maintenance_request) | Maintenance requests |
| [`maintenance_stage`](#maintenance_stage) | Maintenance stages |
| [`maintenance_team`](#maintenance_team) | Maintenance teams |

## repair_order

Repair orders

> Odoo model `repair.order`, added by the `repair` module.

> Added and removed parts are in `stock_move`, linked through `repair_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Repair number |
| `move_id` | integer |  | Stock move of the repaired product |
| `picking_id` | integer |  | Transfer the product came in with |
| `product_id` | integer |  | Product being repaired |
| `partner_id` | integer |  | Customer |
| `state` | varchar |  | Status (draft: New, confirmed: Confirmed, done: Repaired, cancel: Cancelled) |
| `user_id` | integer |  | Responsible |
| `priority` | varchar |  | Priority (0: Normal, 1: Urgent) |
| `internal_notes` | text |  | Internal notes |
| `under_warranty` | boolean |  | Is it under warranty? |
| `schedule_date` | timestamp |  | Scheduled time |
| `product_qty` | numeric |  | Quantity repaired |
| `sale_order_id` | integer |  | Sales order |
| `product_location_src_id` | integer |  | Product location before the repair |
| `product_location_dest_id` | integer |  | Product location after the repair |
| `location_id` | integer |  | Location the parts are taken from |
| `location_dest_id` | integer |  | Location of the added parts |
| `parts_location_id` | integer |  | Location of removed parts |
| `recycle_location_id` | integer |  | Location of recycled parts |
| `is_parts_available` | boolean |  | Are all parts available? |
| `is_parts_late` | boolean |  | Are any parts late? |
| `repair_properties` | jsonb |  | Values of the properties |
| `uom_id` | integer |  | Unit of measure |
| `lot_id` | integer |  | Lot or serial number |
| `picking_type_id` | integer |  | Stock operation type |
| `sale_order_line_id` | integer |  | Sales order line |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](09-stok.md#stock_move) | Equals stock_move.id |
| `picking_id` | [`stock_picking`](09-stok.md#stock_picking) | Equals stock_picking.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `product_location_src_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `product_location_dest_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `parts_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `recycle_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `lot_id` | [`stock_lot`](09-stok.md#stock_lot) | Equals stock_lot.id |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## repair_service_line

Services provided in repairs

> Odoo model `repair.service.line`, added by the `repair` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `repair_id` | integer |  | Repair order |
| `uom_id` | integer |  | Unit of measure |
| `quantity` | numeric |  | Quantity |
| `description` | jsonb |  | Description [translatable] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `repair_id` | [`repair_order`](#repair_order) | Equals repair_order.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## repair_tags

Repair tags

> Odoo model `repair.tags`, added by the `repair` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## maintenance_equipment

Equipment under maintenance

> Odoo model `maintenance.equipment`, added by the `maintenance` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Equipment name [translatable] |
| `partner_id` | integer |  | Vendor |
| `employee_id` | integer |  | Employee it is assigned to [`hr_maintenance` module] |
| `serial_no` | varchar |  | Serial number |
| `model` | varchar |  | Model |
| `category_id` | integer |  | Equipment category |
| `partner_ref` | varchar |  | Vendor reference |
| `owner_user_id` | integer |  | Owner user |
| `assign_date` | date |  | Assignment date |
| `effective_date` | date |  | Date it was put into use |
| `warranty_date` | date |  | Warranty end date |
| `scrap_date` | date |  | Scrap date |
| `equipment_assign_to` | varchar |  | Who uses it? (department: Department, employee: Employee, vehicle: Vehicle, other: Other) |
| `department_id` | integer |  | Department it is assigned to [`hr_maintenance` module] |
| `maintenance_count` | integer |  | Number of maintenance requests |
| `maintenance_open_count` | integer |  | Number of open maintenance requests |
| `expected_mtbf` | integer |  | Expected time between failures (days) |
| `location_id` | integer |  | Stock location [`stock_maintenance` module] |
| `cost` | double precision |  | Purchase cost |
| `equipment_properties` | jsonb |  | Values of the properties |
| `equipment_req_properties_definition` | jsonb |  | Definition of the properties on maintenance requests |
| `maintenance_team_id` | integer |  | Maintenance team |
| `technician_user_id` | integer |  | Technician |
| `note` | text |  | Note |
| `vehicle_id` | integer |  | Vehicle [`fleet_maintenance` module] |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `category_id` | [`maintenance_equipment_category`](#maintenance_equipment_category) | Equals maintenance_equipment_category.id |
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | Equals hr_department.id |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `maintenance_team_id` | [`maintenance_team`](#maintenance_team) | Equals maintenance_team.id |
| `technician_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | Equals fleet_vehicle.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## maintenance_equipment_category

Equipment categories

> Odoo model `maintenance.equipment.category`, added by the `maintenance` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `technician_user_id` | integer |  | Responsible technician |
| `equipment_properties_definition` | jsonb |  | Definition of the properties on equipment |
| `note` | jsonb |  | Note [translatable] |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `technician_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## maintenance_request

Maintenance requests

> Odoo model `maintenance.request`, added by the `maintenance` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Subject of the request |
| `employee_id` | integer |  | Employee [`hr_maintenance` module] |
| `state` | varchar |  | Status (normal: In progress, changes_requested: Changes requested, approved: Approved, done: Done, cancelled: Cancelled) |
| `owner_user_id` | integer |  | User who created the request |
| `equipment_id` | integer |  | Equipment |
| `stage_id` | integer |  | Stage |
| `priority` | varchar |  | Priority. Values: `0`, `1`, `2`, `3` |
| `maintenance_type` | varchar |  | Type (corrective: Corrective, preventive: Preventive) |
| `schedule_date` | timestamp |  | Scheduled start |
| `schedule_end` | timestamp |  | Scheduled end |
| `duration` | double precision |  | Duration (hours) |
| `close_date` | date |  | Close date |
| `recurring_maintenance` | boolean |  | Is it recurrent? |
| `description` | text |  | Description |
| `instruction_text` | text |  | Instruction text |
| `equipment_req_properties` | jsonb |  | Values of the properties |
| `category_id` | integer |  | Category |
| `maintenance_team_id` | integer |  | Maintenance team |
| `repeat_interval` | integer |  | Repeat interval |
| `repeat_unit` | varchar |  | Unit of the repeat interval. Values: `day`, `week`, `month`, `year` |
| `repeat_type` | varchar |  | End of the recurrence (forever: Forever, until: Until a date) |
| `repeat_until` | date |  | Date the recurrence ends |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `equipment_id` | [`maintenance_equipment`](#maintenance_equipment) | Equals maintenance_equipment.id |
| `stage_id` | [`maintenance_stage`](#maintenance_stage) | Equals maintenance_stage.id |
| `category_id` | [`maintenance_equipment_category`](#maintenance_equipment_category) | Equals maintenance_equipment_category.id |
| `maintenance_team_id` | [`maintenance_team`](#maintenance_team) | Equals maintenance_team.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## maintenance_stage

Maintenance stages

> Odoo model `maintenance.stage`, added by the `maintenance` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `sequence` | integer |  | Sequence |

## maintenance_team

Maintenance teams

> Odoo model `maintenance.team`, added by the `maintenance` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `alias_id` | integer |  | Linked email alias |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | Equals mail_alias.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
