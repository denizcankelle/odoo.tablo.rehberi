# Inventory and Delivery

[← Home](../README.md) · [Türkçe](../../moduller/09-stok.md) · 27 tables

| Table | Description |
|---|---|
| [`stock_quant`](#stock_quant) | Stock on hand by product, location, lot, package and owner |
| [`stock_move`](#stock_move) | Stock moves |
| [`stock_move_line`](#stock_move_line) | Stock move details: lot, serial number, package and shelf |
| [`stock_picking`](#stock_picking) | Transfers (delivery notes): receipts, deliveries, internal transfers |
| [`stock_picking_type`](#stock_picking_type) | Stock operation types (receipt, delivery, transfer) |
| [`stock_picking_batch`](#stock_picking_batch) | Batch transfers and wave picking |
| [`stock_location`](#stock_location) | Stock locations (places in the warehouse, customer, vendor, inventory adjustment) |
| [`stock_warehouse`](#stock_warehouse) | Warehouses |
| [`stock_lot`](#stock_lot) | Lot and serial numbers |
| [`stock_package`](#stock_package) | Packages and pallets |
| [`stock_package_type`](#stock_package_type) | Package types and dimensions |
| [`stock_package_history`](#stock_package_history) | History of package moves |
| [`stock_route`](#stock_route) | Stock routes |
| [`stock_rule`](#stock_rule) | Stock rules (pull, push, buy, manufacture) |
| [`stock_warehouse_orderpoint`](#stock_warehouse_orderpoint) | Minimum and maximum stock rules (replenishment) |
| [`stock_putaway_rule`](#stock_putaway_rule) | Putaway rules |
| [`stock_storage_category`](#stock_storage_category) | Storage categories |
| [`stock_storage_category_capacity`](#stock_storage_category_capacity) | Capacity of storage categories |
| [`stock_reference`](#stock_reference) | References that link stock documents to each other |
| [`stock_scrap_reason_tag`](#stock_scrap_reason_tag) | Scrap reasons |
| [`product_removal`](#product_removal) | Removal strategies (such as FIFO, LIFO, FEFO) |
| [`stock_landed_cost`](#stock_landed_cost) | Landed cost documents (such as freight or customs) |
| [`stock_landed_cost_lines`](#stock_landed_cost_lines) | Landed cost items |
| [`stock_valuation_adjustment_lines`](#stock_valuation_adjustment_lines) | Split of the landed cost over products |
| [`delivery_carrier`](#delivery_carrier) | Delivery methods and carriers |
| [`delivery_price_rule`](#delivery_price_rule) | Delivery price rules |
| [`delivery_zip_prefix`](#delivery_zip_prefix) | ZIP code prefixes for delivery |

## stock_quant

Stock on hand by product, location, lot, package and owner

> Odoo model `stock.quant`, added by the `stock` module.

> The current stock balance is here; the product record has no stock quantity column. There can be several rows for the same combination, so always use `SUM(quantity)`. Rows for customer and inventory adjustment locations may also exist.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `user_id` | integer |  | User who will do the count |
| `quantity` | numeric |  | Quantity on hand; in the product's base unit |
| `reserved_quantity` | numeric |  | Reserved quantity; in the product's base unit |
| `in_date` | timestamp |  | Time the goods first came in (FIFO order) |
| `inventory_quantity` | numeric |  | Counted quantity |
| `inventory_diff_quantity` | numeric |  | Count difference |
| `inventory_date` | date |  | Planned count date |
| `inventory_quantity_set` | boolean |  | Was a count entered? |
| `accounting_date` | date |  | Accounting date of the count difference [`stock_account` module] |
| `location_id` | integer |  | Stock location |
| `lot_id` | integer |  | Lot or serial number |
| `lot_properties` | jsonb |  | Values of the lot properties |
| `package_id` | integer |  | Package |
| `owner_id` | integer |  | Owner of the goods (set for consignment stock) |
| `expiration_date` | timestamp |  | Expiration or end-of-validity date [`product_expiry` module] |
| `removal_date` | timestamp |  | Date by which it should be removed from stock [`product_expiry` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `lot_id` | [`stock_lot`](#stock_lot) | Equals stock_lot.id |
| `package_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_move

Stock moves

> Odoo model `stock.move`, added by the `stock` module.

> Planned and completed moves are kept together. The condition `state = 'done'` is mandatory for completed ones. The `usage` values of the locations at both ends of the move tell whether it is incoming or outgoing. The `name` column was removed in 19.0; in 20.0 the `product_uom` column was renamed `uom_id`, and scrap records are also kept here with `is_scrap`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reference` | varchar |  | Document number |
| `picking_id` | integer |  | Transfer |
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Delivery address |
| `date` | timestamp |  | Time it was done; if not done yet, the planned time |
| `state` | varchar |  | Status (draft: New, waiting: Waiting for another move, confirmed: Waiting for stock, partially_available: Partially available, assigned: Ready, done: Done, cancel: Cancelled) |
| `date_deadline` | timestamp |  | Deadline |
| `product_uom_qty` | numeric |  | Requested quantity; in the move's unit of measure |
| `product_qty` | numeric |  | Requested quantity; in the product's base unit |
| `quantity` | numeric |  | Done or reserved quantity; in the move's unit of measure |
| `quantity_product_uom` | numeric |  | Done quantity; in the product's base unit |
| `uom_id` | integer |  | Unit of measure of the move |
| `location_id` | integer |  | Source location |
| `location_dest_id` | integer |  | Destination location |
| `is_scrap` | boolean |  | Is it a scrap move? |
| `is_inventory` | boolean |  | Is it an inventory count move? |
| `inventory_name` | varchar |  | Description of the count |
| `price_unit` | double precision |  | Unit cost |
| `value` | numeric |  | Stock value of the move (company currency) [`stock_account` module] |
| `rule_id` | integer |  | Stock rule that created the move |
| `origin` | varchar |  | Source document |
| `origin_returned_move_id` | integer |  | Original move being returned |
| `restrict_partner_id` | integer |  | Only from goods of this owner |
| `warehouse_id` | integer |  | Replenishment warehouse |
| `reservation_date` | date |  | Date the reservation will be made |
| `packaging_uom_id` | integer |  | Packaging unit |
| `packaging_uom_qty` | double precision |  | Packaging quantity |
| `account_move_id` | integer |  | Journal entry [`stock_account` module] |
| `to_refund` | boolean |  | Should the return reduce the delivered quantity of the order? [`stock_account` module] |
| `is_in` | boolean |  | Is it a valued incoming move? [`stock_account` module] |
| `is_out` | boolean |  | Is it a valued outgoing move? [`stock_account` module] |
| `is_dropship` | boolean |  | Is it a dropship? [`stock_account` module] |
| `sale_line_id` | integer |  | Sales order line [`sale_stock` module] |
| `purchase_line_id` | integer |  | Purchase order line [`purchase_stock` module] |
| `production_id` | integer |  | Manufacturing order that produced the product with this move [`mrp` module] |
| `raw_material_production_id` | integer |  | Manufacturing order that consumed the component with this move [`mrp` module] |
| `created_production_id` | integer |  | Manufacturing order created for this need [`mrp` module] |
| `unbuild_id` | integer |  | Unbuild order [`mrp` module] |
| `consume_unbuild_id` | integer |  | Unbuild order that made the consumption [`mrp` module] |
| `bom_line_id` | integer |  | Bill of materials line [`mrp` module] |
| `byproduct_id` | integer |  | By-product line [`mrp` module] |
| `workorder_id` | integer |  | Work order [`mrp` module] |
| `unit_factor` | double precision |  | Quantity per finished unit [`mrp` module] |
| `is_subcontract` | boolean |  | Is it a subcontracting receipt? [`mrp_subcontracting` module] |
| `repair_id` | integer |  | Repair order [`repair` module] |
| `repair_line_type` | varchar |  | Repair line (add: Added, remove: Removed, recycle: Recycled) [`repair` module] |
| `additional` | boolean |  | Was it added to the transfer later? |
| `procure_method` | varchar |  | Supply method (make_to_stock: From stock, make_to_order: From the previous move) |
| `delay_alert_date` | timestamp |  | Delay alert date |
| `description_picking_manual` | text |  | Description typed manually |
| `next_serial` | varchar |  | First serial or lot number to generate |
| `next_serial_count` | integer |  | Number of serial or lot numbers to generate |
| `should_replenish_scrapped` | boolean |  | Replenish the scrapped quantity? |
| `priority` | varchar |  | Priority. Values: `0`, `1` |
| `forecasted_location_id` | integer |  | Final location the need was computed for |
| `picked` | boolean |  | Picked? |
| `propagate_cancel` | boolean |  | Propagate cancellation to the next move? |
| `picking_type_id` | integer |  | Stock operation type |
| `orderpoint_id` | integer |  | Reordering rule |
| `production_group_id` | integer |  | Manufacturing order group [`mrp` module] |
| `operation_id` | integer |  | Operation in the bill of materials [`mrp` module] |
| `cost_share` | numeric |  | Share of the cost (percent) [`mrp` module] |
| `weight` | numeric |  | Weight [`stock_delivery` module] |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `picking_id` | [`stock_picking`](#stock_picking) | Equals stock_picking.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `rule_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `origin_returned_move_id` | [`stock_move`](#stock_move) | Equals stock_move.id |
| `restrict_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `packaging_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | Equals sale_order_line.id |
| `purchase_line_id` | [`purchase_order_line`](07-satinalma.md#purchase_order_line) | Equals purchase_order_line.id |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `raw_material_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `created_production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | Equals mrp_unbuild.id |
| `consume_unbuild_id` | [`mrp_unbuild`](10-uretim.md#mrp_unbuild) | Equals mrp_unbuild.id |
| `bom_line_id` | [`mrp_bom_line`](10-uretim.md#mrp_bom_line) | Equals mrp_bom_line.id |
| `byproduct_id` | [`mrp_bom_byproduct`](10-uretim.md#mrp_bom_byproduct) | Equals mrp_bom_byproduct.id |
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |
| `repair_id` | [`repair_order`](11-onarim-bakim.md#repair_order) | Equals repair_order.id |
| `forecasted_location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `orderpoint_id` | [`stock_warehouse_orderpoint`](#stock_warehouse_orderpoint) | Equals stock_warehouse_orderpoint.id |
| `production_group_id` | [`mrp_production_group`](10-uretim.md#mrp_production_group) | Equals mrp_production_group.id |
| `operation_id` | [`mrp_routing_workcenter`](10-uretim.md#mrp_routing_workcenter) | Equals mrp_routing_workcenter.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_move_line

Stock move details: lot, serial number, package and shelf

> Odoo model `stock.move.line`, added by the `stock` module.

> Use this table to trace a lot or serial number.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `move_id` | integer |  | Stock move |
| `picking_id` | integer |  | Transfer (delivery note) |
| `product_id` | integer |  | Product variant |
| `date` | timestamp |  | Time it was done |
| `state` | varchar |  | Status of the move (draft: New, waiting: Waiting for another move, confirmed: Waiting for stock, partially_available: Partially available, assigned: Ready, done: Done, cancel: Cancelled) |
| `quantity` | numeric |  | Quantity; in the line's unit of measure |
| `quantity_product_uom` | numeric |  | Quantity; in the product's base unit |
| `lot_name` | varchar |  | Lot or serial number to be created |
| `location_id` | integer |  | Source location |
| `location_dest_id` | integer |  | Destination location |
| `package_id` | integer |  | Source package |
| `result_package_id` | integer |  | Destination package |
| `is_entire_pack` | boolean |  | Was the entire package moved? |
| `package_history_id` | integer |  | Package history |
| `expiration_date` | timestamp |  | Expiration date [`product_expiry` module] |
| `uom_id` | integer |  | Unit of measure |
| `picked` | boolean |  | Picked? |
| `lot_id` | integer |  | Lot or serial number |
| `owner_id` | integer |  | Owner of the goods (set for consignment stock) |
| `workorder_id` | integer |  | Work order [`mrp` module] |
| `production_id` | integer |  | Manufacturing order [`mrp` module] |
| `removal_date` | timestamp |  | Date by which it should be removed from stock [`product_expiry` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](#stock_move) | Equals stock_move.id |
| `picking_id` | [`stock_picking`](#stock_picking) | Equals stock_picking.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `package_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `result_package_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `package_history_id` | [`stock_package_history`](#stock_package_history) | Equals stock_package_history.id |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `lot_id` | [`stock_lot`](#stock_lot) | Equals stock_lot.id |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `workorder_id` | [`mrp_workorder`](10-uretim.md#mrp_workorder) | Equals mrp_workorder.id |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_picking

Transfers (delivery notes): receipts, deliveries, internal transfers

> Odoo model `stock.picking`, added by the `stock` module.

> The direction is given by the `code` field of the operation type linked through `picking_type_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Document number (e.g. WH/OUT/00012) |
| `partner_id` | integer |  | Customer or vendor address |
| `state` | varchar |  | Status (draft: Draft, waiting: Waiting for another operation, confirmed: Waiting for stock, assigned: Ready, done: Done, cancel: Cancelled) |
| `move_type` | varchar |  | Shipping policy (direct: As soon as possible, one: All at once) |
| `user_id` | integer |  | Responsible |
| `origin` | varchar |  | Source document |
| `note` | text |  | Note |
| `backorder_id` | integer |  | Previous transfer the remaining quantity comes from |
| `return_id` | integer |  | Transfer that this one returns |
| `priority` | varchar |  | Priority (0: Normal, 1: Urgent) |
| `scheduled_date` | timestamp |  | Scheduled time |
| `date_deadline` | timestamp |  | Deadline |
| `date_done` | timestamp |  | Completion time |
| `has_deadline_issue` | boolean |  | Is it late? |
| `location_id` | integer |  | Source location |
| `location_dest_id` | integer |  | Destination location |
| `printed` | boolean |  | Was it printed? |
| `is_locked` | boolean |  | Is it locked? |
| `batch_id` | integer |  | Batch transfer |
| `batch_sequence` | integer |  | Position in the batch transfer |
| `sale_id` | integer |  | Sales order [`sale_stock` module] |
| `carrier_price` | double precision |  | Shipping cost [`stock_delivery` module] |
| `carrier_tracking_ref` | varchar |  | Shipment tracking number [`stock_delivery` module] |
| `weight` | numeric |  | Weight [`stock_delivery` module] |
| `return_reason_id` | integer |  | Return reason [`sale_stock` module] |
| `picking_properties` | jsonb |  | Values of the properties |
| `show_return` | boolean |  | Show the return button? |
| `picking_type_id` | integer |  | Stock operation type |
| `owner_id` | integer |  | Owner of the goods (set for consignment stock) |
| `shipping_weight` | numeric |  | Shipping weight |
| `project_id` | integer |  | Project [`project_stock` module] |
| `pos_session_id` | integer |  | POS session [`pos_stock` module] |
| `pos_order_id` | integer |  | Point of sale order [`pos_stock` module] |
| `carrier_id` | integer |  | Delivery method [`stock_delivery` module] |
| `company_id` | integer |  | Company |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale_stock` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `backorder_id` | [`stock_picking`](#stock_picking) | Equals stock_picking.id |
| `return_id` | [`stock_picking`](#stock_picking) | Equals stock_picking.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `batch_id` | [`stock_picking_batch`](#stock_picking_batch) | Equals stock_picking_batch.id |
| `sale_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `return_reason_id` | [`return_reason`](05-satis.md#return_reason) | Equals return_reason.id |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `owner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `pos_session_id` | [`pos_session`](17-satis-noktasi.md#pos_session) | Equals pos_session.id |
| `pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |
| `carrier_id` | [`delivery_carrier`](#delivery_carrier) | Equals delivery_carrier.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## stock_picking_type

Stock operation types (receipt, delivery, transfer)

> Odoo model `stock.picking.type`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | varchar |  | Direction of the operation (incoming: Receipt, outgoing: Delivery, internal: Internal transfer, mrp_operation: Manufacturing, repair_operation: Repair, dropship: Dropship) |
| `move_type` | varchar |  | Shipping policy (direct: As soon as possible, one: All at once) |
| `default_location_src_id` | integer |  | Default source location |
| `default_location_dest_id` | integer |  | Default destination location |
| `return_picking_type_id` | integer |  | Operation type used for returns |
| `warehouse_id` | integer |  | Warehouse |
| `use_create_lots` | boolean |  | Can new lot or serial numbers be created? |
| `use_existing_lots` | boolean |  | Can existing lot or serial numbers be used? |
| `show_entire_packs` | boolean |  | Can packages be moved as a whole? |
| `print_label` | boolean |  | Generate a shipping label? |
| `reservation_method` | varchar |  | Reservation time (at_confirm: At confirmation, manual: Manual, by_date: Before the scheduled date) |
| `reservation_days_before` | integer |  | How many days in advance to reserve |
| `create_backorder` | varchar |  | New document for the remaining quantity (ask: Ask, always: Always, never: Never) |
| `auto_batch` | boolean |  | Create batch transfers automatically? |
| `batch_max_lines` | integer |  | Maximum lines in a batch transfer |
| `batch_max_pickings` | integer |  | Maximum transfers in a batch |
| `picking_properties_definition` | jsonb |  | Definition of the properties on transfers |
| `analytic_costs` | boolean |  | Charge the cost to the project? [`project_stock_account` module] |
| `dispatch_management` | boolean |  | Use dispatch planning? [`stock_fleet` module] |
| `barcode` | varchar |  | Barcode |
| `allocated_location_id` | integer |  | Location of goods allocated to an order |
| `set_package_type` | boolean |  | Ask for the package type? |
| `reservation_days_before_priority` | integer |  | How many days in advance to reserve for urgent documents |
| `auto_show_allocation_report` | boolean |  | Open the allocation report automatically? |
| `auto_print_delivery_slip` | boolean |  | Print the delivery slip automatically? |
| `auto_print_return_slip` | boolean |  | Print the return slip automatically? |
| `auto_print_product_labels` | boolean |  | Print product labels automatically? |
| `product_label_format` | varchar |  | Product label format |
| `auto_print_lot_labels` | boolean |  | Print lot labels automatically? |
| `lot_label_format` | varchar |  | Lot label format |
| `auto_print_reception_report` | boolean |  | Print the allocation report automatically? |
| `auto_print_reception_report_labels` | boolean |  | Print allocation labels automatically? |
| `auto_print_packages` | boolean |  | Print the packing list automatically? |
| `auto_print_package_label` | boolean |  | Print the package label automatically? |
| `package_label_to_print` | varchar |  | Package label format (pdf: PDF, zpl: Label printer) |
| `batch_group_by_partner` | boolean |  | Split batch transfers by contact? |
| `batch_group_by_destination` | boolean |  | Split batch transfers by destination country? |
| `batch_group_by_src_loc` | boolean |  | Split batch transfers by source location? |
| `batch_group_by_dest_loc` | boolean |  | Split batch transfers by destination location? |
| `batch_group_by_carrier` | boolean |  | Split batch transfers by delivery method? [`stock_delivery` module] |
| `batch_max_weight` | integer |  | Maximum weight in a batch transfer [`stock_delivery` module] |
| `batch_auto_confirm` | boolean |  | Confirm batch transfers automatically? |
| `batch_properties_definition` | jsonb |  | Definition of the properties on batch transfers |
| `wave_group_by_product` | boolean |  | Split waves by product? |
| `wave_group_by_category` | boolean |  | Split waves by product category? |
| `wave_group_by_location` | boolean |  | Split waves by location? |
| `wave_group_by_date` | boolean |  | Split waves by date? |
| `wave_date_granularity` | varchar |  | Date range in waves (day: Day, week: Week) |
| `use_create_components_lots` | boolean |  | Can new lots be created for components? [`mrp` module] |
| `auto_confirm_production` | boolean |  | Confirm manufacturing orders automatically? [`mrp` module] |
| `auto_print_done_production_order` | boolean |  | Print the manufacturing order when done? [`mrp` module] |
| `auto_print_done_mrp_product_labels` | boolean |  | Print labels of the finished product? [`mrp` module] |
| `mrp_product_label_to_print` | varchar |  | Format of the product label in manufacturing [`mrp` module] |
| `auto_print_done_mrp_lot` | boolean |  | Print the label of the produced lot? [`mrp` module] |
| `done_mrp_lot_label_to_print` | varchar |  | Format of the produced lot label [`mrp` module] |
| `auto_print_mrp_reception_report` | boolean |  | Print the allocation report in manufacturing? [`mrp` module] |
| `auto_print_mrp_reception_report_labels` | boolean |  | Print allocation labels in manufacturing? [`mrp` module] |
| `auto_print_generated_mrp_lot` | boolean |  | Print the label when a lot number is generated? [`mrp` module] |
| `generated_mrp_lot_label_to_print` | varchar |  | Format of the generated lot label [`mrp` module] |
| `wo_properties_definition` | jsonb |  | Definition of the properties on work orders [`mrp` module] |
| `auto_print_cmr_report` | boolean |  | Print the CMR transport document? [`stock_fleet` module] |
| `default_product_location_src_id` | integer |  | Location the repaired product is taken from [`repair` module] |
| `default_product_location_dest_id` | integer |  | Location the repaired product is put in [`repair` module] |
| `default_remove_location_dest_id` | integer |  | Location of removed parts [`repair` module] |
| `default_recycle_location_dest_id` | integer |  | Location of recycled parts [`repair` module] |
| `repair_properties_definition` | jsonb |  | Definition of the properties on repair orders [`repair` module] |
| `auto_print_carrier_labels` | boolean |  | Print shipping labels? [`stock_delivery` module] |
| `auto_print_export_documents` | boolean |  | Print export documents? [`stock_delivery` module] |
| `sequence_id` | integer |  | Number sequence |
| `color` | integer |  | Number of the color used on screen |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `default_location_src_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `default_location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `return_picking_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `allocated_location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `default_product_location_src_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `default_product_location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `default_remove_location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `default_recycle_location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_picking_batch

Batch transfers and wave picking

> Odoo model `stock.picking.batch`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `state` | varchar |  | Status (draft: Draft, in_progress: In progress, done: Done, cancel: Cancelled) |
| `user_id` | integer |  | User (responsible) |
| `is_wave` | boolean |  | Is it a wave? |
| `vehicle_category_id` | integer |  | Vehicle category [`stock_fleet` module] |
| `dock_id` | integer |  | Loading dock [`stock_fleet` module] |
| `description` | varchar |  | Description |
| `priority` | varchar |  | Priority |
| `picking_type_id` | integer |  | Stock operation type |
| `scheduled_date` | timestamp |  | Scheduled time |
| `vehicle_id` | integer |  | Vehicle [`stock_fleet` module] |
| `driver_id` | integer |  | Driver (contact record) [`stock_fleet` module] |
| `end_date` | timestamp |  | End date [`stock_fleet` module] |
| `company_id` | integer |  | Company |
| `properties` | jsonb |  | Values of user-defined properties |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `vehicle_category_id` | [`fleet_vehicle_model_category`](12-filo.md#fleet_vehicle_model_category) | Equals fleet_vehicle_model_category.id |
| `dock_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `vehicle_id` | [`fleet_vehicle`](12-filo.md#fleet_vehicle) | Equals fleet_vehicle.id |
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_location

Stock locations (places in the warehouse, customer, vendor, inventory adjustment)

> Odoo model `stock.location`, added by the `stock` module.

> Use the condition `usage = 'internal'` for stock on hand. Customers and vendors are locations too; goods issued are a move from an `internal` location to a `customer` location.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Location name |
| `complete_name` | varchar |  | Full name including parent locations (e.g. WH/Stock/Shelf 1) |
| `usage` | varchar |  | Type (internal: Internal, view: View (heading), customer: Customer, supplier: Vendor, inventory: Inventory adjustment and loss, production: Production, transit: In transit) |
| `location_id` | integer |  | Parent location |
| `warehouse_id` | integer |  | Warehouse of the location |
| `replenish_location` | boolean |  | Is it a replenished location? |
| `barcode` | varchar |  | Barcode |
| `cyclic_inventory_frequency` | integer |  | How often it is counted, in days |
| `last_inventory_date` | date |  | Date of the last count |
| `next_inventory_date` | date |  | Date of the next count |
| `valuation_account_id` | integer |  | Stock valuation account [`stock_account` module] |
| `company_id` | integer |  | Company; empty means a shared location |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `removal_strategy_id` | integer |  | Removal strategy |
| `storage_category_id` | integer |  | Storage category |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `valuation_account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `removal_strategy_id` | [`product_removal`](#product_removal) | Equals product_removal.id |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | Equals stock_storage_category.id |

## stock_warehouse

Warehouses

> Odoo model `stock.warehouse`, added by the `stock` module.

> This is the warehouse definition; it holds no stock. Stock is in locations (`stock_location`); the warehouse's main stock location is in `lot_stock_id`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Short name (e.g. WH) |
| `partner_id` | integer |  | Warehouse address |
| `view_location_id` | integer |  | Root location of the warehouse |
| `lot_stock_id` | integer |  | Main stock location |
| `reception_steps` | varchar |  | Receipts (one_step: One step, two_steps: Two steps, three_steps: Three steps with quality control) |
| `delivery_steps` | varchar |  | Deliveries (ship_only: One step, pick_ship: Pick and ship, pick_pack_ship: Pick, pack and ship) |
| `wh_input_stock_loc_id` | integer |  | Destination location |
| `wh_qc_stock_loc_id` | integer |  | Quality control location |
| `wh_output_stock_loc_id` | integer |  | Source location |
| `wh_pack_stock_loc_id` | integer |  | Packing location |
| `in_type_id` | integer |  | Receipt operation type |
| `out_type_id` | integer |  | Delivery operation type |
| `int_type_id` | integer |  | Internal transfer operation type |
| `pick_type_id` | integer |  | Picking operation type |
| `pack_type_id` | integer |  | Packing operation type |
| `qc_type_id` | integer |  | Quality control operation type |
| `store_type_id` | integer |  | Storage operation type |
| `xdock_type_id` | integer |  | Cross-dock operation type |
| `reception_route_id` | integer |  | Receipt route |
| `delivery_route_id` | integer |  | Delivery route |
| `mto_pull_id` | integer |  | Make-to-order (MTO) rule |
| `manufacture_steps` | varchar |  | Manufacturing steps (mrp_one_step: One step, pbm: Pick components, then manufacture, pbm_sam: Pick components, manufacture, store) [`mrp` module] |
| `manu_type_id` | integer |  | Manufacturing operation type [`mrp` module] |
| `manufacture_pull_id` | integer |  | Manufacturing rule [`mrp` module] |
| `buy_pull_id` | integer |  | Purchase rule [`purchase_stock` module] |
| `pos_type_id` | integer |  | Point of sale operation type [`pos_stock` module] |
| `repair_type_id` | integer |  | Repair operation type [`repair` module] |
| `subcontracting_to_resupply` | boolean |  | Send materials to the subcontractor? [`mrp_subcontracting` module] |
| `pbm_loc_id` | integer |  | Pre-production location [`mrp` module] |
| `sam_loc_id` | integer |  | Post-production location [`mrp` module] |
| `manufacture_mto_pull_id` | integer |  | Make-to-order manufacturing rule [`mrp` module] |
| `pbm_mto_pull_id` | integer |  | Pre-production picking rule [`mrp` module] |
| `sam_rule_id` | integer |  | Post-production storage rule [`mrp` module] |
| `pbm_type_id` | integer |  | Pre-production picking operation type [`mrp` module] |
| `sam_type_id` | integer |  | Post-production storage operation type [`mrp` module] |
| `pbm_route_id` | integer |  | Pre-production picking route [`mrp` module] |
| `subcontracting_mto_pull_id` | integer |  | Make-to-order subcontracting rule [`mrp_subcontracting` module] |
| `subcontracting_pull_id` | integer |  | Subcontracting from stock rule [`mrp_subcontracting` module] |
| `subcontracting_route_id` | integer |  | Route for resupplying the subcontractor [`mrp_subcontracting` module] |
| `subcontracting_type_id` | integer |  | Subcontracting operation type [`mrp_subcontracting` module] |
| `subcontracting_resupply_type_id` | integer |  | Operation type for sending materials to the subcontractor [`mrp_subcontracting` module] |
| `repair_mto_pull_id` | integer |  | Make-to-order repair rule [`repair` module] |
| `subcontracting_dropshipping_pull_id` | integer |  | Rule for dropshipping to the subcontractor [`mrp_subcontracting_dropshipping` module] |
| `opening_hours` | integer |  | In-store pickup hours [`website_sale_collect` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `view_location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `lot_stock_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `wh_input_stock_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `wh_qc_stock_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `wh_output_stock_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `wh_pack_stock_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `in_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `out_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `int_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `pick_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `pack_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `qc_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `store_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `xdock_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `reception_route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `delivery_route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `mto_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `manu_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `manufacture_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `buy_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `pos_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `repair_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `pbm_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `sam_loc_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `manufacture_mto_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `pbm_mto_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `sam_rule_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `pbm_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `sam_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `pbm_route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `subcontracting_mto_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `subcontracting_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `subcontracting_route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `subcontracting_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `subcontracting_resupply_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `repair_mto_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `subcontracting_dropshipping_pull_id` | [`stock_rule`](#stock_rule) | Equals stock_rule.id |
| `opening_hours` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_lot

Lot and serial numbers

> Odoo model `stock.lot`, added by the `stock` module.

> The tracking type is given by the `tracking` field of the product template. The stock of a lot is in `stock_quant`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Lot or serial number |
| `product_id` | integer |  | Product variant |
| `ref` | varchar |  | Internal reference |
| `expiration_date` | timestamp |  | Expiration date [`product_expiry` module] |
| `use_date` | timestamp |  | Best-before date [`product_expiry` module] |
| `removal_date` | timestamp |  | Removal date [`product_expiry` module] |
| `alert_date` | timestamp |  | Alert date [`product_expiry` module] |
| `product_expiry_reminded` | boolean |  | Was the expiration reminder sent? [`product_expiry` module] |
| `standard_price` | jsonb |  | Unit cost of the lot [per company, `stock_account` module] |
| `location_id` | integer |  | The only location of the lot; empty if spread over several |
| `note` | text |  | Note |
| `lot_properties` | jsonb |  | Values of the lot properties |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_package

Packages and pallets

> Odoo model `stock.package`, added by the `stock` module.

> Renamed from `stock_quant_package` to `stock_package` in 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Package number |
| `parent_package_id` | integer |  | Package it is inside |
| `package_dest_id` | integer |  | Package it will go into |
| `pack_date` | date |  | Packing date |
| `location_id` | integer |  | Package location |
| `complete_name` | varchar |  | Full name including parent records |
| `package_type_id` | integer |  | Package type |
| `shipping_weight` | double precision |  | Shipping weight |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_package_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `package_dest_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `package_type_id` | [`stock_package_type`](#stock_package_type) | Equals stock_package_type.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_package_type

Package types and dimensions

> Odoo model `stock.package.type`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `height` | double precision |  | Height |
| `width` | double precision |  | Width |
| `packaging_length` | double precision |  | Length |
| `base_weight` | double precision |  | Empty weight |
| `package_use` | varchar |  | Usage (disposable: Disposable, reusable: Reusable) |
| `shipper_package_code` | varchar |  | Code at the carrier [`stock_delivery` module] |
| `package_carrier_type` | varchar |  | Carrier [`stock_delivery` module] |
| `sequence_id` | integer |  | Number sequence |
| `max_weight` | double precision |  | Maximum weight |
| `barcode` | varchar |  | Barcode |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sequence_id` | [`ir_sequence`](24-sistem.md#ir_sequence) | Equals ir_sequence.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_package_history

History of package moves

> Odoo model `stock.package.history`, added by the `stock` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `package_name` | varchar |  | Package number |
| `parent_orig_id` | integer |  | Previous parent package |
| `parent_dest_id` | integer |  | New parent package |
| `outermost_dest_id` | integer |  | Outermost package |
| `parent_orig_name` | varchar |  | Number of the previous parent package |
| `parent_dest_name` | varchar |  | Number of the new parent package |
| `location_id` | integer |  | Stock location |
| `location_dest_id` | integer |  | Destination stock location |
| `package_id` | integer |  | Package |
| `production_id` | integer |  | Manufacturing order [`mrp` module] |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_orig_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `parent_dest_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `outermost_dest_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `package_id` | [`stock_package`](#stock_package) | Equals stock_package.id |
| `production_id` | [`mrp_production`](10-uretim.md#mrp_production) | Equals mrp_production.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_route

Stock routes

> Odoo model `stock.route`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `product_selectable` | boolean |  | Can it be selected on products? |
| `product_categ_selectable` | boolean |  | Can it be selected on categories? |
| `warehouse_selectable` | boolean |  | Can it be selected on warehouses? |
| `package_type_selectable` | boolean |  | Can it be selected on package types? |
| `sale_selectable` | boolean |  | Can it be selected on sales order lines? [`sale_stock` module] |
| `shipping_selectable` | boolean |  | Can it be selected on delivery methods? [`stock_delivery` module] |
| `supplied_wh_id` | integer |  | Supplied warehouse |
| `supplier_wh_id` | integer |  | Supplying warehouse |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplied_wh_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `supplier_wh_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_rule

Stock rules (pull, push, buy, manufacture)

> Odoo model `stock.rule`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `action` | varchar |  | Action of the rule (pull: Pull, push: Push, pull_push: Pull and push, buy: Buy, manufacture: Manufacture) |
| `location_src_id` | integer |  | Source location |
| `location_dest_id` | integer |  | Destination location |
| `location_dest_from_rule` | boolean |  | Take the destination location from the rule? |
| `partner_address_id` | integer |  | Address |
| `propagate_carrier` | boolean |  | Carry the delivery method over to the next document? |
| `delay` | integer |  | Lead time (days) |
| `auto` | varchar |  | Automatic move (manual: Separate operation, transparent: No step added) |
| `route_sequence` | integer |  | Position of the route |
| `push_domain` | varchar |  | Filter of the moves the push rule applies to |
| `route_id` | integer |  | Stock route |
| `procure_method` | varchar |  | Supply method (make_to_stock: From stock, make_to_order: Make to order, mts_else_mto: Make to order if not in stock) |
| `picking_type_id` | integer |  | Stock operation type |
| `propagate_cancel` | boolean |  | Propagate cancellation to the next move? |
| `warehouse_id` | integer |  | Warehouse |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `location_src_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_dest_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `partner_address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `picking_type_id` | [`stock_picking_type`](#stock_picking_type) | Equals stock_picking_type.id |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_warehouse_orderpoint

Minimum and maximum stock rules (replenishment)

> Odoo model `stock.warehouse.orderpoint`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Rule number |
| `bom_id` | integer |  | Bill of materials to use [`mrp` module] |
| `product_id` | integer |  | Product variant |
| `trigger` | varchar |  | Trigger (auto: Automatic, manual: Manual) |
| `product_min_qty` | numeric |  | Minimum stock |
| `product_max_qty` | numeric |  | Maximum stock |
| `qty_to_order_computed` | numeric |  | Computed quantity to order |
| `qty_to_order_manual` | numeric |  | Quantity to order entered manually |
| `daily_demand` | numeric |  | Daily demand |
| `min_max_based_on` | varchar |  | Period used to compute minimum and maximum stock. Values: `one_week`, `one_month`, `three_months`, `one_year`, `last_year`, `last_year_2`, `last_year_3`, `last_year_quarter`, `custom` |
| `snoozed_until` | date |  | Snoozed until |
| `deadline_date` | date |  | Latest order date |
| `replenishment_uom_id` | integer |  | Order multiple |
| `supplier_id` | integer |  | Vendor price line [`purchase_stock` module] |
| `min_max_based_on_factor` | integer |  | Percentage applied to the computed demand |
| `warehouse_id` | integer |  | Warehouse |
| `location_id` | integer |  | Stock location |
| `route_id` | integer |  | Stock route |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bom_id` | [`mrp_bom`](10-uretim.md#mrp_bom) | Equals mrp_bom.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `replenishment_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | Equals uom_uom.id |
| `supplier_id` | [`product_supplierinfo`](08-urun.md#product_supplierinfo) | Equals product_supplierinfo.id |
| `warehouse_id` | [`stock_warehouse`](#stock_warehouse) | Equals stock_warehouse.id |
| `location_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `route_id` | [`stock_route`](#stock_route) | Equals stock_route.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_putaway_rule

Putaway rules

> Odoo model `stock.putaway.rule`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `location_in_id` | integer |  | Location where goods arrive |
| `location_out_id` | integer |  | Sublocation to store them in |
| `sublocation` | varchar |  | Sublocation choice (no: None, last_used: Last used, closest_location: Closest) |
| `category_id` | integer |  | Category |
| `storage_category_id` | integer |  | Storage category |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `location_in_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `location_out_id` | [`stock_location`](#stock_location) | Equals stock_location.id |
| `category_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | Equals stock_storage_category.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_storage_category

Storage categories

> Odoo model `stock.storage.category`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `allow_new_product` | varchar |  | New product (empty: If empty, same: If it is the same product, mixed: Mixed allowed) |
| `max_weight` | numeric |  | Maximum weight |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_storage_category_capacity

Capacity of storage categories

> Odoo model `stock.storage.category.capacity`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `quantity` | double precision |  | Maximum quantity |
| `storage_category_id` | integer |  | Storage category |
| `package_type_id` | integer |  | Package type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `storage_category_id` | [`stock_storage_category`](#stock_storage_category) | Equals stock_storage_category.id |
| `package_type_id` | [`stock_package_type`](#stock_package_type) | Equals stock_package_type.id |

## stock_reference

References that link stock documents to each other

> Odoo model `stock.reference`, added by the `stock` module.

> Replaced the `procurement_group` table in 19.0.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Reference (e.g. order number) |

## stock_scrap_reason_tag

Scrap reasons

> Odoo model `stock.scrap.reason.tag`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

## product_removal

Removal strategies (such as FIFO, LIFO, FEFO)

> Odoo model `product.removal`, added by the `stock` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `method` | jsonb |  | Technical name of the method [translatable] |

## stock_landed_cost

Landed cost documents (such as freight or customs)

> Odoo model `stock.landed.cost`, added by the `stock_landed_costs` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Document number |
| `date` | date |  | Date |
| `state` | varchar |  | Status (draft: Draft, done: Posted, cancel: Cancelled) |
| `target_model` | varchar |  | Applied to (picking: Transfer, manufacturing: Manufacturing order) |
| `account_journal_id` | integer |  | Journal |
| `vendor_bill_id` | integer |  | Source vendor bill |
| `amount_total` | numeric |  | Total landed cost |
| `description` | text |  | Description |
| `account_move_id` | integer |  | Related accounting document |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `account_journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |
| `vendor_bill_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | Equals account_move.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## stock_landed_cost_lines

Landed cost items

> Odoo model `stock.landed.cost.lines`, added by the `stock_landed_costs` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `product_id` | integer |  | Product variant |
| `price_unit` | numeric |  | Cost amount |
| `split_method` | varchar |  | Split method (equal: Equal, by_quantity: By quantity, by_current_cost_price: By current cost, by_weight: By weight, by_volume: By volume) |
| `cost_id` | integer |  | Landed cost document |
| `account_id` | integer |  | Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `cost_id` | [`stock_landed_cost`](#stock_landed_cost) | Equals stock_landed_cost.id |
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | Equals account_account.id |

## stock_valuation_adjustment_lines

Split of the landed cost over products

> Odoo model `stock.valuation.adjustment.lines`, added by the `stock_landed_costs` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `move_id` | integer |  | Stock move |
| `product_id` | integer |  | Product variant |
| `cost_line_id` | integer |  | Landed cost item |
| `former_cost` | numeric |  | Previous value |
| `additional_landed_cost` | numeric |  | Added cost |
| `final_cost` | numeric |  | New value |
| `cost_id` | integer |  | Landed cost document |
| `quantity` | numeric |  | Quantity |
| `weight` | numeric |  | Weight |
| `volume` | numeric |  | Volume |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `move_id` | [`stock_move`](#stock_move) | Equals stock_move.id |
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `cost_line_id` | [`stock_landed_cost_lines`](#stock_landed_cost_lines) | Equals stock_landed_cost_lines.id |
| `cost_id` | [`stock_landed_cost`](#stock_landed_cost) | Equals stock_landed_cost.id |

## delivery_carrier

Delivery methods and carriers

> Odoo model `delivery.carrier`, added by the `delivery` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `product_id` | integer |  | Shipping service product |
| `delivery_type` | varchar |  | Provider (fixed: Fixed price, base_on_rule: Based on rules, in_store: In-store pickup, gelato: Gelato) |
| `allow_cash_on_delivery` | boolean |  | Offer cash on delivery? |
| `integration_level` | varchar |  | Integration level (rate: Rate only, rate_and_ship: Rate and shipment) |
| `prod_environment` | boolean |  | Is it the production environment? |
| `invoice_policy` | varchar |  | Shipping invoice (estimated: Estimated cost, real: Real cost) |
| `tracking_url` | varchar |  | Tracking link |
| `margin` | double precision |  | Margin rate added to the shipping price |
| `fixed_margin` | double precision |  | Margin amount added to the shipping price |
| `free_over` | boolean |  | Free above a certain amount? |
| `amount` | double precision |  | Free shipping threshold |
| `max_volume` | double precision |  | Maximum volume |
| `carrier_description` | jsonb |  | Description shown to the customer [translatable] |
| `shipping_insurance` | integer |  | Insurance percentage |
| `debug_logging` | boolean |  | Log the carrier connection? |
| `return_label_on_delivery` | boolean |  | Also generate a return label at delivery? |
| `get_return_label_from_portal` | boolean |  | Can the customer get the return label from the portal? |
| `enable_delivery_estimate` | boolean |  | Show the estimated delivery date? [`website_sale` module] |
| `delivery_estimate_lead_days` | integer |  | Preparation time in the estimate (days) [`website_sale` module] |
| `delivery_estimate_range_days` | integer |  | Date range in the estimate (days) [`website_sale` module] |
| `delivery_calendar_id` | integer |  | Working schedule used in the estimate [`website_sale` module] |
| `max_weight` | double precision |  | Maximum weight |
| `fixed_price` | double precision |  | Fixed price |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale` module] |
| `is_published` | boolean |  | Published on the website? [`website_sale` module] |
| `publish_on` | timestamp |  | Planned publication time [`website_sale` module] |
| `published_date` | timestamp |  | Time of publication [`website_sale` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `delivery_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## delivery_price_rule

Delivery price rules

> Odoo model `delivery.price.rule`, added by the `delivery` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `variable` | varchar |  | Value the condition checks (weight: Weight, volume: Volume, wv: Weight x volume, price: Price, quantity: Quantity) |
| `operator` | varchar |  | Comparison operator. Values: `==`, `<=`, `<`, `>=`, `>` |
| `max_value` | double precision |  | Value compared with |
| `list_base_price` | double precision |  | Fixed price |
| `list_price` | double precision |  | Price added per unit |
| `variable_factor` | varchar |  | Value the added price is multiplied by. Values: `weight`, `volume`, `wv`, `price`, `quantity` |
| `carrier_id` | integer |  | Delivery method |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `carrier_id` | [`delivery_carrier`](#delivery_carrier) | Equals delivery_carrier.id |

## delivery_zip_prefix

ZIP code prefixes for delivery

> Odoo model `delivery.zip.prefix`, added by the `delivery` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Prefix |
