# Manufacturing

[← Home](../README.md) · [Türkçe](../../moduller/10-uretim.md) · 14 tables

| Table | Description |
|---|---|
| [`mrp_production`](#mrp_production) | Manufacturing orders |
| [`mrp_production_group`](#mrp_production_group) | Manufacturing order groups |
| [`mrp_workorder`](#mrp_workorder) | Work orders: operations of a manufacturing order |
| [`mrp_bom`](#mrp_bom) | Bills of materials |
| [`mrp_bom_line`](#mrp_bom_line) | Bill of materials components |
| [`mrp_bom_byproduct`](#mrp_bom_byproduct) | By-products of the bill of materials |
| [`mrp_routing_workcenter`](#mrp_routing_workcenter) | Bill of materials operations (routing) |
| [`mrp_workcenter`](#mrp_workcenter) | Work centers |
| [`mrp_workcenter_tag`](#mrp_workcenter_tag) | Work center tags |
| [`mrp_workcenter_capacity`](#mrp_workcenter_capacity) | Work center capacity by product |
| [`mrp_workcenter_productivity`](#mrp_workcenter_productivity) | Work center time records (work and downtime) |
| [`mrp_workcenter_productivity_loss`](#mrp_workcenter_productivity_loss) | Reasons for productivity loss |
| [`mrp_workcenter_productivity_loss_type`](#mrp_workcenter_productivity_loss_type) | Categories of productivity loss |
| [`mrp_unbuild`](#mrp_unbuild) | Unbuild orders |

## mrp_production

Manufacturing orders

> Odoo model `mrp.production`, added by the `mrp` module.

> Consumed components and finished products are in `stock_move`: components are linked through `raw_material_production_id`, products through `production_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Manufacturing order number |
| `bom_id` | integer |  | Bill of materials |
| `product_id` | integer |  | Product to manufacture |
| `state` | varchar |  | Status (draft: Draft, confirmed: Confirmed, progress: In progress, to_close: To close, done: Done, cancel: Cancelled) |
| `user_id` | integer |  | Responsible |
| `backorder_sequence` | integer |  | Sequence number of the split order |
| `product_qty` | numeric |  | Quantity to produce; in the order's unit of measure |
| `product_uom_qty` | double precision |  | Quantity to produce; in the product's base unit |
| `qty_producing` | numeric |  | Quantity being produced now |
| `uom_id` | integer |  | Unit of measure of the order |
| `origin` | varchar |  | Source document |
| `reservation_state` | varchar |  | Component status (confirmed: Waiting, assigned: Ready, waiting: Waiting for another operation) |
| `date_start` | timestamp |  | Planned start; the actual start once production begins |
| `date_finished` | timestamp |  | Planned end; the actual end once production finishes |
| `date_deadline` | timestamp |  | Deadline |
| `priority` | varchar |  | Priority (0: Normal, 1: Urgent) |
| `is_planned` | boolean |  | Were the operations planned? |
| `is_locked` | boolean |  | Are the consumed quantities locked? |
| `location_src_id` | integer |  | Location the components are taken from |
| `location_dest_id` | integer |  | Location the finished product is put in |
| `production_location_id` | integer |  | Production location |
| `extra_cost` | double precision |  | Extra cost per unit [`mrp_account` module] |
| `allow_workorder_dependencies` | boolean |  | Do work orders depend on each other? |
| `is_outdated_bom` | boolean |  | Was the bill of materials changed later? |
| `duration_expected` | double precision |  | Expected total duration (minutes) |
| `duration` | double precision |  | Actual total duration (minutes) |
| `subcontractor_id` | integer |  | Subcontractor [`mrp_subcontracting` module] |
| `previous_date_start` | timestamp |  | Previous planned start |
| `project_id` | integer |  | Project [`project_mrp` module] |
| `subcontract_extra_move_id` | integer |  | Entry for the extra subcontracting cost [`mrp_subcontracting_purchase` module] |
| `production_group_id` | integer |  | Manufacturing order group |
| `picking_type_id` | integer |  | Stock operation type |
| `forecasted_location_id` | integer |  | Final location the need was computed for |
| `product_description_variants` | varchar |  | Text of the custom product values chosen by the customer |
| `orderpoint_id` | integer |  | Reordering rule |
| `propagate_cancel` | boolean |  | Propagate cancellation to the next move? |
| `note` | text |  | Note |
| `sale_line_id` | integer |  | Sales order line [`sale_mrp` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | Equals mrp_bom.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `location_src_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `production_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `subcontractor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `subcontract_extra_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `production_group_id` | [`mrp_production_group`](#mrp_production_group) | Equals mrp_production_group.id |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `forecasted_location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](09-stok.md#stock_warehouse_orderpoint) | Equals stock_warehouse_orderpoint.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_production_group

Manufacturing order groups

> Odoo model `mrp.production.group`, added by the `mrp` module.

> Links manufacturing orders that were split or that triggered one another.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Group name |

## mrp_workorder

Work orders: operations of a manufacturing order

> Odoo model `mrp.workorder`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Operation name |
| `state` | varchar |  | Status (blocked: Blocked, ready: Ready, progress: In progress, done: Done, cancel: Cancelled) |
| `workcenter_id` | integer |  | Work center |
| `production_id` | integer |  | Manufacturing order |
| `production_availability` | varchar |  | Component status (confirmed: Waiting, assigned: Ready, waiting: Waiting for another operation) |
| `qty_produced` | numeric |  | Quantity produced |
| `date_start` | timestamp |  | Start time |
| `date_finished` | timestamp |  | End time |
| `duration_expected` | numeric |  | Expected duration (minutes) |
| `duration` | double precision |  | Actual duration (minutes) |
| `duration_unit` | double precision |  | Duration per unit (minutes) |
| `duration_percent` | integer |  | Duration deviation (percent) |
| `costs_hour` | double precision |  | Hourly cost of the work center at that time |
| `leave_id` | integer |  | Time slot reserved in the calendar |
| `barcode` | varchar |  | Barcode |
| `production_date` | timestamp |  | Start of the manufacturing order |
| `qty_reported_from_previous_wo` | numeric |  | Quantity carried over from the previous work order |
| `operation_id` | integer |  | Operation in the bill of materials |
| `cost_mode` | varchar |  | How the labor cost is computed. Values: `actual`, `estimated` |
| `cost` | double precision |  | Cost |
| `sequence` | integer |  | Sequence |
| `properties` | jsonb |  | Values of user-defined properties |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | Equals mrp_workcenter.id |
| `production_id` | [`mrp_production`](#mrp_production) | Equals mrp_production.id |
| `leave_id` | [`resource_calendar_leaves`](14-calisan.md#resource_calendar_leaves) | Equals resource_calendar_leaves.id |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |

## mrp_bom

Bills of materials

> Odoo model `mrp.bom`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar |  | Bill of materials reference |
| `product_tmpl_id` | integer |  | Template of the manufactured product |
| `product_id` | integer |  | Variant; empty means all variants |
| `type` | varchar |  | Type (normal: Manufacture, phantom: Kit, subcontract: Subcontracting) |
| `product_qty` | numeric |  | Quantity the bill of materials produces |
| `uom_id` | integer |  | Unit of the produced quantity |
| `sequence` | integer |  | Sequence; the first bill of materials of a product is used |
| `ready_to_produce` | varchar |  | Considered ready to produce (all_available: When all components are available, asap: When the components of the first operation are available) |
| `allow_operation_dependencies` | boolean |  | Can operations depend on each other? |
| `produce_delay` | integer |  | Manufacturing lead time (days) |
| `days_to_prepare_mo` | integer |  | Preparation time (days) |
| `batch_size` | numeric |  | Batch size |
| `enable_batch_size` | boolean |  | Use a batch size? |
| `continuous` | boolean |  | Is it continuous production? |
| `picking_type_id` | integer |  | Manufacturing operation type |
| `extra_cost` | numeric |  | Extra cost per unit [`mrp_account` module] |
| `note` | text |  | Note |
| `project_id` | integer |  | Project [`project_mrp` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `picking_type_id` | [`stock_picking_type`](09-stok.md#stock_picking_type) | Equals stock_picking_type.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_bom_line

Bill of materials components

> Odoo model `mrp.bom.line`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bom_id` | integer |  | Bill of materials it belongs to |
| `product_tmpl_id` | integer |  | Product template |
| `product_id` | integer |  | Component |
| `product_qty` | numeric |  | Quantity (for the quantity the bill of materials produces) |
| `operation_id` | integer |  | Operation where the component is consumed |
| `cost_share` | numeric |  | Share of the cost within the kit (percent) [`purchase_mrp` module] |
| `uom_id` | integer |  | Unit of measure |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | Equals mrp_bom.id |
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_bom_byproduct

By-products of the bill of materials

> Odoo model `mrp.bom.byproduct`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bom_id` | integer |  | Bill of materials |
| `product_id` | integer |  | Product variant |
| `operation_id` | integer |  | Operation that yields the by-product |
| `product_qty` | numeric |  | Quantity |
| `uom_id` | integer |  | Unit of measure |
| `cost_share` | numeric |  | Share of the cost (percent) |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | Equals mrp_bom.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `operation_id` | [`mrp_routing_workcenter`](#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_routing_workcenter

Bill of materials operations (routing)

> Odoo model `mrp.routing.workcenter`, added by the `mrp` module.

> There is no separate routing table; operations are linked directly to the bill of materials.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Operation name |
| `bom_id` | integer |  | Bill of materials |
| `time_mode` | varchar |  | How the duration is computed (manual: Fixed, auto: From past work orders) |
| `time_mode_batch` | integer |  | Number of work orders used for the average |
| `time_cycle_manual` | double precision |  | Duration entered manually (minutes) |
| `cost_mode` | varchar |  | Cost (actual: Based on actual time, estimated: Based on expected time) |
| `workcenter_id` | integer |  | Work center |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | Equals mrp_bom.id |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | Equals mrp_workcenter.id |

## mrp_workcenter

Work centers

> Odoo model `mrp.workcenter`, added by the `mrp` module.

> Its name and schedule are on the `resource_resource` record linked through `resource_id`; `name` is a copy stored here.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Code |
| `working_state` | varchar |  | Status (normal: Idle, blocked: Blocked, done: Running) |
| `oee_target` | double precision |  | Target efficiency (OEE, percent) |
| `costs_hour` | double precision |  | Cost per hour |
| `expense_account_id` | integer |  | Expense account [`mrp_account` module] |
| `analytic_distribution` | jsonb |  | Analytic distribution: pairs of analytic account number and percentage [`mrp_account` module] |
| `resource_id` | integer |  | Resource record |
| `resource_calendar_id` | integer |  | Working schedule |
| `barcode` | varchar |  | Barcode |
| `time_efficiency` | double precision |  | Efficiency (percent) |
| `note` | text |  | Note |
| `time_start` | double precision |  | Setup time (minutes) |
| `time_stop` | double precision |  | Cleanup time (minutes) |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `expense_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `resource_id` | [`resource_resource`](14-calisan.md#resource_resource) | Equals resource_resource.id |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_workcenter_tag

Work center tags

> Odoo model `mrp.workcenter.tag`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `color` | integer |  | Number of the color used on screen |

## mrp_workcenter_capacity

Work center capacity by product

> Odoo model `mrp.workcenter.capacity`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `capacity` | double precision |  | Quantity produced at the same time |
| `workcenter_id` | integer |  | Work center |
| `uom_id` | integer |  | Unit of measure |
| `time_start` | double precision |  | Setup time (minutes) |
| `time_stop` | double precision |  | Cleanup time (minutes) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | Equals mrp_workcenter.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |

## mrp_workcenter_productivity

Work center time records (work and downtime)

> Odoo model `mrp.workcenter.productivity`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User who worked |
| `date_start` | timestamp |  | Start time |
| `date_end` | timestamp |  | End time |
| `duration` | double precision |  | Duration (minutes) |
| `workcenter_id` | integer |  | Work center |
| `workorder_id` | integer |  | Work order |
| `loss_id` | integer |  | Reason for the productivity loss |
| `description` | text |  | Description |
| `account_move_line_id` | integer |  | Related journal item [`mrp_account` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `workcenter_id` | [`mrp_workcenter`](#mrp_workcenter) | Equals mrp_workcenter.id |
| `workorder_id` | [`mrp_workorder`](#mrp_workorder) | Equals mrp_workorder.id |
| `loss_id` | [`mrp_workcenter_productivity_loss`](#mrp_workcenter_productivity_loss) | Equals mrp_workcenter_productivity_loss.id |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## mrp_workcenter_productivity_loss

Reasons for productivity loss

> Odoo model `mrp.workcenter.productivity.loss`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `manual` | boolean |  | Can it be chosen as a downtime reason? |
| `loss_id` | integer |  | Category of the loss |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `loss_id` | [`mrp_workcenter_productivity_loss_type`](#mrp_workcenter_productivity_loss_type) | Equals mrp_workcenter_productivity_loss_type.id |

## mrp_workcenter_productivity_loss_type

Categories of productivity loss

> Odoo model `mrp.workcenter.productivity.loss.type`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `loss_type` | varchar |  | Category (availability: Downtime, performance: Reduced speed, quality: Quality, productive: Productive time) |

## mrp_unbuild

Unbuild orders

> Odoo model `mrp.unbuild`, added by the `mrp` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Unbuild number |
| `bom_id` | integer |  | Bill of materials |
| `product_id` | integer |  | Product variant |
| `state` | varchar |  | Status (draft: Draft, done: Done) |
| `mo_id` | integer |  | Manufacturing order of the unbuilt product |
| `location_id` | integer |  | Location the product is taken from |
| `location_dest_id` | integer |  | Location the components are put in |
| `product_qty` | numeric |  | Quantity |
| `uom_id` | integer |  | Unit of measure |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](#mrp_bom) | Equals mrp_bom.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `mo_id` | [`mrp_production`](#mrp_production) | Equals mrp_production.id |
| `location_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](09-stok.md#stock_location) | Equals stock_location.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
