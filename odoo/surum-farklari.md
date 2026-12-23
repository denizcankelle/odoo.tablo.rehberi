# Sürüm Farkları (18.0, 19.0, 20.0)

[← Ana sayfa](../README.md)

Üç sürümün Community kaynak kodu aynı yöntemle çözümlenip karşılaştırıldı. Sayfadaki tablolar 20.0'a göredir. Kullandığınız sürümü bilmiyorsanız:

```sql
SELECT latest_version FROM ir_module_module WHERE name = 'base';
```

## Kalkan ve yerine başkası gelen tablolar

| Eski tablo | Son sürüm | Yerine |
|---|---|---|
| `ir_model_access`, `ir_rule` | 19.0 | [`ir_access`](../moduller/24-sistem.md#ir_access) |
| `res_bank` | 19.0 | Banka adı ve SWIFT kodu [`res_partner_bank`](../moduller/01-kisi-sirket-kullanici.md#res_partner_bank) içinde |
| `hr_leave_type` | 19.0 | [`hr_work_entry_type`](../moduller/15-izin-yoklama.md#hr_work_entry_type) |
| `hr_contract_type` | 19.0 | [`hr_employee_type`](../moduller/14-calisan.md#hr_employee_type) |
| `hr_attendance_overtime_rule`, `hr_attendance_overtime_line` | 19.0 | [`hr_time_rule`](../moduller/15-izin-yoklama.md#hr_time_rule) |
| `hr_work_entry` | 19.0 | Community'de karşılığı yok |
| `stock_scrap` | 19.0 | [`stock_move`](../moduller/09-stok.md#stock_move), `is_scrap` alanı |
| `account_group` | 19.0 | [`account_account`](../moduller/02-muhasebe.md#account_account), `parent_id` alanı |
| `product_template_attribute_exclusion` | 19.0 | `product_template_attribute_excluded_value_ids_rel` ilişki tablosu |
| `website_base_unit` | 19.0 | [`product_base_unit`](../moduller/08-urun.md#product_base_unit) |
| `hr_contract` | 18.0 | [`hr_version`](../moduller/14-calisan.md#hr_version) |
| `hr_candidate` | 18.0 | [`hr_applicant`](../moduller/16-ise-alim-yetkinlik.md#hr_applicant) |
| `hr_expense_sheet` | 18.0 | [`hr_expense`](../moduller/14-calisan.md#hr_expense) tek başına onaylanır |
| `stock_valuation_layer` | 18.0 | Değer [`stock_move`](../moduller/09-stok.md#stock_move) içinde (`value`), elle düzeltmeler [`product_value`](../moduller/08-urun.md#product_value) |
| `stock_quant_package` | 18.0 | [`stock_package`](../moduller/09-stok.md#stock_package) |
| `product_packaging` | 18.0 | Ambalajlar ölçü birimi oldu: [`uom_uom`](../moduller/08-urun.md#uom_uom), barkodları [`product_uom`](../moduller/08-urun.md#product_uom) |
| `uom_category` | 18.0 | [`uom_uom`](../moduller/08-urun.md#uom_uom), `relative_uom_id` alanı |
| `procurement_group` | 18.0 | [`stock_reference`](../moduller/09-stok.md#stock_reference) ve [`mrp_production_group`](../moduller/10-uretim.md#mrp_production_group) |
| `sale_order_option` | 18.0 | [`sale_order_line`](../moduller/05-satis.md#sale_order_line), `is_optional` alanı |
| `account_fiscal_position_tax` | 18.0 | [`account_fiscal_position_account_tax_rel`](../moduller/25-iliski-tablolari.md#account_fiscal_position_account_tax_rel) ve `account_tax_alternatives` |
| `res_partner_title` | 18.0 | Karşılığı yok |
| `bus_presence` | 18.0 | [`mail_presence`](../moduller/21-mesajlasma.md#mail_presence) |
| `sale_order_template_option` | 18.0 | [`sale_order_template_line`](../moduller/05-satis.md#sale_order_template_line), `is_optional` alanı |
| `membership_membership_line` | 18.0 | Üyelik satırı kalktı; düzeyler [`res_partner_grade`](../moduller/01-kisi-sirket-kullanici.md#res_partner_grade) tablosunda |
| `im_livechat_conversation_tag` | 19.0 | Karşılığı yok |

## Adı veya yeri değişen sütunlar

| Tablo | Eski | Yeni | Değiştiği sürüm |
|---|---|---|---|
| `res_partner_bank` | `acc_number`, `acc_holder_name` | `account_number`, `holder_name` | 20.0 |
| `res_partner_bank` | `sanitized_acc_number` | `sanitized_account_number` | 20.0 |
| `stock_move` | `product_uom` | `uom_id` | 20.0 |
| `stock_move_line` | `product_uom_id` | `uom_id` | 20.0 |
| `mrp_production`, `mrp_bom`, `mrp_bom_line` | `product_uom_id` | `uom_id` | 20.0 |
| `repair_order` | `product_uom` | `uom_id` | 20.0 |
| `purchase_order_line` | `product_uom` | `product_uom_id` (19.0), `uom_id` (20.0) | 19.0 ve 20.0 |
| `sale_order_line` | `product_uom` | `product_uom_id` | 19.0 |
| `product_template` | `expense_policy` | `reinvoice_policy` | 20.0 |
| `product_template` | `hs_code`, `country_of_origin` | `product_product` tablosuna taşındı | 20.0 |
| `account_move` | `checked` | `review_state` | 20.0 |
| `account_move_line` | `deductible_amount` | `deductible_percentage` | 20.0 |
| `hr_leave`, `hr_leave_allocation` | `holiday_status_id` | `work_entry_type_id` | 20.0 |
| `hr_employee` | `department_id`, `job_id`, `resource_calendar_id`, `identification_id`, `marital` | `hr_version` tablosuna taşındı | 19.0 |
| `pos_order_line` | `coupon_id` | `card_id` | 20.0 |
| `purchase_order` | `state = 'done'` | `locked = true` | 19.0 |

## Kalkan sütunlar

| Tablo | Sütun | Son sürüm | Not |
|---|---|---|---|
| `stock_move` | `name` | 18.0 | Belge numarası için `reference` |
| `uom_uom` | `category_id`, `uom_type`, `rounding` | 18.0 | `factor` alanının anlamı da tersine döndü |
| `res_partner` | `mobile`, `title` | 18.0 | |
| `res_partner` | `company_registry` | 19.0 | 20.0'da `additional_identifiers` alanı geldi |
| `loyalty_card` | `points` | 19.0 | [`loyalty_history`](../moduller/19-sadakat.md#loyalty_history) toplanır |
| `pos_session` | `move_id`, `cash_register_balance_start`, `cash_register_balance_end_real` | 19.0 | Fişler `account_move.pos_session_sales_id` ile bağlanır |
| `maintenance_request` | `user_id`, `request_date` | 19.0 | Teknisyenler [`maintenance_request_res_users_rel`](../moduller/25-iliski-tablolari.md#maintenance_request_res_users_rel) tablosunda |
| `hr_attendance` | `overtime_hours`, `expected_hours` | 19.0 | |
| `product_category` | `complete_name` | 19.0 | `parent_path` ile hesaplanır |
| `account_account` | `deprecated` | 18.0 | 19.0'da `active` geldi |

## Tipi değişen sütunlar

| Tablo ve sütun | Eski tip | Yeni tip | Değiştiği sürüm |
|---|---|---|---|
| `product_category.name` | varchar | jsonb (çevrilebilir) | 20.0 |
| `product_template.sale_delay` | integer | jsonb (şirkete göre) | 20.0 |
| `account_move_line.name` | varchar | text | 20.0 |
| `account_tax.invoice_legal_notes` | text | jsonb (çevrilebilir) | 19.0 |

## Kasa satışlarının muhasebesi

19.0 ve öncesinde kasa oturumu kapanınca `entry` türünde bir muhasebe fişi oluşurdu. 20.0'da satışlar `out_invoice`, iadeler `out_refund` türünde belge olur. Fatura tablosundan ciro çıkaran eski sorgular 20.0'da kasa satışlarını da sayar.

## 17.0 ve öncesi

Bu rehber 17.0 ve öncesini kapsamaz. En sık karşılaşılan iki fark: şirkete bağlı alanlar 17.0'a kadar `ir_property` tablosundaydı, hesap kodu `account_account.code` sütunundaydı.
