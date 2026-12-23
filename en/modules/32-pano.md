# Spreadsheet Dashboards

[← Home](../README.md) · [Türkçe](../../moduller/32-pano.md) · 4 tables

| Table | Description |
|---|---|
| [`spreadsheet_dashboard`](#spreadsheet_dashboard) | Spreadsheet dashboards |
| [`spreadsheet_dashboard_group`](#spreadsheet_dashboard_group) | Dashboard sections |
| [`spreadsheet_dashboard_share`](#spreadsheet_dashboard_share) | Copies of dashboards shared by link |
| [`spreadsheet_dashboard_favorite_filters`](#spreadsheet_dashboard_favorite_filters) | Filters saved on dashboards |

## spreadsheet_dashboard

Spreadsheet dashboards

> Odoo model `spreadsheet.dashboard`, added by the `spreadsheet_dashboard` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Dashboard name [translatable] |
| `dashboard_group_id` | integer |  | Dashboard section |
| `sample_dashboard_file_path` | varchar |  | File of the sample dashboard |
| `is_published` | boolean |  | Show it on the dashboards screen? |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dashboard_group_id` | [`spreadsheet_dashboard_group`](#spreadsheet_dashboard_group) | Equals spreadsheet_dashboard_group.id |

## spreadsheet_dashboard_group

Dashboard sections

> Odoo model `spreadsheet.dashboard.group`, added by the `spreadsheet_dashboard` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `sequence` | integer |  | Sequence |

## spreadsheet_dashboard_share

Copies of dashboards shared by link

> Odoo model `spreadsheet.dashboard.share`, added by the `spreadsheet_dashboard` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `dashboard_id` | integer |  | Dashboard |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dashboard_id` | [`spreadsheet_dashboard`](#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |

## spreadsheet_dashboard_favorite_filters

Filters saved on dashboards

> Odoo model `spreadsheet.dashboard.favorite.filters`, added by the `spreadsheet_dashboard` module.

> New in 20.0, not present in 18.0 and 19.0.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `dashboard_id` | integer |  | Dashboard |
| `global_filters` | jsonb |  | Filter values |
| `is_default` | boolean |  | Is it the default? |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dashboard_id` | [`spreadsheet_dashboard`](#spreadsheet_dashboard) | Equals spreadsheet_dashboard.id |
