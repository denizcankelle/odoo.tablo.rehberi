# Coupons and Loyalty

[← Home](../README.md) · [Türkçe](../../moduller/19-sadakat.md) · 6 tables

| Table | Description |
|---|---|
| [`loyalty_program`](#loyalty_program) | Coupon, promotion, gift card and loyalty programs |
| [`loyalty_card`](#loyalty_card) | Customers' cards and coupons |
| [`loyalty_history`](#loyalty_history) | Card point movements |
| [`loyalty_reward`](#loyalty_reward) | Program rewards |
| [`loyalty_rule`](#loyalty_rule) | Rules for earning points |
| [`loyalty_mail`](#loyalty_mail) | Sending times of program emails |

## loyalty_program

Coupon, promotion, gift card and loyalty programs

> Odoo model `loyalty.program`, added by the `loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `program_type` | varchar |  | Type (coupons: Coupons, gift_card: Gift card, loyalty: Loyalty card, promotion: Promotion, ewallet: eWallet, promo_code: Discount code, buy_x_get_y: Buy X get Y, next_order_coupons: Next order coupons) |
| `trigger` | varchar |  | How it is applied (auto: Automatically, with_code: With a code) |
| `applies_on` | varchar |  | Order it applies to (current: This order, future: Next orders, both: Both) |
| `limit_usage` | boolean |  | Is the number of uses limited? |
| `max_usage` | integer |  | Maximum number of uses |
| `once_per_user` | boolean |  | Once per customer? |
| `expire_after` | integer |  | Validity period |
| `portal_visible` | boolean |  | Show on the portal? |
| `portal_point_name` | jsonb |  | Name of the points shown on the portal [translatable] |
| `pos_ok` | boolean |  | Valid at the point of sale? [`pos_loyalty` module] |
| `ecommerce_ok` | boolean |  | Valid on the website? [`website_sale_loyalty` module] |
| `sale_ok` | boolean |  | Valid on sales orders? [`sale_loyalty` module] |
| `currency_id` | integer |  | Currency |
| `date_from` | date |  | Start date |
| `date_to` | date |  | End date |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale_loyalty` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | Equals res_currency.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## loyalty_card

Customers' cards and coupons

> Odoo model `loyalty.card`, added by the `loyalty` module.

> In 20.0 the points balance is not a column; get it from `loyalty_history` with `SUM(issued - used)`. In 19.0 and earlier there was a `points` column.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar |  | Card or coupon code |
| `order_id` | integer |  | Order that generated the coupon [`sale_loyalty` module] |
| `partner_id` | integer |  | Customer; empty on general coupons |
| `source_pos_order_id` | integer |  | POS order that generated the coupon [`pos_loyalty` module] |
| `program_id` | integer |  | Loyalty program |
| `expiration_date` | date |  | Expiration or end-of-validity date |
| `company_id` | integer |  | Company |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `source_pos_order_id` | [`pos_order`](17-satis-noktasi.md#pos_order) | Equals pos_order.id |
| `program_id` | [`loyalty_program`](#loyalty_program) | Equals loyalty_program.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## loyalty_history

Card point movements

> Odoo model `loyalty.history`, added by the `loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_id` | integer |  | Number of the document that made the transaction |
| `issued` | double precision |  | Points earned |
| `used` | double precision |  | Points spent |
| `points_changed_date` | timestamp |  | Transaction time |
| `order_model` | varchar |  | Model of the document that made the transaction |
| `linked_loyalty_history_id` | integer |  | Linked point movement |
| `card_id` | integer |  | Loyalty card or coupon |
| `description` | text |  | Description |
| `expiration_date` | date |  | Expiration or end-of-validity date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `linked_loyalty_history_id` | [`loyalty_history`](#loyalty_history) | Equals loyalty_history.id |
| `card_id` | [`loyalty_card`](#loyalty_card) | Equals loyalty_card.id |

## loyalty_reward

Program rewards

> Odoo model `loyalty.reward`, added by the `loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `reward_type` | varchar |  | Reward type (product: Free product, discount: Discount, shipping: Free shipping) |
| `discount` | double precision |  | Discount value |
| `discount_mode` | varchar |  | Unit of the discount |
| `discount_applicability` | varchar |  | What the discount applies to (order: Order, cheapest: Cheapest product, specific: Specific products) |
| `discount_product_domain` | varchar |  | Filter that selects the discounted products |
| `discount_product_category_id` | integer |  | Discounted product category |
| `discount_product_tag_id` | integer |  | Discounted product tag |
| `discount_max_amount` | numeric |  | Maximum discount amount |
| `discount_line_product_id` | integer |  | Discount product added to the order |
| `reward_product_id` | integer |  | Product given |
| `reward_product_tag_id` | integer |  | Tag of the products given |
| `reward_product_qty` | integer |  | Quantity given |
| `required_points` | double precision |  | Points required |
| `clear_wallet` | boolean |  | Clear all points? |
| `program_id` | integer |  | Loyalty program |
| `description` | jsonb |  | Description [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `discount_product_category_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `discount_product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |
| `discount_line_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `reward_product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `reward_product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |
| `program_id` | [`loyalty_program`](#loyalty_program) | Equals loyalty_program.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## loyalty_rule

Rules for earning points

> Odoo model `loyalty.rule`, added by the `loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | varchar |  | Discount code |
| `product_domain` | varchar |  | Filter that selects the eligible products |
| `product_category_id` | integer |  | Eligible product category |
| `product_tag_id` | integer |  | Eligible product tag |
| `reward_point_amount` | double precision |  | Points granted |
| `reward_point_split` | boolean |  | Separate coupon per unit? |
| `reward_point_mode` | varchar |  | Unit the points are computed on |
| `minimum_qty` | integer |  | Minimum quantity |
| `minimum_amount` | numeric |  | Minimum amount |
| `minimum_amount_tax_mode` | varchar |  | Tax on the minimum amount (incl: Included, excl: Excluded) |
| `mode` | varchar |  | How it is applied (auto: Automatically, with_code: With a code) |
| `promo_barcode` | varchar |  | Barcode of the discount code [`pos_loyalty` module] |
| `program_id` | integer |  | Loyalty program |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |
| `website_id` | integer |  | Website where it applies; empty means all [`website_sale_loyalty` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_category_id` | [`product_category`](08-urun.md#product_category) | Equals product_category.id |
| `product_tag_id` | [`product_tag`](08-urun.md#product_tag) | Equals product_tag.id |
| `program_id` | [`loyalty_program`](#loyalty_program) | Equals loyalty_program.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## loyalty_mail

Sending times of program emails

> Odoo model `loyalty.mail`, added by the `loyalty` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `trigger` | varchar |  | Sending time (create: On creation, points_reach: On reaching the points) |
| `points` | double precision |  | Points to reach |
| `pos_report_print_id` | integer |  | Report to print at the POS [`pos_loyalty` module] |
| `program_id` | integer |  | Loyalty program |
| `mail_template_id` | integer |  | Email template |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pos_report_print_id` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | Equals ir_act_report_xml.id |
| `program_id` | [`loyalty_program`](#loyalty_program) | Equals loyalty_program.id |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
