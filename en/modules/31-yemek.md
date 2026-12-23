# Lunch Orders

[← Home](../README.md) · [Türkçe](../../moduller/31-yemek.md) · 8 tables

| Table | Description |
|---|---|
| [`lunch_order`](#lunch_order) | Lunch orders |
| [`lunch_product`](#lunch_product) | Dishes |
| [`lunch_product_category`](#lunch_product_category) | Dish categories |
| [`lunch_supplier`](#lunch_supplier) | Lunch vendors |
| [`lunch_topping`](#lunch_topping) | Lunch extras |
| [`lunch_cashmove`](#lunch_cashmove) | Money deposited to lunch accounts |
| [`lunch_location`](#lunch_location) | Lunch delivery locations |
| [`lunch_alert`](#lunch_alert) | Lunch alerts |

## lunch_order

Lunch orders

> Odoo model `lunch.order`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Dish |
| `date` | date |  | Order date |
| `state` | varchar |  | Status (new: In cart, ordered: Ordered, sent: Sent to the vendor, confirmed: Received, cancelled: Cancelled) |
| `user_id` | integer |  | Ordered by |
| `category_id` | integer |  | Dish category |
| `supplier_id` | integer |  | Lunch vendor |
| `lunch_location_id` | integer |  | Delivery location |
| `quantity` | double precision |  | Quantity |
| `price` | numeric |  | Total price (including extras) |
| `notified` | boolean |  | Was the arrival notification sent? |
| `display_toppings` | text |  | Selected extras (text) |
| `note` | text |  | Note |
| `currency_id` | integer |  | Currency |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`lunch_product`](#lunch_product) | Equals lunch_product.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `category_id` | [`lunch_product_category`](#lunch_product_category) | Equals lunch_product_category.id |
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | Equals lunch_supplier.id |
| `lunch_location_id` | [`lunch_location`](#lunch_location) | Equals lunch_location.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_product

Dishes

> Odoo model `lunch.product`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Dish name [translatable] |
| `category_id` | integer |  | Category |
| `supplier_id` | integer |  | Lunch vendor |
| `price` | numeric |  | Price |
| `new_until` | date |  | Last day the new label is shown |
| `description` | jsonb |  | Description [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`lunch_product_category`](#lunch_product_category) | Equals lunch_product_category.id |
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | Equals lunch_supplier.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_product_category

Dish categories

> Odoo model `lunch.product.category`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_supplier

Lunch vendors

> Odoo model `lunch.supplier`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Vendor's contact record |
| `responsible_id` | integer |  | Responsible user |
| `send_by` | varchar |  | How the order is sent (phone: By phone, mail: By email) |
| `automatic_email_time` | double precision |  | Time the order is sent |
| `cron_id` | integer |  | Scheduled action that sends the order |
| `mon` | boolean |  | Open on Mondays? |
| `tue` | boolean |  | Open on Tuesdays? |
| `wed` | boolean |  | Open on Wednesdays? |
| `thu` | boolean |  | Open on Thursdays? |
| `fri` | boolean |  | Open on Fridays? |
| `sat` | boolean |  | Open on Saturdays? |
| `sun` | boolean |  | Open on Sundays? |
| `recurrency_end_date` | date |  | Last day of the service |
| `delivery` | varchar |  | Delivery (delivery: Delivers, no_delivery: Must be picked up) |
| `topping_label_1` | varchar |  | Name of the first group of extras |
| `topping_label_2` | varchar |  | Name of the second group of extras |
| `topping_label_3` | varchar |  | Name of the third group of extras |
| `topping_quantity_1` | varchar |  | Selection from the first group (0_more: Optional, 1_more: At least one, 1: Only one) |
| `topping_quantity_2` | varchar |  | Selection from the second group (0_more: Optional, 1_more: At least one, 1: Only one) |
| `topping_quantity_3` | varchar |  | Selection from the third group (0_more: Optional, 1_more: At least one, 1: Only one) |
| `tz` | varchar |  | Time zone |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `cron_id` | [`ir_cron`](24-sistem.md#ir_cron) | Equals ir_cron.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_topping

Lunch extras

> Odoo model `lunch.topping`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the extra |
| `supplier_id` | integer |  | Lunch vendor |
| `price` | numeric |  | Price |
| `topping_category` | integer |  | Group of the extra (1, 2 or 3) |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `supplier_id` | [`lunch_supplier`](#lunch_supplier) | Equals lunch_supplier.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_cashmove

Money deposited to lunch accounts

> Odoo model `lunch.cashmove`, added by the `lunch` module.

> Remaining balance: the amounts here minus the orders that are neither cancelled nor still in the cart.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `date` | date |  | Date |
| `user_id` | integer |  | User |
| `amount` | double precision |  | Amount; deposits are positive |
| `description` | text |  | Description |
| `currency_id` | integer |  | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |

## lunch_location

Lunch delivery locations

> Odoo model `lunch.location`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `address` | text |  | Address |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## lunch_alert

Lunch alerts

> Odoo model `lunch.alert`, added by the `lunch` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Alert name [translatable] |
| `message` | jsonb |  | Message [translatable] |
| `mode` | varchar |  | Display (alert: In the app, chat: Chat message) |
| `recipients` | varchar |  | Recipients (everyone: Everyone, last_week: Those who ordered last week, last_month: Those who ordered last month, last_year: Those who ordered last year) |
| `notification_time` | double precision |  | Notification time |
| `until` | date |  | Last day it is shown |
| `cron_id` | integer |  | Scheduled action that sends the alert |
| `mon` | boolean |  | Show on Mondays? |
| `tue` | boolean |  | Show on Tuesdays? |
| `wed` | boolean |  | Show on Wednesdays? |
| `thu` | boolean |  | Show on Thursdays? |
| `fri` | boolean |  | Show on Fridays? |
| `sat` | boolean |  | Show on Saturdays? |
| `sun` | boolean |  | Show on Sundays? |
| `tz` | varchar |  | Time zone |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cron_id` | [`ir_cron`](24-sistem.md#ir_cron) | Equals ir_cron.id |
