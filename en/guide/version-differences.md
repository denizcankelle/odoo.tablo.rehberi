# Version Differences (18.0, 19.0, 20.0)

[← Home](../README.md) · [Türkçe](../../odoo/surum-farklari.md)

The Community source code of the three versions was analyzed with the same method and compared. The tables in this guide follow 20.0. If you do not know which version you use:

```sql
SELECT latest_version FROM ir_module_module WHERE name = 'base';
```

## Tables that were removed or replaced

| Old table | Last version | Replacement |
|---|---|---|
| `ir_model_access`, `ir_rule` | 19.0 | [`ir_access`](../modules/24-sistem.md#ir_access) |
| `res_bank` | 19.0 | Bank name and SWIFT code are in [`res_partner_bank`](../modules/01-kisi-sirket-kullanici.md#res_partner_bank) |
| `hr_leave_type` | 19.0 | [`hr_work_entry_type`](../modules/15-izin-yoklama.md#hr_work_entry_type) |
| `hr_contract_type` | 19.0 | [`hr_employee_type`](../modules/14-calisan.md#hr_employee_type) |
| `hr_attendance_overtime_rule`, `hr_attendance_overtime_line` | 19.0 | [`hr_time_rule`](../modules/15-izin-yoklama.md#hr_time_rule) |
| `hr_work_entry` | 19.0 | No equivalent in Community |
| `stock_scrap` | 19.0 | [`stock_move`](../modules/09-stok.md#stock_move), field `is_scrap` |
| `account_group` | 19.0 | [`account_account`](../modules/02-muhasebe.md#account_account), field `parent_id` |
| `product_template_attribute_exclusion` | 19.0 | Relation table `product_template_attribute_excluded_value_ids_rel` |
| `website_base_unit` | 19.0 | [`product_base_unit`](../modules/08-urun.md#product_base_unit) |
| `hr_contract` | 18.0 | [`hr_version`](../modules/14-calisan.md#hr_version) |
| `hr_candidate` | 18.0 | [`hr_applicant`](../modules/16-ise-alim-yetkinlik.md#hr_applicant) |
| `hr_expense_sheet` | 18.0 | Each [`hr_expense`](../modules/14-calisan.md#hr_expense) is approved on its own |
| `stock_valuation_layer` | 18.0 | The value is in [`stock_move`](../modules/09-stok.md#stock_move) (`value`), manual corrections in [`product_value`](../modules/08-urun.md#product_value) |
| `stock_quant_package` | 18.0 | [`stock_package`](../modules/09-stok.md#stock_package) |
| `product_packaging` | 18.0 | Packagings became units of measure: [`uom_uom`](../modules/08-urun.md#uom_uom), with barcodes in [`product_uom`](../modules/08-urun.md#product_uom) |
| `uom_category` | 18.0 | [`uom_uom`](../modules/08-urun.md#uom_uom), field `relative_uom_id` |
| `procurement_group` | 18.0 | [`stock_reference`](../modules/09-stok.md#stock_reference) and [`mrp_production_group`](../modules/10-uretim.md#mrp_production_group) |
| `sale_order_option` | 18.0 | [`sale_order_line`](../modules/05-satis.md#sale_order_line), field `is_optional` |
| `account_fiscal_position_tax` | 18.0 | [`account_fiscal_position_account_tax_rel`](../modules/25-iliski-tablolari.md#account_fiscal_position_account_tax_rel) and `account_tax_alternatives` |
| `res_partner_title` | 18.0 | No equivalent |
| `bus_presence` | 18.0 | [`mail_presence`](../modules/21-mesajlasma.md#mail_presence) |
| `sale_order_template_option` | 18.0 | [`sale_order_template_line`](../modules/05-satis.md#sale_order_template_line), field `is_optional` |
| `membership_membership_line` | 18.0 | Membership lines were removed; the levels are in [`res_partner_grade`](../modules/01-kisi-sirket-kullanici.md#res_partner_grade) |
| `im_livechat_conversation_tag` | 19.0 | No equivalent |

## Columns that were renamed or moved

| Table | Old | New | Changed in |
|---|---|---|---|
| `res_partner_bank` | `acc_number`, `acc_holder_name` | `account_number`, `holder_name` | 20.0 |
| `res_partner_bank` | `sanitized_acc_number` | `sanitized_account_number` | 20.0 |
| `stock_move` | `product_uom` | `uom_id` | 20.0 |
| `stock_move_line` | `product_uom_id` | `uom_id` | 20.0 |
| `mrp_production`, `mrp_bom`, `mrp_bom_line` | `product_uom_id` | `uom_id` | 20.0 |
| `repair_order` | `product_uom` | `uom_id` | 20.0 |
| `purchase_order_line` | `product_uom` | `product_uom_id` (19.0), `uom_id` (20.0) | 19.0 and 20.0 |
| `sale_order_line` | `product_uom` | `product_uom_id` | 19.0 |
| `product_template` | `expense_policy` | `reinvoice_policy` | 20.0 |
| `product_template` | `hs_code`, `country_of_origin` | Moved to `product_product` | 20.0 |
| `account_move` | `checked` | `review_state` | 20.0 |
| `account_move_line` | `deductible_amount` | `deductible_percentage` | 20.0 |
| `hr_leave`, `hr_leave_allocation` | `holiday_status_id` | `work_entry_type_id` | 20.0 |
| `hr_employee` | `department_id`, `job_id`, `resource_calendar_id`, `identification_id`, `marital` | Moved to `hr_version` | 19.0 |
| `pos_order_line` | `coupon_id` | `card_id` | 20.0 |
| `purchase_order` | `state = 'done'` | `locked = true` | 19.0 |

## Columns that were removed

| Table | Column | Last version | Note |
|---|---|---|---|
| `stock_move` | `name` | 18.0 | Use `reference` for the document number |
| `uom_uom` | `category_id`, `uom_type`, `rounding` | 18.0 | The meaning of `factor` was also inverted |
| `res_partner` | `mobile`, `title` | 18.0 | |
| `res_partner` | `company_registry` | 19.0 | 20.0 introduced `additional_identifiers` |
| `loyalty_card` | `points` | 19.0 | Add up [`loyalty_history`](../modules/19-sadakat.md#loyalty_history) |
| `pos_session` | `move_id`, `cash_register_balance_start`, `cash_register_balance_end_real` | 19.0 | Entries are linked through `account_move.pos_session_sales_id` |
| `maintenance_request` | `user_id`, `request_date` | 19.0 | Technicians are in [`maintenance_request_res_users_rel`](../modules/25-iliski-tablolari.md#maintenance_request_res_users_rel) |
| `hr_attendance` | `overtime_hours`, `expected_hours` | 19.0 | |
| `product_category` | `complete_name` | 19.0 | Derived from `parent_path` |
| `account_account` | `deprecated` | 18.0 | 19.0 introduced `active` |

## Columns whose type changed

| Table and column | Old type | New type | Changed in |
|---|---|---|---|
| `product_category.name` | varchar | jsonb (translatable) | 20.0 |
| `product_template.sale_delay` | integer | jsonb (per company) | 20.0 |
| `account_move_line.name` | varchar | text | 20.0 |
| `account_tax.invoice_legal_notes` | text | jsonb (translatable) | 19.0 |

## Accounting of POS sales

In 19.0 and earlier, closing a POS session created a journal entry of type `entry`. In 20.0, sales become documents of type `out_invoice` and refunds become `out_refund`. Old queries that compute revenue from the invoice table therefore also count POS sales in 20.0.

## 17.0 and earlier

This guide does not cover 17.0 and earlier. The two differences you are most likely to meet: company-dependent fields were in the `ir_property` table up to 17.0, and the account code was in the `account_account.code` column.
