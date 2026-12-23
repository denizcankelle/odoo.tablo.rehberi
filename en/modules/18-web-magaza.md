# Website and eCommerce

[← Home](../README.md) · [Türkçe](../../moduller/18-web-magaza.md) · 19 tables

| Table | Description |
|---|---|
| [`website`](#website) | Websites and shop settings |
| [`website_page`](#website_page) | Website pages |
| [`website_controller_page`](#website_controller_page) | Pages that list the records of a model |
| [`website_menu`](#website_menu) | Website menus |
| [`website_rewrite`](#website_rewrite) | Address redirects |
| [`website_route`](#website_route) | All address patterns on the website |
| [`website_snippet_filter`](#website_snippet_filter) | Record filters of the dynamic blocks on the website |
| [`website_visitor`](#website_visitor) | Website visitors |
| [`website_track`](#website_track) | Visited pages |
| [`website_checkout_step`](#website_checkout_step) | Checkout page steps |
| [`website_sale_extra_field`](#website_sale_extra_field) | Extra fields shown on the product page |
| [`withdrawal_request`](#withdrawal_request) | Withdrawal requests |
| [`product_public_category`](#product_public_category) | Shop categories |
| [`product_attribute_category`](#product_attribute_category) | Attribute groups in product comparison |
| [`product_image`](#product_image) | Extra product images |
| [`product_ribbon`](#product_ribbon) | Product ribbons (such as new or on sale) |
| [`product_feed`](#product_feed) | Product feeds provided to shopping sites |
| [`product_wishlist`](#product_wishlist) | Customer wishlists |
| [`product_stock_notification_rel`](#product_stock_notification_rel) | Back-in-stock notification requests |

## website

Websites and shop settings

> Odoo model `website`, added by the `base` module.

> In 20.0 the table comes with `base`; it exists even if the website module is not installed.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Website name |
| `user_id` | integer |  | User record for visitors who are not logged in |
| `domain` | varchar |  | Name of the domain or field |
| `company_id` | integer |  | Company |
| `default_lang_id` | integer |  | Default language [`website` module] |
| `auto_redirect_lang` | boolean |  | Redirect to the visitor's language? [`website` module] |
| `cookies_bar` | boolean |  | Show the cookie banner? [`website` module] |
| `homepage_url` | varchar |  | Home page address [`website` module] |
| `google_analytics_key` | varchar |  | Google Analytics identifier [`website` module] |
| `custom_code_head` | text |  | Code added at the top of the page [`website` module] |
| `custom_code_footer` | text |  | Code added at the end of the page [`website` module] |
| `robots_txt` | text |  | Content of robots.txt [`website` module] |
| `theme_id` | integer |  | Theme module [`website` module] |
| `auth_signup_uninvited` | varchar |  | Customer account (b2b: By invitation, b2c: Free sign-up) [`website` module] |
| `specific_user_account` | boolean |  | Are accounts specific to the website? [`website` module] |
| `warehouse_id` | integer |  | Warehouse that sales are made from [`website_sale_stock` module] |
| `salesperson_id` | integer |  | Salesperson for shop orders [`website_sale` module] |
| `salesteam_id` | integer |  | Sales team for shop orders [`website_sale` module] |
| `show_line_subtotals_tax_selection` | varchar |  | Shop prices (tax_excluded: Tax excluded, tax_included: Tax included) [`website_sale` module] |
| `account_on_checkout` | varchar |  | Account at checkout (optional: Optional, disabled: Disabled, mandatory: Mandatory) [`website_sale` module] |
| `cart_abandoned_delay` | double precision |  | Time after which a cart counts as abandoned (hours) [`website_sale` module] |
| `send_abandoned_cart_followup` | boolean |  | Send abandoned cart emails? [`website_sale` module] |
| `ecommerce_access` | varchar |  | Access to the shop (everyone: Everyone, logged_in: Logged-in users) [`website_sale` module] |
| `prevent_sale` | boolean |  | Hide the add to cart button? [`website_sale` module] |
| `shop_ppg` | integer |  | Number of products on the shop page [`website_sale` module] |
| `shop_ppr` | integer |  | Number of columns in the shop [`website_sale` module] |
| `shop_default_sort` | varchar |  | Default sort order in the shop. Values: `website_sequence asc`, `publish_date desc`, `name asc`, `list_price asc`, `list_price desc` [`website_sale` module] |
| `confirmation_email_template_id` | integer |  | Order confirmation email template [`website_sale` module] |
| `newsletter_id` | integer |  | Newsletter list [`website_sale_mass_mailing` module] |
| `crm_default_team_id` | integer |  | Sales team for the contact form [`website_crm` module] |
| `crm_default_user_id` | integer |  | Salesperson for the contact form [`website_crm` module] |
| `domain_punycode` | varchar |  | Technical equivalent (Punycode) of a domain name with special characters |
| `cookie_policy_id` | integer |  | Cookie policy page [`website` module] |
| `configurator_done` | boolean |  | Is the setup wizard finished? [`website` module] |
| `block_third_party_domains` | boolean |  | Block code from third-party sites until consent is given? [`website` module] |
| `custom_blocked_third_party_domains` | text |  | List of blocked third-party domains [`website` module] |
| `has_social_default_image` | boolean |  | Is there a default sharing image? [`website` module] |
| `google_search_console` | varchar |  | Google Search Console verification code [`website` module] |
| `google_maps_api_key` | varchar |  | Google Maps key [`website` module] |
| `google_places_api_key` | varchar |  | Address autocomplete key [`website_address_autocomplete` module] |
| `plausible_shared_key` | varchar |  | Plausible shared key [`website` module] |
| `plausible_site` | varchar |  | Site name in Plausible [`website` module] |
| `cdn_activated` | boolean |  | Use a content delivery network (CDN)? [`website` module] |
| `cdn_url` | varchar |  | CDN address [`website` module] |
| `cdn_filters` | text |  | Address patterns to send to the CDN [`website` module] |
| `llms_txt` | text |  | Content of llms.txt for AI crawlers [`website` module] |
| `header_search_type` | varchar |  | Scope of the header search [`website` module] |
| `header_search_order_by` | varchar |  | Sort order of the header search [`website` module] |
| `header_search_limit` | integer |  | Number of suggestions shown in the header search [`website` module] |
| `karma_profile_min` | integer |  | Points needed to view another user's profile [`website_profile` module] |
| `events_app_name` | varchar |  | Name of the event app [`website_event_track` module] |
| `forum_count` | integer |  | Number of forums [`website_forum` module] |
| `website_slide_google_app_key` | varchar |  | Google document key in eLearning [`website_slides` module] |
| `cart_recovery_mail_template_id` | integer |  | Abandoned cart email template [`website_sale` module] |
| `contact_us_link_url` | jsonb |  | Contact address for products not for sale [translatable, `website_sale` module] |
| `send_abandoned_cart_email_activation_time` | timestamp |  | Time the abandoned cart email was turned on [`website_sale` module] |
| `send_order_rating_emails` | boolean |  | Ask for a rating after the order? [`website_sale` module] |
| `rating_email_delay` | integer |  | Number of days after which the rating email is sent [`website_sale` module] |
| `rating_email_template_id` | integer |  | Rating request email template [`website_sale` module] |
| `shop_page_container` | varchar |  | Shop page width (regular: Regular, fluid: Full width) [`website_sale` module] |
| `shop_gap` | varchar |  | Gap between products in the shop [`website_sale` module] |
| `product_page_container` | varchar |  | Product page width (unset: Not set, regular: Regular, fluid: Full width) [`website_sale` module] |
| `product_page_cols_order` | varchar |  | Column order on the product page (regular: Regular, inverse: Reversed) [`website_sale` module] |
| `product_page_image_layout` | varchar |  | Product images (carousel: Carousel, grid: Grid) [`website_sale` module] |
| `product_page_image_width` | varchar |  | Product image width (none: Hidden, 33_pc: 33 percent, 50_pc: 50 percent, 66_pc: 66 percent, 100_pc: 100 percent) [`website_sale` module] |
| `product_page_grid_columns` | integer |  | Number of image columns on the product page [`website_sale` module] |
| `prevent_sale_for` | varchar |  | Products that cannot be added to the cart (zero_price: Those priced at zero, specific_categories: Selected categories) [`website_sale` module] |
| `show_product_reference_price` | boolean |  | Show the unit price? [`website_sale` module] |
| `show_category_title` | boolean |  | Show the category name? [`website_sale` module] |
| `show_category_description` | boolean |  | Show the category description? [`website_sale` module] |
| `channel_id` | integer |  | Messaging channel [`website_livechat` module] |
| `journal_id` | integer |  | Journal [`website_sale` module] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `default_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `theme_id` | [`ir_module_module`](24-sistem.md#ir_module_module) | Equals ir_module_module.id |
| `warehouse_id` | [`stock_warehouse`](09-stok.md#stock_warehouse) | Equals stock_warehouse.id |
| `salesperson_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `salesteam_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `confirmation_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `newsletter_id` | [`mailing_list`](23-anket-bulten.md#mailing_list) | Equals mailing_list.id |
| `crm_default_team_id` | [`crm_team`](05-satis.md#crm_team) | Equals crm_team.id |
| `crm_default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `cookie_policy_id` | [`website_page`](#website_page) | Equals website_page.id |
| `cart_recovery_mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `rating_email_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | Equals im_livechat_channel.id |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | Equals account_journal.id |

## website_page

Website pages

> Odoo model `website.page`, added by the `website` module.

> Odoo also shows `ir.ui.view` fields on this model, but they are stored in `ir_ui_view`, linked through `view_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `url` | jsonb |  | Page address [translatable] |
| `view_id` | integer |  | View of the page (its content is in `ir_ui_view`) |
| `website_indexed` | boolean |  | Open to search engines? |
| `header_overlay` | boolean |  | Overlay the header on the content? |
| `header_color` | varchar |  | Background color of the header |
| `header_text_color` | varchar |  | Text color of the header |
| `breadcrumb_overlay` | boolean |  | Overlay the breadcrumb on the content? |
| `breadcrumb_color` | varchar |  | Background color of the breadcrumb |
| `breadcrumb_text_color` | varchar |  | Text color of the breadcrumb |
| `is_new_page_template` | boolean |  | Offer it as a template when creating a new page? |
| `theme_template_id` | integer |  | Its source in the theme |
| `header_visible` | boolean |  | Show the page header? |
| `footer_visible` | boolean |  | Show the page footer? |
| `breadcrumb_visible` | boolean |  | Show the breadcrumb? |
| `parent_id` | integer |  | Parent record |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `parent_id` | [`website_page`](#website_page) | Equals website_page.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_controller_page

Pages that list the records of a model

> Odoo model `website.controller.page`, added by the `website` module.

> Odoo also shows `ir.ui.view` fields on this model, but they are stored in `ir_ui_view`, linked through `view_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `name_slugified` | varchar |  | Page address |
| `record_domain` | varchar |  | Filter of the records to show |
| `default_layout` | varchar |  | Layout (grid: Grid, list: List) |
| `record_view_id` | integer |  | View of the record page |
| `view_id` | integer |  | Screen view |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `record_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | Equals ir_ui_view.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_menu

Website menus

> Odoo model `website.menu`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `manual_url` | varchar |  | Address entered manually |
| `new_window` | boolean |  | Open in a new window? |
| `mega_menu_content` | jsonb |  | Content of the mega menu [translatable] |
| `page_id` | integer |  | Website page |
| `controller_page_id` | integer |  | Linked model page |
| `mega_menu_classes` | varchar |  | CSS classes of the mega menu |
| `theme_template_id` | integer |  | Its source in the theme |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `sequence` | integer |  | Sequence |
| `website_id` | integer |  | Website where it applies; empty means all |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `page_id` | [`website_page`](#website_page) | Equals website_page.id |
| `controller_page_id` | [`website_controller_page`](#website_controller_page) | Equals website_controller_page.id |
| `parent_id` | [`website_menu`](#website_menu) | Equals website_menu.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_rewrite

Address redirects

> Odoo model `website.rewrite`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `url_from` | varchar |  | Old address |
| `url_to` | varchar |  | New address |
| `redirect_type` | varchar |  | Action (301: Permanent redirect, 302: Temporary redirect, 308: Rewrite, 404: Not found) |
| `route_id` | integer |  | Stock route |
| `website_id` | integer |  | Website where it applies; empty means all |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `route_id` | [`website_route`](#website_route) | Equals website_route.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_route

All address patterns on the website

> Odoo model `website.route`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `path` | varchar |  | Address |

## website_snippet_filter

Record filters of the dynamic blocks on the website

> Odoo model `website.snippet.filter`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `action_server_id` | integer |  | Server action that fetches the records |
| `field_names` | varchar |  | Fields shown |
| `filter_id` | integer |  | Saved filter |
| `product_cross_selling` | boolean |  | Is it for cross-selling? [`website_sale` module] |
| `limit` | integer |  | Maximum number of records |
| `help` | jsonb |  | Help text [translatable] |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `action_server_id` | [`ir_act_server`](24-sistem.md#ir_act_server) | Equals ir_act_server.id |
| `filter_id` | [`ir_filters`](24-sistem.md#ir_filters) | Equals ir_filters.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_visitor

Website visitors

> Odoo model `website.visitor`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Contact |
| `access_token` | varchar |  | Key that identifies the visitor; the contact number for logged-in users |
| `visit_count` | integer |  | Number of visits |
| `last_connection_datetime` | timestamp |  | Time of the last connection |
| `country_id` | integer |  | Country |
| `lang_id` | integer |  | Language |
| `timezone` | varchar |  | Time zone |
| `website_id` | integer |  | Website where it applies; empty means all |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | Equals res_country.id |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `website_id` | [`website`](#website) | Equals website.id |

## website_track

Visited pages

> Odoo model `website.track`, added by the `website` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product viewed [`website_sale` module] |
| `visit_datetime` | timestamp |  | Visit time |
| `url` | text |  | Address |
| `page_id` | integer |  | Website page |
| `blog_post_id` | integer |  | Blog post read [`website_blog` module] |
| `slide_channel_id` | integer |  | Course viewed [`website_slides` module] |
| `visitor_id` | integer |  | Website visitor |
| `event_id` | integer |  | Event [`website_event` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `page_id` | [`website_page`](#website_page) | Equals website_page.id |
| `blog_post_id` | [`blog_post`](27-blog-forum.md#blog_post) | Equals blog_post.id |
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `visitor_id` | [`website_visitor`](#website_visitor) | Equals website_visitor.id |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | Equals event_event.id |

## website_checkout_step

Checkout page steps

> Odoo model `website.checkout.step`, added by the `website_sale` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `step_href` | varchar |  | Address of the step |
| `main_button_label` | jsonb |  | Text of the next button [translatable] |
| `back_button_label` | jsonb |  | Text of the back button [translatable] |
| `show_in_breadcrumb` | boolean |  | Show in the step bar? |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](#website) | Equals website.id |

## website_sale_extra_field

Extra fields shown on the product page

> Odoo model `website.sale.extra.field`, added by the `website_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `field_id` | integer |  | Field definition |
| `website_id` | integer |  | Website where it applies; empty means all |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | Equals ir_model_fields.id |
| `website_id` | [`website`](#website) | Equals website.id |

## withdrawal_request

Withdrawal requests

> Odoo model `withdrawal.request`, added by the `website_sale` module.

> New in 20.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `order_id` | integer |  | Sales order |
| `order_reference` | varchar |  | Order number (typed by the customer) |
| `recipient_emails` | varchar |  | Addresses the request was sent to |
| `log_message` | text |  | Log message |
| `email` | varchar |  | Email address |
| `project_id` | integer |  | Project [`website_sale_project` module] |
| `task_id` | integer |  | Task [`website_sale_project` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | Equals sale_order.id |
| `project_id` | [`project_project`](13-proje.md#project_project) | Equals project_project.id |
| `task_id` | [`project_task`](13-proje.md#project_task) | Equals project_task.id |

## product_public_category

Shop categories

> Odoo model `product.public.category`, added by the `website_sale` module.

> Separate from the product's accounting category (`product_category`); a product can be in several shop categories (`product_public_category_product_template_rel`).

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `not_in_shop` | boolean |  | Is it hidden in the shop? |
| `website_footer` | jsonb |  | Footer text of the category page [translatable] |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `website_id` | integer |  | Website where it applies; empty means all |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `sequence` | integer |  | Sequence |
| `website_description` | jsonb |  | Description shown on the website [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`product_public_category`](#product_public_category) | Equals product_public_category.id |
| `website_id` | [`website`](#website) | Equals website.id |

## product_attribute_category

Attribute groups in product comparison

> Odoo model `product.attribute.category`, added by the `website_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## product_image

Extra product images

> Odoo model `product.image`, added by the `website_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `product_tmpl_id` | integer |  | Product template |
| `type` | varchar |  | Type (primary: Primary, secondary: Secondary) |
| `video_url` | varchar |  | Video address |
| `has_attribute_value` | boolean |  | Does it belong to specific variants? |
| `can_image_1024_be_zoomed` | boolean |  | Can the image be zoomed? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_tmpl_id` | [`product_template`](08-urun.md#product_template) | Equals product_template.id |

## product_ribbon

Product ribbons (such as new or on sale)

> Odoo model `product.ribbon`, added by the `website_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb | 20 | Ribbon text [translatable] |
| `bg_color` | varchar |  | Background color |
| `text_color` | varchar |  | Text color |
| `style` | varchar |  | Style (ribbon: Ribbon, tag: Badge) |
| `assign` | varchar |  | Assignment (manual: Manual, sale: If on sale, new: If new, out_of_stock: If out of stock) |
| `new_period` | integer |  | Number of days a product counts as new |
| `position` | varchar |  | Position (left: Left, right: Right) |
| `sequence` | integer |  | Sequence |

## product_feed

Product feeds provided to shopping sites

> Odoo model `product.feed`, added by the `website_sale` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `target` | varchar |  | Target (gmc: Google Merchant Center) |
| `cache_expiry` | timestamp |  | Time the feed will be refreshed |
| `pricelist_id` | integer |  | Pricelist |
| `lang_id` | integer |  | Language |
| `last_notification_date` | date |  | Time of the last notification |
| `website_id` | integer |  | Website where it applies; empty means all |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | Equals res_lang.id |
| `website_id` | [`website`](#website) | Equals website.id |

## product_wishlist

Customer wishlists

> Odoo model `product.wishlist`, added by the `website_sale` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Contact or company |
| `price` | numeric |  | Price at the time it was added |
| `pricelist_id` | integer |  | Pricelist |
| `website_id` | integer |  | Website where it applies; empty means all |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `pricelist_id` | [`product_pricelist`](08-urun.md#product_pricelist) | Equals product_pricelist.id |
| `website_id` | [`website`](#website) | Equals website.id |

## product_stock_notification_rel

Back-in-stock notification requests

> Odoo model `product.stock.notification`, added by the `website_sale` module. The table name differs from the model name.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `product_id` | integer |  | Product variant |
| `partner_id` | integer |  | Contact or company |
| `website_id` | integer |  | Website where it applies; empty means all |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `website_id` | [`website`](#website) | Equals website.id |
