# Fleet

[← Home](../README.md) · [Türkçe](../../moduller/12-filo.md) · 11 tables

| Table | Description |
|---|---|
| [`fleet_vehicle`](#fleet_vehicle) | Vehicles |
| [`fleet_vehicle_assignation_log`](#fleet_vehicle_assignation_log) | Driver history of vehicles |
| [`fleet_vehicle_log_contract`](#fleet_vehicle_log_contract) | Vehicle contracts (lease, insurance) |
| [`fleet_vehicle_log_services`](#fleet_vehicle_log_services) | Vehicle maintenance and service records |
| [`fleet_service_type`](#fleet_service_type) | Vehicle service and contract types |
| [`fleet_vehicle_model`](#fleet_vehicle_model) | Vehicle models |
| [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | Vehicle brands |
| [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | Vehicle categories |
| [`fleet_vehicle_odometer`](#fleet_vehicle_odometer) | Odometer records |
| [`fleet_vehicle_state`](#fleet_vehicle_state) | Vehicle statuses |
| [`fleet_vehicle_tag`](#fleet_vehicle_tag) | Vehicle tags |

## fleet_vehicle

Vehicles

> Odoo model `fleet.vehicle`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Vehicle name (brand, model, license plate) |
| `license_plate` | varchar |  | License plate |
| `vin_sn` | varchar |  | Chassis number (VIN) |
| `driver_id` | integer |  | Driver |
| `future_driver_id` | integer |  | Future driver |
| `manager_id` | integer |  | Fleet manager |
| `state_id` | integer |  | Vehicle status |
| `model_id` | integer |  | Vehicle model |
| `trailer_hook` | boolean |  | Does it have a trailer hitch? |
| `next_assignation_date` | date |  | Date it becomes available |
| `order_date` | date |  | Order date |
| `acquisition_date` | date |  | Registration date |
| `write_off_date` | date |  | Date it was written off |
| `odometer_unit` | varchar |  | Odometer unit (kilometers: km, miles: mi) |
| `fuel_type` | varchar |  | Fuel type (diesel: Diesel, gasoline: Gasoline, full_hybrid: Full hybrid, plug_in_hybrid_diesel: Plug-in hybrid diesel, plug_in_hybrid_gasoline: Plug-in hybrid gasoline, cng: CNG, lpg: LPG, hydrogen: Hydrogen, electric: Electric) |
| `co2` | double precision |  | CO2 emissions |
| `car_value` | double precision |  | Catalog value (including VAT) |
| `net_car_value` | double precision |  | Purchase cost |
| `residual_value` | double precision |  | Residual value |
| `plan_to_change_vehicle` | boolean |  | Is it planned to be replaced? |
| `color` | varchar |  | Color (text) |
| `location` | varchar |  | Location (text) |
| `vehicle_properties` | jsonb |  | Values of the properties |
| `future_driver_employee_id` | integer |  | Future driver (employee) [`hr_fleet` module] |
| `co2_emission_unit` | varchar |  | Unit of the CO2 emissions. Values: `g/km`, `g/mi` |
| `frame_type` | varchar |  | Bicycle frame type (diamant: Diamond, trapez: Trapeze, wave: Wave) |
| `frame_size` | double precision |  | Bicycle frame size |
| `description` | text |  | Description |
| `brand_id` | integer |  | Brand |
| `contract_date_start` | date |  | Contract start date |
| `seats` | integer |  | Number of seats |
| `model_year` | varchar |  | Model year |
| `doors` | integer |  | Number of doors |
| `transmission` | varchar |  | Transmission (manual: Manual, automatic: Automatic, semi_automatic: Semi-automatic) |
| `power_unit` | varchar |  | Power unit (power: kW, horsepower: Horsepower) |
| `horsepower` | double precision |  | Horsepower |
| `power` | double precision |  | Power |
| `co2_standard` | varchar |  | Emission standard |
| `category_id` | integer |  | Category |
| `electric_assistance` | boolean |  | Does it have electric assistance? |
| `vehicle_range` | integer |  | Range |
| `range_unit` | varchar |  | Unit of the range (km: Kilometers, mi: Miles) |
| `driver_employee_id` | integer |  | Employee who is the driver [`hr_fleet` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `future_driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `state_id` | [`fleet_vehicle_state`](#fleet_vehicle_state) | Equals fleet_vehicle_state.id |
| `model_id` | [`fleet_vehicle_model`](#fleet_vehicle_model) | Equals fleet_vehicle_model.id |
| `future_driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | Equals fleet_vehicle_model_brand.id |
| `category_id` | [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | Equals fleet_vehicle_model_category.id |
| `driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## fleet_vehicle_assignation_log

Driver history of vehicles

> Odoo model `fleet.vehicle.assignation.log`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `driver_id` | integer |  | Driver |
| `vehicle_id` | integer |  | Vehicle |
| `date_start` | date |  | Start date |
| `date_end` | date |  | End date |
| `driver_employee_id` | integer |  | Employee who is the driver [`hr_fleet` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | Equals fleet_vehicle.id |
| `driver_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |

## fleet_vehicle_log_contract

Vehicle contracts (lease, insurance)

> Odoo model `fleet.vehicle.log.contract`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Contract name |
| `date` | date |  | Date |
| `state` | varchar |  | Status (futur: New, open: Running, expired: Expired, done: Done, closed: Closed) |
| `user_id` | integer |  | Responsible |
| `cost_subtype_id` | integer |  | Contract type |
| `insurer_id` | integer |  | Company the contract is with |
| `ins_ref` | varchar | 64 | Contract number |
| `start_date` | date |  | Start date |
| `expiration_date` | date |  | End date |
| `amount` | numeric |  | One-time amount |
| `cost_generated` | numeric |  | Recurring amount |
| `cost_frequency` | varchar |  | Recurring frequency (no: None, daily: Daily, weekly: Weekly, monthly: Monthly, yearly: Yearly) |
| `vehicle_id` | integer |  | Vehicle |
| `notes` | text |  | Notes |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `cost_subtype_id` | [`fleet_service_type`](#fleet_service_type) | Equals fleet_service_type.id |
| `insurer_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | Equals fleet_vehicle.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## fleet_vehicle_log_services

Vehicle maintenance and service records

> Odoo model `fleet.vehicle.log.services`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `state` | varchar |  | Status (new: New, running: In progress, done: Done, cancelled: Cancelled) |
| `odometer_id` | integer |  | Odometer record |
| `purchaser_id` | integer |  | Driver |
| `inv_ref` | varchar |  | Vendor's document number |
| `service_type_id` | integer |  | Service type |
| `purchaser_employee_id` | integer |  | Employee who is the driver [`hr_fleet` module] |
| `vehicle_id` | integer |  | Vehicle |
| `model_id` | integer |  | Model record |
| `brand_id` | integer |  | Brand |
| `manager_id` | integer |  | Manager |
| `amount` | numeric |  | Amount |
| `description` | varchar |  | Description |
| `date_from` | date |  | Start date |
| `date_to` | date |  | End date |
| `vendor_id` | integer |  | Vendor |
| `notes` | text |  | Notes |
| `account_move_line_id` | integer |  | Related journal item [`account_fleet` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `odometer_id` | [`fleet_vehicle_odometer`](#fleet_vehicle_odometer) | Equals fleet_vehicle_odometer.id |
| `purchaser_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `service_type_id` | [`fleet_service_type`](#fleet_service_type) | Equals fleet_service_type.id |
| `purchaser_employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | Equals hr_employee.id |
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | Equals fleet_vehicle.id |
| `model_id` | [`fleet_vehicle_model`](#fleet_vehicle_model) | Equals fleet_vehicle_model.id |
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | Equals fleet_vehicle_model_brand.id |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `account_move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | Equals account_move_line.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## fleet_service_type

Vehicle service and contract types

> Odoo model `fleet.service.type`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `category` | varchar |  | Type (contract: Contract, service: Service) |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## fleet_vehicle_model

Vehicle models

> Odoo model `fleet.vehicle.model`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `vehicle_type` | varchar |  | Type (car: Car, bike: Bike, other: Other) |
| `default_co2` | double precision |  | CO2 emissions |
| `default_fuel_type` | varchar |  | Fuel type. Values: `diesel`, `gasoline`, `full_hybrid`, `plug_in_hybrid_diesel`, `plug_in_hybrid_gasoline`, `cng`, `lpg`, `hydrogen`, `electric` |
| `drive_type` | varchar |  | Drivetrain (fwd: Front-wheel, rwd: Rear-wheel, awd: All-wheel, 4wd: 4x4) |
| `vehicle_properties_definition` | jsonb |  | Definition of the properties on vehicles |
| `brand_id` | integer |  | Brand |
| `category_id` | integer |  | Category |
| `transmission` | varchar |  | Transmission (manual: Manual, automatic: Automatic, semi_automatic: Semi-automatic) |
| `model_year` | varchar |  | Model year |
| `seats` | integer |  | Number of seats |
| `doors` | integer |  | Number of doors |
| `co2_standard` | varchar |  | Emission standard |
| `power` | double precision |  | Power |
| `horsepower` | double precision |  | Horsepower |
| `electric_assistance` | boolean |  | Does it have electric assistance? |
| `power_unit` | varchar |  | Power unit (power: kW, horsepower: Horsepower) |
| `vehicle_range` | integer |  | Range |
| `range_unit` | varchar |  | Unit of the range (km: Kilometers, mi: Miles) |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `brand_id` | [`fleet_vehicle_model_brand`](#fleet_vehicle_model_brand) | Equals fleet_vehicle_model_brand.id |
| `category_id` | [`fleet_vehicle_model_category`](#fleet_vehicle_model_category) | Equals fleet_vehicle_model_category.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## fleet_vehicle_model_brand

Vehicle brands

> Odoo model `fleet.vehicle.model.brand`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `model_count` | integer |  | Number of models |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

## fleet_vehicle_model_category

Vehicle categories

> Odoo model `fleet.vehicle.model.category`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `weight_capacity` | double precision |  | Weight capacity [`stock_fleet` module] |
| `volume_capacity` | double precision |  | Volume capacity [`stock_fleet` module] |
| `sequence` | integer |  | Sequence |

## fleet_vehicle_odometer

Odometer records

> Odoo model `fleet.vehicle.odometer`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `date` | date |  | Date |
| `value` | double precision |  | Odometer value |
| `vehicle_id` | integer |  | Vehicle |
| `driver_id` | integer |  | Driver (contact record) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vehicle_id` | [`fleet_vehicle`](#fleet_vehicle) | Equals fleet_vehicle.id |
| `driver_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |

## fleet_vehicle_state

Vehicle statuses

> Odoo model `fleet.vehicle.state`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `fold` | boolean |  | Is it folded in the kanban view? |
| `sequence` | integer |  | Sequence |

## fleet_vehicle_tag

Vehicle tags

> Odoo model `fleet.vehicle.tag`, added by the `fleet` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `color` | integer |  | Number of the color used on screen |
