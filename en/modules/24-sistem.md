# System and Access Rights

[← Home](../README.md) · [Türkçe](../../moduller/24-sistem.md) · 69 tables

| Table | Description |
|---|---|
| [`ir_model`](#ir_model) | Models: Odoo's own data dictionary |
| [`ir_model_fields`](#ir_model_fields) | Model fields |
| [`ir_model_fields_selection`](#ir_model_fields_selection) | Values of selection fields |
| [`ir_model_inherit`](#ir_model_inherit) | Inheritance between models |
| [`ir_model_constraint`](#ir_model_constraint) | Database constraints |
| [`ir_model_relation`](#ir_model_relation) | List of many2many relation tables |
| [`ir_model_data`](#ir_model_data) | External identifiers of records (XML ID) |
| [`ir_access`](#ir_access) | Access rights |
| [`ir_module_module`](#ir_module_module) | Modules |
| [`ir_module_module_dependency`](#ir_module_module_dependency) | Module dependencies |
| [`ir_module_module_exclusion`](#ir_module_module_exclusion) | Modules that conflict with each other |
| [`ir_module_category`](#ir_module_category) | Module categories |
| [`ir_sequence`](#ir_sequence) | Document number sequences |
| [`ir_sequence_date_range`](#ir_sequence_date_range) | Date ranges of number sequences |
| [`ir_attachment`](#ir_attachment) | File attachments, images and documents |
| [`ir_config_parameter`](#ir_config_parameter) | System parameters |
| [`ir_cron`](#ir_cron) | Scheduled actions |
| [`ir_cron_trigger`](#ir_cron_trigger) | Additional run times of scheduled actions |
| [`ir_cron_progress`](#ir_cron_progress) | Progress records of scheduled actions |
| [`ir_default`](#ir_default) | Default values |
| [`ir_filters`](#ir_filters) | Saved searches |
| [`ir_logging`](#ir_logging) | Server log written to the database |
| [`ir_mail_server`](#ir_mail_server) | Outgoing mail servers |
| [`ir_ui_menu`](#ir_ui_menu) | Menus |
| [`ir_ui_view`](#ir_ui_view) | Screen views |
| [`ir_ui_view_custom`](#ir_ui_view_custom) | Dashboard views customized by the user |
| [`ir_asset`](#ir_asset) | List of front-end files (JavaScript, CSS) |
| [`ir_actions`](#ir_actions) | Parent table of actions |
| [`ir_act_window`](#ir_act_window) | Actions that open a screen |
| [`ir_act_window_view`](#ir_act_window_view) | Views used by the action |
| [`ir_act_url`](#ir_act_url) | Actions that open a web address |
| [`ir_act_client`](#ir_act_client) | Actions that run in the browser |
| [`ir_act_server`](#ir_act_server) | Server actions (automated steps) |
| [`ir_act_report_xml`](#ir_act_report_xml) | Printed reports |
| [`report_paperformat`](#report_paperformat) | Paper formats |
| [`ir_exports`](#ir_exports) | Saved export lists |
| [`ir_exports_line`](#ir_exports_line) | Fields of the export list |
| [`base_automation`](#base_automation) | Automation rules |
| [`auth_oauth_provider`](#auth_oauth_provider) | External identity providers (OAuth) |
| [`certificate_certificate`](#certificate_certificate) | Digital certificates |
| [`certificate_key`](#certificate_key) | Encryption keys |
| [`printer_printer`](#printer_printer) | Network printers |
| [`ir_actions_server_history`](#ir_actions_server_history) | Previous versions of the code in server actions |
| [`ir_actions_todo`](#ir_actions_todo) | Steps run once during setup |
| [`ir_embedded_actions`](#ir_embedded_actions) | Embedded actions added at the top of screens |
| [`properties_base_definition`](#properties_base_definition) | Properties defined per model |
| [`report_layout`](#report_layout) | Document layout options |
| [`ir_profile`](#ir_profile) | Performance profiling records |
| [`ir_profile_query`](#ir_profile_query) | Unique SQL queries found in the profile |
| [`res_users_settings_embedded_action`](#res_users_settings_embedded_action) | User preferences for embedded actions |
| [`res_company_ldap`](#res_company_ldap) | LDAP login settings |
| [`auth_passkey_key`](#auth_passkey_key) | Passkeys (login without a password) |
| [`base_geo_provider`](#base_geo_provider) | Services that find locations from addresses |
| [`base_import_mapping`](#base_import_mapping) | Column mappings remembered in file imports |
| [`onboarding_onboarding`](#onboarding_onboarding) | Onboarding panels |
| [`onboarding_onboarding_step`](#onboarding_onboarding_step) | Steps of the onboarding panel |
| [`onboarding_progress`](#onboarding_progress) | Progress of onboarding panels |
| [`onboarding_progress_step`](#onboarding_progress_step) | Progress of onboarding steps |
| [`web_tour_tour`](#web_tour_tour) | Guided tours |
| [`web_tour_tour_step`](#web_tour_tour_step) | Steps of the guided tour |
| [`portal_entry`](#portal_entry) | Cards on the customer portal |
| [`data_recycle_model`](#data_recycle_model) | Rules for cleaning up old records |
| [`data_recycle_record`](#data_recycle_record) | Records waiting to be cleaned up |
| [`privacy_log`](#privacy_log) | Personal data search and deletion records |
| [`iap_account`](#iap_account) | Accounts for Odoo's paid services |
| [`iap_service`](#iap_service) | Odoo's paid services |
| [`iap_service_pack`](#iap_service_pack) | Credit packs of paid services |
| [`res_users_apikeys`](#res_users_apikeys) | API keys |
| [`auth_totp_device`](#auth_totp_device) | Trusted devices in two-factor authentication |

## ir_model

Models: Odoo's own data dictionary

> Odoo model `ir.model`, added by the `base` module.

> The table name is not written here; dots in the model name become underscores. A few models have a different name: the table of the `ir.actions.act_window` model is `ir_act_window`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Readable name of the model [translatable] |
| `state` | varchar |  | Source (base: Odoo or a module, manual: User-defined) |
| `model` | varchar |  | Technical name of the model (e.g. sale.order) |
| `order` | varchar |  | Default sort order |
| `info` | text |  | Technical description |
| `abstract` | boolean |  | Is it abstract? An abstract model has no table |
| `transient` | boolean |  | Is it transient? Its records are deleted shortly |
| `is_mail_thread` | boolean |  | Does it use messaging? [`mail` module] |
| `is_mail_activity` | boolean |  | Does it use activities? [`mail` module] |
| `website_form_access` | boolean |  | Can it be used in web forms? [`website` module] |
| `fold_name` | varchar |  | Field that determines whether the kanban column is folded |
| `is_mail_blacklist` | boolean |  | Is the email blacklist checked? [`mail` module] |
| `website_form_default_field_id` | integer |  | Field where unknown web form data is written [`website` module] |
| `website_form_label` | jsonb |  | Name of the action in the web form [translatable, `website` module] |
| `website_form_key` | varchar |  | Short name that identifies the model in the web form [`website` module] |
| `explanation` | text |  | Text explaining what the record is for |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_form_default_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |

## ir_model_fields

Model fields

> Odoo model `ir.model.fields`, added by the `base` module.

> `store` tells whether a field is really a column; One2many and Many2many fields have no column in the table even if `store` is set.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Technical name of the field |
| `state` | varchar |  | Source (base: Odoo or a module, manual: User-defined) |
| `model` | varchar |  | Technical name of the model |
| `relation` | varchar |  | Model it is linked to |
| `relation_field` | varchar |  | Name of the field on the other model |
| `relation_table` | varchar |  | Many2many relation table |
| `column1` | varchar |  | Column of this model in the relation table |
| `column2` | varchar |  | Column of the other model in the relation table |
| `field_description` | jsonb |  | Name of the field on screen [translatable] |
| `ttype` | varchar |  | Field type (such as char, many2one, monetary) |
| `related` | varchar |  | Path the value is taken from |
| `required` | boolean |  | Is it required? |
| `readonly` | boolean |  | Is it read-only? |
| `translate` | varchar |  | Is it translatable? (standard: As a whole, html_translate: HTML texts, xml_translate: XML texts) |
| `company_dependent` | boolean |  | Does it vary by company? |
| `size` | integer |  | Maximum number of characters |
| `on_delete` | varchar |  | When the linked record is deleted (cascade: This one is deleted too, set null: It is emptied, restrict: Deletion is blocked) |
| `store` | boolean |  | Is it stored in the database? |
| `copied` | boolean |  | Is it copied on duplication? |
| `compute` | text |  | Computation code (for user-defined fields) |
| `depends` | varchar |  | Fields the computation depends on |
| `currency_field` | varchar |  | Currency field |
| `tracking` | integer |  | Track its changes? [`mail` module] |
| `relation_field_id` | integer |  | Record of the field on the other model |
| `related_field_id` | integer |  | Record of the field the value is taken from |
| `relation_model_field` | varchar |  | Field that holds the model name in links to multiple models |
| `group_expand` | boolean |  | Show empty groups in kanban grouping too? |
| `sanitize` | boolean |  | Sanitize the HTML content of harmful code? |
| `sanitize_overridable` | boolean |  | Can authorized users bypass the sanitizing? |
| `sanitize_tags` | boolean |  | Sanitize HTML tags? |
| `sanitize_attributes` | boolean |  | Sanitize HTML attributes? |
| `sanitize_style` | boolean |  | Sanitize style code? |
| `sanitize_form` | boolean |  | Sanitize form tags? |
| `strip_style` | boolean |  | Remove style code entirely? |
| `strip_classes` | boolean |  | Remove CSS classes entirely? |
| `serialization_field_id` | integer |  | Shared field the value is stored in (for sparse fields) [`base_sparse_field` module] |
| `website_form_blacklisted` | boolean |  | Is its use in web forms prohibited? [`website` module] |
| `model_id` | integer |  | Model record |
| `help` | jsonb |  | Help text [translatable] |
| `index` | varchar |  | Index or position. Values: `btree`, `btree_not_null`, `trigram` |
| `domain` | varchar |  | Record filter (Odoo domain expression) |
| `selectable` | boolean |  | Can it be selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `relation_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `related_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `serialization_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |

## ir_model_fields_selection

Values of selection fields

> Odoo model `ir.model.fields.selection`, added by the `base` module.

> Look here for the meaning of the codes in a field.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name shown on screen [translatable] |
| `value` | varchar |  | Code stored in the table |
| `field_id` | integer |  | Field definition |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |

## ir_model_inherit

Inheritance between models

> Odoo model `ir.model.inherit`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `model_id` | integer |  | Model |
| `parent_id` | integer |  | Inherited model |
| `parent_field_id` | integer |  | Link field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `parent_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `parent_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |

## ir_model_constraint

Database constraints

> Odoo model `ir.model.constraint`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Constraint name |
| `type` | varchar | 1 | Type (f: Foreign key, u: Other constraint, i: Index) |
| `definition` | varchar |  | Constraint definition |
| `module` | integer |  | Module |
| `model` | integer |  | Model |
| `message` | jsonb |  | Message [translatable] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module` | [`ir_module_module`](#ir_module_module) | Equals ir_module_module.id |
| `model` | [`ir_model`](#ir_model) | Equals ir_model.id |

## ir_model_relation

List of many2many relation tables

> Odoo model `ir.model.relation`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the relation table |
| `model` | integer |  | Technical name of the model (e.g. sale.order) |
| `module` | integer |  | Module |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `module` | [`ir_module_module`](#ir_module_module) | Equals ir_module_module.id |

## ir_model_data

External identifiers of records (XML ID)

> Odoo model `ir.model.data`, added by the `base` module.

> The full external identifier is the `module` and `name` values joined by a dot, e.g. `base.main_company`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the external identifier |
| `module` | varchar |  | Module name |
| `model` | varchar |  | Model of the record |
| `res_id` | integer |  | Number of the record |
| `noupdate` | boolean |  | Is it kept when the module is updated? |

## ir_access

Access rights

> Odoo model `ir.access`, added by the `base` module.

> New in 20.0; it replaced the `ir_model_access` and `ir_rule` tables of 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `model_id` | integer |  | Model |
| `group_id` | integer |  | Access group; if empty, the restriction applies to everyone |
| `operation` | varchar |  | Allowed operations: made up of the letters c create, r read, u update, d delete |
| `domain` | varchar |  | Filter of the records the right applies to |
| `note` | text |  | Note |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |

## ir_module_module

Modules

> Odoo model `ir.module.module`, added by the `base` module.

> The installed modules determine which tables exist: `state = 'installed'`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Technical name of the module |
| `state` | varchar |  | Status (installed: Installed, uninstalled: Not installed, uninstallable: Cannot be installed, to upgrade: To be upgraded, to remove: To be removed, to install: To be installed) |
| `shortdesc` | jsonb |  | Readable name of the module [translatable] |
| `latest_version` | varchar |  | Installed version |
| `author` | varchar |  | Author |
| `auto_install` | boolean |  | Is it installed automatically? |
| `application` | boolean |  | Is it an application? |
| `license` | varchar |  | License. Values: `GPL-2`, `GPL-2 or any later version`, `GPL-3`, `GPL-3 or any later version`, `AGPL-3`, `LGPL-3`, `Other OSI approved licence`, `OEEL-1`, `OPL-1`, `Other proprietary` |
| `to_buy` | boolean |  | Is it an Enterprise module? |
| `website` | varchar |  | Website |
| `demo` | boolean |  | Is demo data installed? |
| `maintainer` | varchar |  | Maintainer |
| `contributors` | text |  | Contributors |
| `published_version` | varchar |  | Version published in the repository |
| `test_data` | boolean |  | Is test data installed? |
| `menus_by_module` | text |  | Menus of the module |
| `reports_by_module` | text |  | Reports of the module |
| `views_by_module` | text |  | Views of the module |
| `iap_paid_service` | boolean |  | Does it use a paid online service? |
| `category_id` | integer |  | Category |
| `summary` | jsonb |  | Summary [translatable] |
| `description` | jsonb |  | Description [translatable] |
| `url` | varchar |  | Web address |
| `icon` | varchar |  | Symbol |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`ir_module_category`](#ir_module_category) | Equals ir_module_category.id |

## ir_module_module_dependency

Module dependencies

> Odoo model `ir.module.module.dependency`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the required module |
| `module_id` | integer |  | Module |
| `auto_install_required` | boolean |  | Is it needed for automatic installation? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module_id` | [`ir_module_module`](#ir_module_module) | Equals ir_module_module.id |

## ir_module_module_exclusion

Modules that conflict with each other

> Odoo model `ir.module.module.exclusion`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `module_id` | integer |  | Module |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `module_id` | [`ir_module_module`](#ir_module_module) | Equals ir_module_module.id |

## ir_module_category

Module categories

> Odoo model `ir.module.category`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `visible` | boolean |  | Is it visible? |
| `exclusive` | boolean |  | Can only one be installed? |
| `parent_id` | integer |  | Parent record |
| `description` | jsonb |  | Description [translatable] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`ir_module_category`](#ir_module_category) | Equals ir_module_category.id |

## ir_sequence

Document number sequences

> Odoo model `ir.sequence`, added by the `base` module.

> Invoice numbers do not come from here; they are derived from the number of the last document.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `code` | varchar |  | Code of the sequence (e.g. sale.order) |
| `implementation` | varchar |  | Method (standard: Fast, gaps possible, no_gap: No gaps) |
| `prefix` | varchar |  | Prefix |
| `suffix` | varchar |  | Suffix |
| `number_next` | integer |  | Next number; with the standard method the real counter is in the PostgreSQL sequence (`ir_sequence_` + number) |
| `number_increment` | integer |  | Increment |
| `padding` | integer |  | Length padded with zeros |
| `use_date_range` | boolean |  | Is there a separate counter for each date range? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## ir_sequence_date_range

Date ranges of number sequences

> Odoo model `ir.sequence.date_range`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `number_next` | integer |  | Next number |
| `sequence_id` | integer |  | Number sequence |
| `date_from` | date |  | Start date |
| `date_to` | date |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sequence_id` | [`ir_sequence`](#ir_sequence) | Equals ir_sequence.id |

## ir_attachment

File attachments, images and documents

> Odoo model `ir.attachment`, added by the `base` module.

> The file itself is usually on the server disk (filestore); its path is in `store_fname`. Image fields such as `image_1920` are not columns either; they are written here with `res_field`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | File name |
| `type` | varchar |  | Type (binary: File, url: Link, cloud_storage: Cloud storage) |
| `res_model` | varchar |  | Model of the related record |
| `res_id` | integer |  | Number of the related record |
| `res_field` | varchar |  | Field the file belongs to; empty for regular attachments |
| `url` | varchar | 1024 | Link address |
| `public` | boolean |  | Is it public? |
| `db_datas` | bytea |  | File content; set only if stored in the database |
| `store_fname` | varchar |  | File path on disk |
| `file_size` | integer |  | Size (bytes) |
| `checksum` | varchar | 40 | SHA-1 checksum |
| `mimetype` | varchar |  | File type |
| `index_content` | text |  | Searchable text content |
| `theme_template_id` | integer |  | Its source in the theme [`website` module] |
| `description` | text |  | Description |
| `key` | varchar |  | Key [`website` module] |
| `company_id` | integer |  | Company |
| `access_token` | varchar |  | Security token used for access through an external link |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## ir_config_parameter

System parameters

> Odoo model `ir.config_parameter`, added by the `base` module.

> May contain secret keys; do not export all of it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `key` | varchar |  | Parameter name |
| `value` | text |  | Value |

## ir_cron

Scheduled actions

> Odoo model `ir.cron`, added by the `base` module.

> Odoo also shows `ir.actions.server` fields on this model, but they are stored in `ir_act_server`, linked through `ir_actions_server_id`, not in this table.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User that runs the action |
| `ir_actions_server_id` | integer |  | Server action that runs |
| `cron_name` | varchar |  | Task name |
| `interval_number` | integer |  | Run interval |
| `interval_type` | varchar |  | Unit of the interval (minutes: Minutes, hours: Hours, days: Days, weeks: Weeks, months: Months) |
| `nextcall` | timestamp |  | Next run time (UTC) |
| `lastcall` | timestamp |  | Last run time (UTC) |
| `priority` | integer |  | Priority; the lowest runs first |
| `failure_count` | integer |  | Number of consecutive errors |
| `first_failure_date` | timestamp |  | Time of the first error |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `ir_actions_server_id` | [`ir_act_server`](#ir_act_server) | Equals ir_act_server.id |

## ir_cron_trigger

Additional run times of scheduled actions

> Odoo model `ir.cron.trigger`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `call_at` | timestamp |  | Run time |
| `cron_id` | integer |  | Scheduled action |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cron_id` | [`ir_cron`](#ir_cron) | Equals ir_cron.id |

## ir_cron_progress

Progress records of scheduled actions

> Odoo model `ir.cron.progress`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `remaining` | integer |  | Number of records remaining |
| `done` | integer |  | Number of records processed |
| `timed_out_counter` | integer |  | Number of timeouts |
| `deactivate` | boolean |  | Should the action be turned off? |
| `cron_id` | integer |  | Scheduled action |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cron_id` | [`ir_cron`](#ir_cron) | Equals ir_cron.id |

## ir_default

Default values

> Odoo model `ir.default`, added by the `base` module.

> For company-dependent fields (`company_dependent`), the value here applies if the record has no value of its own.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User; empty means everyone |
| `field_id` | integer |  | Field |
| `company_id` | integer |  | Company; empty means all |
| `condition` | varchar |  | Condition |
| `json_value` | varchar |  | Value (JSON text) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## ir_filters

Saved searches

> Odoo model `ir.filters`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `model_id` | varchar |  | Name of the model |
| `sort` | varchar |  | Sorting |
| `action_id` | integer |  | Screen where the search was saved |
| `embedded_action_id` | integer |  | Embedded action where the search was saved |
| `embedded_parent_res_id` | integer |  | Parent record of the embedded action |
| `domain` | text |  | Record filter (Odoo domain expression) |
| `context` | text |  | Context values passed when the screen opens |
| `is_default` | boolean |  | Is it the default? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `action_id` | [`ir_actions`](#ir_actions) | Equals ir_actions.id |
| `embedded_action_id` | [`ir_embedded_actions`](#ir_embedded_actions) | Equals ir_embedded_actions.id |

## ir_logging

Server log written to the database

> Odoo model `ir.logging`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the logger |
| `type` | varchar |  | Source (client: Browser, server: Server) |
| `dbname` | varchar |  | Database name |
| `level` | varchar |  | Level |
| `path` | varchar |  | File path |
| `func` | varchar |  | Function |
| `line` | varchar |  | Line |
| `message` | text |  | Message |

## ir_mail_server

Outgoing mail servers

> Odoo model `ir.mail_server`, added by the `base` module.

> Contains a password and private key; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `smtp_host` | varchar |  | Server address |
| `smtp_port` | integer |  | Port |
| `smtp_user` | varchar |  | Username |
| `smtp_authentication` | varchar |  | Authentication (login: Username, certificate: Certificate, cli: Command line, gmail: Gmail, outlook: Outlook) |
| `smtp_encryption` | varchar |  | Encryption. Values: `none`, `starttls_strict`, `starttls`, `ssl_strict`, `ssl` |
| `from_filter` | varchar |  | Senders that use this server |
| `smtp_pass` | varchar |  | Password (do not query) |
| `smtp_ssl_certificate` | bytea |  | Client certificate |
| `smtp_ssl_private_key` | bytea |  | Private key (do not query) |
| `smtp_debug` | boolean |  | Log the connection details? |
| `owner_limit_time` | timestamp |  | On a personal server, the moment the sending counter started [`mail` module] |
| `owner_limit_count` | integer |  | On a personal server, the number of emails sent in the last minute [`mail` module] |
| `google_gmail_refresh_token` | varchar |  | Gmail refresh token (secret) [`google_gmail` module] |
| `google_gmail_access_token` | varchar |  | Gmail access token (secret) [`google_gmail` module] |
| `google_gmail_access_token_expiration` | integer |  | Expiry of the Gmail token (Unix time) [`google_gmail` module] |
| `microsoft_outlook_refresh_token` | varchar |  | Outlook refresh token (secret) [`microsoft_outlook` module] |
| `microsoft_outlook_access_token` | varchar |  | Outlook access token (secret) [`microsoft_outlook` module] |
| `microsoft_outlook_access_token_expiration` | integer |  | Expiry of the Outlook token (Unix time) [`microsoft_outlook` module] |
| `owner_user_id` | integer |  | Owner user [`mail` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `owner_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## ir_ui_menu

Menus

> Odoo model `ir.ui.menu`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Menu name [translatable] |
| `action` | varchar |  | Action opened (model,number) |
| `web_icon` | varchar |  | Symbol |
| `parent_id` | integer |  | Parent record |
| `parent_path` | varchar |  | Numbers of the parent records separated by slashes (e.g. 1/5/12/) |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent_id` | [`ir_ui_menu`](#ir_ui_menu) | Equals ir_ui_menu.id |

## ir_ui_view

Screen views

> Odoo model `ir.ui.view`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | View name |
| `type` | varchar |  | View type. Values: `list`, `form`, `graph`, `pivot`, `calendar`, `kanban`, `search`, `card`, `qweb`, `hierarchy`, `activity` |
| `model` | varchar |  | Name of the model |
| `key` | varchar |  | Technical key |
| `arch_db` | jsonb |  | XML content of the view [translatable] |
| `arch_fs` | varchar |  | Source file |
| `inherit_id` | integer |  | View that it modifies |
| `mode` | varchar |  | Mode (primary: Base view, extension: Extension) |
| `priority` | integer |  | Priority; the lowest comes first |
| `visibility` | varchar |  | Who can see the page (public: Everyone, connected: Logged-in users, restricted_group: Access group, password: Those who know the password) [`website` module] |
| `arch_updated` | boolean |  | Was it modified from the screen? |
| `arch_prev` | text |  | Content before the last change |
| `customize_show` | boolean |  | Can it be toggled in the website editor? [`portal` module] |
| `track` | boolean |  | Record page visits? [`website` module] |
| `visibility_password` | varchar |  | Page password; holds a password hash, do not export it [`website` module] |
| `theme_template_id` | integer |  | Its source in the theme [`website` module] |
| `notes` | text |  | Notes |
| `technical_usage` | varchar |  | Technical usage type. Values: `mail_post_source`, `mass_mailing` |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? [`website` module] |
| `website_meta_title` | jsonb |  | Search engine title [translatable, `website` module] |
| `website_meta_description` | jsonb |  | Search engine description [translatable, `website` module] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable, `website` module] |
| `website_meta_og_img` | varchar |  | Image for social media sharing [`website` module] |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable, `website` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inherit_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## ir_ui_view_custom

Dashboard views customized by the user

> Odoo model `ir.ui.view.custom`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | User (responsible) |
| `ref_id` | integer |  | Original view |
| `arch` | text |  | Content |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `ref_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |

## ir_asset

List of front-end files (JavaScript, CSS)

> Odoo model `ir.asset`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `bundle` | varchar |  | Bundle name |
| `directive` | varchar |  | Operation (append: Add to the end, prepend: Add to the beginning, remove: Remove, replace: Replace, etc.) |
| `path` | varchar |  | File path |
| `theme_template_id` | integer |  | Its source in the theme [`website` module] |
| `target` | varchar |  | Target |
| `key` | varchar |  | Key [`website` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `website_id` | integer |  | Website where it applies; empty means all [`website` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## ir_actions

Parent table of actions

> Odoo model `ir.actions.actions`, added by the `base` module. The table name differs from the model name.

> The tables `ir_act_window`, `ir_act_server`, `ir_act_url`, `ir_act_client` and `ir_act_report_xml` derive from this table through PostgreSQL table inheritance. Querying `ir_actions` returns the shared columns of all of them.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Action name [translatable] |
| `type` | varchar |  | Model name of the action |
| `path` | varchar |  | Name shown in the web address |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |

## ir_act_window

Actions that open a screen

> Odoo model `ir.actions.act_window`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `type` | varchar |  | Model name of the action |
| `res_model` | varchar |  | Model opened |
| `domain` | varchar |  | Record filter |
| `view_mode` | varchar |  | Screen types (e.g. list,form) |
| `target` | varchar |  | Where it opens (current: Same window, new: Pop-up window, fullscreen: Full screen, main: Main screen) |
| `res_id` | integer |  | Record opened directly |
| `search_view_id` | integer |  | Search view |
| `usage` | varchar |  | Place of use |
| `mobile_view_mode` | varchar |  | Screen type opened first on mobile |
| `filter` | boolean |  | Is it used as a filter? |
| `cache` | boolean |  | Cache the data in the browser? |
| `path` | varchar |  | Path |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |
| `view_id` | integer |  | Screen view |
| `context` | varchar |  | Context values passed when the screen opens |
| `limit` | integer |  | Maximum number of records |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `search_view_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `view_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |

## ir_act_window_view

Views used by the action

> Odoo model `ir.actions.act_window.view`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `act_window_id` | integer |  | Window action |
| `view_mode` | varchar |  | Screen type. Values: `list`, `form`, `graph`, `pivot`, `calendar`, `kanban`, `hierarchy`, `activity` |
| `view_id` | integer |  | Screen view |
| `multi` | boolean |  | Does it appear only on the list screen? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `act_window_id` | [`ir_act_window`](#ir_act_window) | Equals ir_act_window.id |
| `view_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |

## ir_act_url

Actions that open a web address

> Odoo model `ir.actions.act_url`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `type` | varchar |  | Model name of the action |
| `target` | varchar |  | Where it opens (new: New window, self: Same window, download: Download) |
| `path` | varchar |  | Path |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |
| `url` | text |  | Web address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |

## ir_act_client

Actions that run in the browser

> Odoo model `ir.actions.client`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `type` | varchar |  | Model name of the action |
| `tag` | varchar |  | Technical name of the action |
| `target` | varchar |  | Where it opens (current: Same window, new: Pop-up window, fullscreen: Full screen, main: Main screen) |
| `params_store` | text |  | Additional parameters |
| `path` | varchar |  | Path |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |
| `res_model` | varchar |  | Model name of the related record |
| `context` | varchar |  | Context values passed when the screen opens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |

## ir_act_server

Server actions (automated steps)

> Odoo model `ir.actions.server`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `code` | text |  | Python code |
| `state` | varchar |  | What it does (object_write: Update a record, object_create: Create a record, object_copy: Duplicate a record, code: Python code, webhook: Webhook notification, multi: Multiple actions, next_activity: Create an activity, mail_post: Send a message, log_note: Write a note, followers: Add followers, remove_followers: Remove followers, sms: Send an SMS) |
| `type` | varchar |  | Model name of the action |
| `usage` | varchar |  | Usage (ir_actions_server: Server action, ir_cron: Scheduled action, base_automation: Automation rule) |
| `model_id` | integer |  | Model it runs on |
| `crud_model_id` | integer |  | Model of the record to create |
| `update_path` | varchar |  | Field to update |
| `value` | text |  | Value to write |
| `evaluation_type` | varchar |  | Type of the value (value: Fixed, sequence: Number sequence, equation: Computation) |
| `base_automation_id` | integer |  | Linked automation rule [`base_automation` module] |
| `webhook_url` | varchar |  | Webhook address |
| `activity_user_id` | integer |  | Responsible user of the activity to create [`mail` module] |
| `activity_summary` | varchar |  | Summary of the activity to create [`mail` module] |
| `activity_note` | text |  | Note of the activity to create [`mail` module] |
| `activity_date_deadline_range` | integer |  | How many units later the activity is due [`mail` module] |
| `activity_date_deadline_range_type` | varchar |  | Unit of the activity delay (days: Days, weeks: Weeks, months: Months) [`mail` module] |
| `activity_user_type` | varchar |  | How the activity's responsible user is chosen (specific: Specific user, role: Specific role, generic: From a field on the record) [`mail` module] |
| `activity_user_field_name` | varchar |  | Field the responsible user is taken from [`mail` module] |
| `activity_role_id` | integer |  | Role responsible for the activity [`mail` module] |
| `automated_name` | varchar |  | Name given by the system |
| `link_field_id` | integer |  | Field the new record is linked to |
| `update_field_id` | integer |  | Field to update |
| `update_property` | varchar |  | Property to update |
| `update_related_model_id` | integer |  | Model the updated field belongs to |
| `update_m2m_operation` | varchar |  | Operation on multiple links (add: Add, remove: Remove, set: Replace with this, clear: Clear) |
| `update_boolean_value` | varchar |  | Value to write to a boolean field (true: Yes, false: No) |
| `html_value` | text |  | Value to write to an HTML field |
| `resource_ref` | varchar |  | Record to write to a link field (model,number) |
| `selection_value` | integer |  | Value to write to a selection field |
| `property_selection` | varchar |  | Value to write to a selection property |
| `followers_type` | varchar |  | Followers to add (specific: Specific people, generic: From a field on the record) [`mail` module] |
| `followers_partner_field_name` | varchar |  | Field the followers are taken from [`mail` module] |
| `mail_post_autofollow` | boolean |  | Should recipients become followers of the record? [`mail` module] |
| `log_note_note` | jsonb |  | Internal note to write [translatable, `mail` module] |
| `website_path` | varchar |  | Web address that calls the action [`website` module] |
| `website_published` | boolean |  | Can it be called from the website? [`website` module] |
| `path` | varchar |  | Path |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |
| `parent_id` | integer |  | Parent record |
| `sequence_id` | integer |  | Number sequence |
| `template_id` | integer |  | Email template [`mail` module] |
| `sms_template_id` | integer |  | SMS template [`sms` module] |
| `activity_type_id` | integer |  | Activity type [`mail` module] |
| `sequence` | integer |  | Sequence |
| `activity_plan_id` | integer |  | Activity plan [`mail` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `crud_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `base_automation_id` | [`base_automation`](#base_automation) | Equals base_automation.id |
| `activity_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `activity_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | Equals res_role.id |
| `link_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `update_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `update_related_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `selection_value` | [`ir_model_fields_selection`](#ir_model_fields_selection) | Equals ir_model_fields_selection.id |
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `parent_id` | [`ir_act_server`](#ir_act_server) | Equals ir_act_server.id |
| `sequence_id` | [`ir_sequence`](#ir_sequence) | Equals ir_sequence.id |
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | Equals sms_template.id |
| `activity_type_id` | [`mail_activity_type`](21-mesajlasma.md#mail_activity_type) | Equals mail_activity_type.id |
| `activity_plan_id` | [`mail_activity_plan`](21-mesajlasma.md#mail_activity_plan) | Equals mail_activity_plan.id |

## ir_act_report_xml

Printed reports

> Odoo model `ir.actions.report`, added by the `base` module. The table name differs from the model name.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `type` | varchar |  | Model name of the action |
| `report_name` | varchar |  | Technical name of the template |
| `report_type` | varchar |  | Format. Values: `qweb-html`, `qweb-pdf`, `qweb-text`, `qweb-pdf-wkhtmltopdf`, `qweb-pdf-paper-muncher` |
| `model` | varchar |  | Name of the model |
| `print_report_name` | jsonb |  | Expression for the file name [translatable] |
| `attachment` | varchar |  | Name used when saved as an attachment |
| `attachment_use` | boolean |  | Use the saved copy? |
| `is_invoice_report` | boolean |  | Is it an invoice report? [`account` module] |
| `save_as_attachment` | boolean |  | Save the output as an attachment? |
| `path` | varchar |  | Path |
| `help` | jsonb |  | Help text [translatable] |
| `explanation` | text |  | Text explaining what the record is for |
| `binding_model_id` | integer |  | Model in whose menu the action appears |
| `binding_type` | varchar |  | Which menu it appears in (action: Action, report: Print) |
| `binding_view_types` | varchar |  | Screen types where the link appears |
| `multi` | boolean |  | Does it appear only on the list screen? |
| `paperformat_id` | integer |  | Paper format |
| `domain` | varchar |  | Record filter (Odoo domain expression) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `binding_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `paperformat_id` | [`report_paperformat`](#report_paperformat) | Equals report_paperformat.id |

## report_paperformat

Paper formats

> Odoo model `report.paperformat`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `format` | varchar |  | Paper size |
| `margin_top` | double precision |  | Top margin (mm) |
| `margin_bottom` | double precision |  | Bottom margin (mm) |
| `margin_left` | double precision |  | Left margin (mm) |
| `margin_right` | double precision |  | Right margin (mm) |
| `page_height` | integer |  | Page height (mm) |
| `page_width` | integer |  | Page width (mm) |
| `orientation` | varchar |  | Orientation (Portrait: Portrait, Landscape: Landscape) |
| `header_line` | boolean |  | Show a header line? |
| `header_spacing` | integer |  | Header spacing (mm) |
| `dpi` | integer |  | Resolution |
| `disable_shrinking` | boolean |  | Is shrinking disabled? |
| `css_margins` | boolean |  | Take the margins from CSS? |
| `default` | boolean |  | Is it the default? |

## ir_exports

Saved export lists

> Odoo model `ir.exports`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `resource` | varchar |  | Name of the model |

## ir_exports_line

Fields of the export list

> Odoo model `ir.exports.line`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the domain or field |
| `export_id` | integer |  | List |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `export_id` | [`ir_exports`](#ir_exports) | Equals ir_exports.id |

## base_automation

Automation rules

> Odoo model `base.automation`, added by the `base_automation` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Rule name [translatable] |
| `model_id` | integer |  | Model being watched |
| `trigger` | varchar |  | Triggering event (on_create_or_write: On save, on_create: On creation, on_write: On update, on_unlink: On deletion, on_time: Based on a date, on_time_created: After creation, on_time_updated: After the last update, on_change: On change on screen, on_webhook: On webhook, on_stage_set: When a stage is set, on_user_set: When a user is set, on_tag_set: When a tag is added, on_state_set: When a state is set, on_priority_set: When a priority is set, on_archive: On archiving, on_unarchive: On unarchiving, on_message_received: On incoming message, on_message_sent: On outgoing message) |
| `trg_date_id` | integer |  | Date field it is based on |
| `trg_date_range` | integer |  | Duration |
| `trg_date_range_type` | varchar |  | Unit of the delay (minutes: Minutes, hour: Hours, day: Days, month: Months) |
| `trg_date_range_mode` | varchar |  | Direction of the delay (after: After, before: Before) |
| `filter_pre_domain` | varchar |  | Filter before the change |
| `filter_domain` | varchar |  | Filter for applying |
| `last_run` | timestamp |  | Last run time |
| `webhook_uuid` | varchar |  | Webhook identifier |
| `record_getter` | varchar |  | Code that finds the record for the webhook |
| `log_webhook_calls` | boolean |  | Log incoming calls? |
| `trg_selection_field_id` | integer |  | Selection value that triggers it |
| `trg_field_ref` | integer |  | Number of the linked record that triggers it |
| `trg_date_calendar_id` | integer |  | Working schedule used to compute the delay |
| `description` | text |  | Description |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `trg_date_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |
| `trg_selection_field_id` | [`ir_model_fields_selection`](#ir_model_fields_selection) | Equals ir_model_fields_selection.id |
| `trg_date_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | Equals resource_calendar.id |

## auth_oauth_provider

External identity providers (OAuth)

> Odoo model `auth.oauth.provider`, added by the `auth_oauth` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `client_id` | varchar |  | Client identifier |
| `auth_endpoint` | varchar |  | Login address |
| `validation_endpoint` | varchar |  | Validation address |
| `enabled` | boolean |  | Is it enabled? |
| `body` | jsonb |  | Text of the login button [translatable] |
| `scope` | varchar |  | Information requested |
| `data_endpoint` | varchar |  | Additional information address |
| `css_class` | varchar |  | CSS class of the button |
| `icon` | varchar |  | Symbol |
| `sequence` | integer |  | Sequence |

## certificate_certificate

Digital certificates

> Odoo model `certificate.certificate`, added by the `certificate` module.

> Contains a password and a link to the private key; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `subject_common_name` | varchar |  | Name of the certificate holder |
| `serial_number` | varchar |  | Serial number |
| `date_start` | timestamp |  | Start of validity |
| `date_end` | timestamp |  | End of validity |
| `content_format` | varchar |  | File format. Values: `der`, `pem`, `pkcs12` |
| `public_key_id` | integer |  | Public key |
| `scope` | varchar |  | Usage (general: General, ca: Certificate authority) |
| `pkcs12_password` | varchar |  | Certificate password (do not query) |
| `private_key_id` | integer |  | Private key |
| `loading_error` | text |  | Error that occurred while reading the file |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `public_key_id` | [`certificate_key`](#certificate_key) | Equals certificate_key.id |
| `private_key_id` | [`certificate_key`](#certificate_key) | Equals certificate_key.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## certificate_key

Encryption keys

> Odoo model `certificate.key`, added by the `certificate` module.

> May contain a private key; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `public` | boolean |  | Is it a public key? |
| `password` | varchar |  | Password (do not include in reports) |
| `loading_error` | text |  | Error that occurred while reading the file |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## printer_printer

Network printers

> Odoo model `printer.printer`, added by the `printer` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `type` | varchar |  | Type (zpl: Label, epos: Receipt) |
| `ip_address` | varchar |  | IP address |

## ir_actions_server_history

Previous versions of the code in server actions

> Odoo model `ir.actions.server.history`, added by the `base` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `code` | text |  | The code as it was at that time |
| `action_id` | integer |  | Server action |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `action_id` | [`ir_act_server`](#ir_act_server) | Equals ir_act_server.id |

## ir_actions_todo

Steps run once during setup

> Odoo model `ir.actions.todo`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `state` | varchar |  | Status (open: To do, done: Done) |
| `action_id` | integer |  | Action opened |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `action_id` | [`ir_actions`](#ir_actions) | Equals ir_actions.id |

## ir_embedded_actions

Embedded actions added at the top of screens

> Odoo model `ir.embedded.actions`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name of the button [translatable] |
| `user_id` | integer |  | User who added it; if empty, everyone sees it |
| `parent_action_id` | integer |  | Screen it was added to |
| `parent_res_id` | integer |  | Parent record it was added to |
| `parent_res_model` | varchar |  | Model of the parent record |
| `action_id` | integer |  | Action opened |
| `python_method` | varchar |  | Method executed |
| `default_view_mode` | varchar |  | Screen type opened |
| `domain` | varchar |  | Record filter (Odoo domain expression) |
| `context` | varchar |  | Context values passed when the screen opens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `parent_action_id` | [`ir_act_window`](#ir_act_window) | Equals ir_act_window.id |
| `action_id` | [`ir_actions`](#ir_actions) | Equals ir_actions.id |

## properties_base_definition

Properties defined per model

> Odoo model `properties.base.definition`, added by the `base` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `properties_field_id` | integer |  | Field that holds the properties |
| `properties_definition` | jsonb |  | Definition of the properties |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `properties_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |

## report_layout

Document layout options

> Odoo model `report.layout`, added by the `base` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `view_id` | integer |  | View of the layout |
| `image` | varchar |  | Preview image |
| `pdf` | varchar |  | Preview PDF |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `view_id` | [`ir_ui_view`](#ir_ui_view) | Equals ir_ui_view.id |

## ir_profile

Performance profiling records

> Odoo model `ir.profile`, added by the `base` module.

> Filled only when profiling is turned on.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `session` | varchar |  | Profiling session |
| `duration` | numeric |  | Duration (seconds) |
| `cpu_duration` | numeric |  | CPU time (seconds) |
| `init_stack_trace` | text |  | Initial stack trace |
| `sql` | text |  | SQL queries measured |
| `sql_count` | integer |  | Number of queries |
| `traces_async` | text |  | Stack traces sampled at intervals |
| `others` | text |  | Other measurements |
| `qweb` | text |  | Template measurements |
| `entry_count` | integer |  | Number of measurements |

## ir_profile_query

Unique SQL queries found in the profile

> Odoo model `ir.profile.query`, added by the `base` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `profile_id` | integer |  | Profiling record |
| `time` | double precision |  | Duration |
| `query` | text |  | Query pattern |
| `full_query` | text |  | Full query |
| `plan` | text |  | Query plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `profile_id` | [`ir_profile`](#ir_profile) | Equals ir_profile.id |

## res_users_settings_embedded_action

User preferences for embedded actions

> Odoo model `res.users.settings.embedded.action`, added by the `web` module.

> New in 19.0, not present in 18.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_setting_id` | integer |  | User setting |
| `action_id` | integer |  | Window action |
| `embedded_actions_order` | varchar |  | Order of the buttons |
| `embedded_actions_visibility` | varchar |  | Visible buttons |
| `embedded_visibility` | boolean |  | Is the top bar open? |
| `res_model` | varchar |  | Model name of the related record |
| `res_id` | integer |  | Number of the related record; the model field tells its table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_setting_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | Equals res_users_settings.id |
| `action_id` | [`ir_act_window`](#ir_act_window) | Equals ir_act_window.id |

## res_company_ldap

LDAP login settings

> Odoo model `res.company.ldap`, added by the `auth_ldap` module.

> Contains a password; do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `company` | integer |  | Company |
| `ldap_server` | varchar |  | Server address |
| `ldap_server_port` | integer |  | Port |
| `ldap_binddn` | varchar |  | Binding user |
| `ldap_password` | varchar |  | Password (do not query) |
| `ldap_filter` | varchar |  | User filter |
| `ldap_base` | varchar |  | Search base |
| `user` | integer |  | User used as the template for new users |
| `create_user` | boolean |  | Create a user on first login? |
| `ldap_tls` | boolean |  | Use TLS? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `company` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |
| `user` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## auth_passkey_key

Passkeys (login without a password)

> Odoo model `auth.passkey.key`, added by the `auth_passkey` module.

> The user is in `create_uid`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name of the key |
| `credential_identifier` | varchar |  | Key identifier |
| `sign_count` | integer |  | Usage counter |

## base_geo_provider

Services that find locations from addresses

> Odoo model `base.geo_provider`, added by the `base_geolocalize` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `tech_name` | varchar |  | Technical name |

## base_import_mapping

Column mappings remembered in file imports

> Odoo model `base_import.mapping`, added by the `base_import` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `res_model` | varchar |  | Model imported |
| `column_name` | varchar |  | Column heading in the file |
| `field_name` | varchar |  | Mapped Odoo field |

## onboarding_onboarding

Onboarding panels

> Odoo model `onboarding.onboarding`, added by the `onboarding` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `route_name` | varchar |  | Name of the panel in the address |
| `text_completed` | varchar |  | Message shown when complete |
| `panel_close_action_name` | varchar |  | Name of the closing action |
| `sequence` | integer |  | Sequence |

## onboarding_onboarding_step

Steps of the onboarding panel

> Odoo model `onboarding.onboarding.step`, added by the `onboarding` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `title` | jsonb |  | Step title [translatable] |
| `button_text` | jsonb |  | Button text [translatable] |
| `done_icon` | varchar |  | Icon shown when done |
| `done_text` | jsonb |  | Text shown when done [translatable] |
| `step_image_filename` | varchar |  | Name of the image file |
| `step_image_alt` | jsonb |  | Description of the image [translatable] |
| `panel_step_open_action_name` | varchar |  | Action run by the button |
| `is_per_company` | boolean |  | Is it separate for each company? |
| `description` | jsonb |  | Description [translatable] |
| `sequence` | integer |  | Sequence |

## onboarding_progress

Progress of onboarding panels

> Odoo model `onboarding.progress`, added by the `onboarding` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `onboarding_state` | varchar |  | Status (not_done: Not done, just_done: Just done, done: Done) |
| `is_onboarding_closed` | boolean |  | Was the panel closed? |
| `onboarding_id` | integer |  | Onboarding panel |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `onboarding_id` | [`onboarding_onboarding`](#onboarding_onboarding) | Equals onboarding_onboarding.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## onboarding_progress_step

Progress of onboarding steps

> Odoo model `onboarding.progress.step`, added by the `onboarding` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `step_state` | varchar |  | Status of the step |
| `step_id` | integer |  | Onboarding step |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `step_id` | [`onboarding_onboarding_step`](#onboarding_onboarding_step) | Equals onboarding_onboarding_step.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## web_tour_tour

Guided tours

> Odoo model `web_tour.tour`, added by the `web_tour` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Tour name |
| `rainbow_man_message` | jsonb |  | Closing message [translatable] |
| `custom` | boolean |  | Is it user-defined? |
| `url` | varchar |  | Starting address |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

## web_tour_tour_step

Steps of the guided tour

> Odoo model `web_tour.tour.step`, added by the `web_tour` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `trigger` | varchar |  | Screen element highlighted (CSS selector) |
| `content` | varchar |  | Tooltip text |
| `tooltip_position` | varchar |  | Tooltip position (bottom: Bottom, top: Top, right: Right, left: Left) |
| `tour_id` | integer |  | Tour |
| `run` | varchar |  | Action performed in the step |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tour_id` | [`web_tour_tour`](#web_tour_tour) | Equals web_tour_tour.id |

## portal_entry

Cards on the customer portal

> Odoo model `portal.entry`, added by the `portal` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Title of the card [translatable] |
| `url` | varchar |  | Address opened |
| `category` | varchar |  | Section |
| `placeholder_count` | varchar |  | Value the count is taken from |
| `show_in_portal` | boolean |  | Show on the portal? |
| `is_config_card` | boolean |  | Is it a settings card? |
| `description` | jsonb |  | Description [translatable] |
| `sequence` | integer |  | Sequence |

## data_recycle_model

Rules for cleaning up old records

> Odoo model `data_recycle.model`, added by the `data_recycle` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Rule name |
| `res_model_id` | integer |  | Model cleaned up |
| `res_model_name` | varchar |  | Name of the model |
| `domain` | varchar |  | Filter of the records to clean up |
| `recycle_mode` | varchar |  | Mode (manual: With confirmation, automatic: Automatic) |
| `recycle_action` | varchar |  | Action (archive: Archive, unlink: Delete) |
| `time_field_id` | integer |  | Date field the age is computed from |
| `time_field_delta` | integer |  | How many units old a record must be to be cleaned up |
| `time_field_delta_unit` | varchar |  | Unit of the time (days: Days, weeks: Weeks, months: Months, years: Years) |
| `include_archived` | boolean |  | Include archived records too? |
| `notify_frequency` | integer |  | Notification interval |
| `notify_frequency_period` | varchar |  | Unit of the notification interval (days: Days, weeks: Weeks, months: Months) |
| `last_notification` | timestamp |  | Time of the last notification |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `res_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `time_field_id` | [`ir_model_fields`](#ir_model_fields) | Equals ir_model_fields.id |

## data_recycle_record

Records waiting to be cleaned up

> Odoo model `data_recycle.record`, added by the `data_recycle` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `recycle_model_id` | integer |  | Rule |
| `res_model_name` | varchar |  | Model of the record |
| `res_id` | integer |  | Number of the record |
| `res_model_id` | integer |  | Model of the related record |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `company_id` | integer |  | Company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `recycle_model_id` | [`data_recycle_model`](#data_recycle_model) | Equals data_recycle_model.id |
| `res_model_id` | [`ir_model`](#ir_model) | Equals ir_model.id |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | Equals res_company.id |

## privacy_log

Personal data search and deletion records

> Odoo model `privacy.log`, added by the `privacy_lookup` module.

> The trace of actions taken for KVKK (Turkish data protection law) and GDPR requests.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `date` | timestamp |  | Transaction time |
| `user_id` | integer |  | Person who did it |
| `anonymized_name` | varchar |  | Anonymized name of the person searched for |
| `anonymized_email` | varchar |  | Anonymized email of the person searched for |
| `execution_details` | text |  | Operations performed |
| `records_description` | text |  | Records found |
| `additional_note` | text |  | Additional note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## iap_account

Accounts for Odoo's paid services

> Odoo model `iap.account`, added by the `iap` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `state` | varchar |  | Status (banned: Banned, registered: Registered, unregistered: Not registered) |
| `service_id` | integer |  | Service |
| `service_locked` | boolean |  | Is the service locked? |
| `account_token` | varchar | 43 | Account token (secret) |
| `balance_amount` | double precision |  | Remaining credits |
| `warning_threshold` | double precision |  | Credit threshold for the warning |
| `sender_name` | varchar |  | SMS sender name [`sms` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `service_id` | [`iap_service`](#iap_service) | Equals iap_service.id |

## iap_service

Odoo's paid services

> Odoo model `iap.service`, added by the `iap` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `technical_name` | varchar |  | Technical name |
| `unit_name` | jsonb |  | Unit of the credits [translatable] |
| `integer_balance` | boolean |  | Are credits whole numbers? |
| `price_description` | jsonb |  | Price description [translatable] |
| `description` | jsonb |  | Description [translatable] |

## iap_service_pack

Credit packs of paid services

> Odoo model `iap.service.pack`, added by the `iap` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `credit` | double precision |  | Amount of credits |
| `service_id` | integer |  | Service |
| `iap_service_pack_identifier` | integer |  | Number of the pack |
| `price` | double precision |  | Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `service_id` | [`iap_service`](#iap_service) | Equals iap_service.id |

## res_users_apikeys

API keys

> Odoo model `res.users.apikeys`, added by the `base` module.

> Odoo creates this table with a separate SQL command; it has no `create_uid`, `write_uid` or `write_date` columns. It contains key hashes, do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name given by the user |
| `user_id` | integer |  | User |
| `scope` | varchar |  | Scope the key is valid for; empty means all |
| `expiration_date` | timestamp |  | End of validity |
| `index` | varchar | 8 | First characters of the key; speeds up the lookup |
| `key` | varchar |  | Hash of the key (do not query) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## auth_totp_device

Trusted devices in two-factor authentication

> Odoo model `auth_totp.device`, added by the `auth_totp` module.

> Odoo creates this table with a separate SQL command; it has no `create_uid`, `write_uid` or `write_date` columns. It contains key hashes, do not export it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name given by the user |
| `user_id` | integer |  | User |
| `scope` | varchar |  | Scope the key is valid for; empty means all |
| `expiration_date` | timestamp |  | End of validity |
| `index` | varchar | 8 | First characters of the key; speeds up the lookup |
| `key` | varchar |  | Hash of the key (do not query) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
