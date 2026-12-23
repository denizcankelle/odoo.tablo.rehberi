# Analitik Muhasebe Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`account_analytic_account`](#account_analytic_account) | Analitik hesaplar (masraf merkezi, proje) | 7 |
| [`account_analytic_line`](#account_analytic_line) | Analitik kayıtlar ve zaman çizelgeleri | 32 |
| [`account_analytic_plan`](#account_analytic_plan) | Analitik planlar | 8 |
| [`account_analytic_applicability`](#account_analytic_applicability) | Analitik planların uygulanma kuralları | 6 |
| [`account_analytic_distribution_model`](#account_analytic_distribution_model) | Analitik dağılımı kendiliğinden dolduran kurallar | 8 |
| [`account_analytic_line_calendar_employee`](#account_analytic_line_calendar_employee) | Zaman çizelgesi takviminde izlenen çalışanlar | 4 |

## account_analytic_account

Analitik hesaplar (masraf merkezi, proje)

> Odoo modeli `account.analytic.account`, `analytic` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Referans kodu |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `plan_id` | integer |  | Analitik plan |
| `root_plan_id` | integer |  | Kök plan |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `plan_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `plan_id` | [`account_analytic_plan`](#account_analytic_plan) | `account_analytic_plan.id` alanına eşit |
| `root_plan_id` | [`account_analytic_plan`](#account_analytic_plan) | `account_analytic_plan.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`account_analytic_account_mrp_production_rel`](25-iliski-tablolari.md#account_analytic_account_mrp_production_rel) (`account_analytic_account_id`, `mrp_production_id` → [`mrp_production`](10-uretim.md#mrp_production)); [`account_analytic_account_mrp_bom_rel`](25-iliski-tablolari.md#account_analytic_account_mrp_bom_rel) (`account_analytic_account_id`, `mrp_bom_id` → [`mrp_bom`](10-uretim.md#mrp_bom)); [`account_analytic_account_mrp_workcenter_rel`](25-iliski-tablolari.md#account_analytic_account_mrp_workcenter_rel) (`account_analytic_account_id`, `mrp_workcenter_id` → [`mrp_workcenter`](10-uretim.md#mrp_workcenter))

## account_analytic_line

Analitik kayıtlar ve zaman çizelgeleri

> Odoo modeli `account.analytic.line`, `analytic` modülüyle gelir.

> `project_id` dolu olan satırlar zaman çizelgesidir; süre `unit_amount` alanındadır ve şirketin birimine göre saat veya gün olabilir. Maliyetler eksi, gelirler artıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Açıklama |
| `code` | varchar | 8 | Kod [`account` modülü] |
| `order_id` | integer |  | Satış siparişi [`sale` modülü] |
| `product_id` | integer |  | Ürün varyantı [`account` modülü] |
| `partner_id` | integer |  | Cari kart |
| `employee_id` | integer |  | Çalışan [`hr_timesheet` modülü] |
| `date` | date |  | Tarih |
| `user_id` | integer |  | Kullanıcı |
| `amount` | numeric |  | Tutar (şirket para birimi); maliyet eksi, gelir artı |
| `unit_amount` | double precision |  | Miktar; zaman çizelgesinde süre |
| `account_id` | integer |  | Proje planındaki analitik hesap |
| `category` | varchar |  | Kaynağı. Değerler: `other`, `invoice`, `vendor_bill`, `manufacturing_order`, `picking_entry`, `expense` |
| `general_account_id` | integer |  | Muhasebe hesabı [`account` modülü] |
| `move_line_id` | integer |  | Kaynak muhasebe kalemi [`account` modülü] |
| `parent_task_id` | integer |  | Üst görev [`hr_timesheet` modülü] |
| `reinvoice_move_id` | integer |  | Yansıtıldığı fatura [`sale` modülü] |
| `so_line` | integer |  | Satış sipariş satırı [`sale` modülü] |
| `global_leave_id` | integer |  | Genel tatil kaydı [`project_timesheet_holidays` modülü] |
| `billable_type` | varchar |  | Faturalanma türü [`sale_project` modülü] |
| `category_report` | varchar |  | Rapor türü (revenues: Gelir, costs: Maliyet) [`sale_project` modülü] |
| `is_so_line_edited` | boolean |  | Sipariş satırı elle mi değiştirildi? [`sale_timesheet` modülü] |
| `product_uom_id` | integer |  | Ölçü birimi |
| `currency_id` | integer |  | Para birimi |
| `journal_id` | integer |  | Yevmiye (muhasebe günlüğü) [`account` modülü] |
| `ref` | varchar |  | Referans [`account` modülü] |
| `task_id` | integer |  | Görev [`hr_timesheet` modülü] |
| `project_id` | integer |  | Proje [`hr_timesheet` modülü] |
| `department_id` | integer |  | Departman [`hr_timesheet` modülü] |
| `manager_id` | integer |  | Yönetici [`hr_timesheet` modülü] |
| `holiday_id` | integer |  | İzin kaydı [`project_timesheet_holidays` modülü] |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra [`hr_timesheet` modülü] |

**Boş olamaz:** `date`, `amount`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `account_id` | [`account_analytic_account`](#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `general_account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `move_line_id` | [`account_move_line`](02-muhasebe.md#account_move_line) | `account_move_line.id` alanına eşit |
| `parent_task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `reinvoice_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `so_line` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `global_leave_id` | [`resource_calendar_leaves`](14-calisan.md#resource_calendar_leaves) | `resource_calendar_leaves.id` alanına eşit |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `journal_id` | [`account_journal`](02-muhasebe.md#account_journal) | `account_journal.id` alanına eşit |
| `task_id` | [`project_task`](13-proje.md#project_task) | `project_task.id` alanına eşit |
| `project_id` | [`project_project`](13-proje.md#project_project) | `project_project.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `manager_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `holiday_id` | [`hr_leave`](15-izin-yoklama.md#hr_leave) | `hr_leave.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_analytic_plan

Analitik planlar

> Odoo modeli `account.analytic.plan`, `analytic` modülüyle gelir.

> Proje planı dışındaki her kök plan için `account_analytic_line` tablosuna `x_plan5_id` gibi bir sütun eklenir; sayı planın numarasıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `default_applicability` | jsonb |  | Varsayılan uygulanma (optional: İsteğe bağlı, mandatory: Zorunlu, unavailable: Kullanılamaz) [şirkete göre] |
| `description` | text |  | Açıklama |
| `parent_id` | integer |  | Üst kayıt |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `complete_name` | varchar |  | Üst kayıtlarla birlikte tam ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`account_analytic_plan`](#account_analytic_plan) | `account_analytic_plan.id` alanına eşit |

## account_analytic_applicability

Analitik planların uygulanma kuralları

> Odoo modeli `account.analytic.applicability`, `analytic` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `analytic_plan_id` | integer |  | Analitik plan |
| `business_domain` | varchar |  | Belge alanı (invoice: Satış faturası, bill: Alış faturası, expense: Masraf, timesheet: Zaman çizelgesi, purchase_order: Satınalma, sale_order: Satış, manufacturing_order: Üretim, stock_picking: Transfer, general: Diğer) |
| `applicability` | varchar |  | Uygulanma (optional: İsteğe bağlı, mandatory: Zorunlu, unavailable: Kullanılamaz) |
| `account_prefix` | varchar |  | Kuralın geçerli olduğu hesap kodu ön eki [`account` modülü] |
| `product_categ_id` | integer |  | Ürün kategorisi [`account` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `business_domain`, `applicability`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `analytic_plan_id` | [`account_analytic_plan`](#account_analytic_plan) | `account_analytic_plan.id` alanına eşit |
| `product_categ_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_analytic_distribution_model

Analitik dağılımı kendiliğinden dolduran kurallar

> Odoo modeli `account.analytic.distribution.model`, `analytic` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı [`account` modülü] |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `partner_category_id` | integer |  | Cari etiketi |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `account_prefix` | varchar |  | Kuralın geçerli olduğu hesap kodu ön eki [`account` modülü] |
| `product_categ_id` | integer |  | Ürün kategorisi [`account` modülü] |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `analytic_distribution`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `partner_category_id` | [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category) | `res_partner_category.id` alanına eşit |
| `product_categ_id` | [`product_category`](08-urun.md#product_category) | `product_category.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## account_analytic_line_calendar_employee

Zaman çizelgesi takviminde izlenen çalışanlar

> Odoo modeli `account.analytic.line.calendar.employee`, `hr_timesheet` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `user_id` | integer |  | Kullanıcı |
| `checked` | boolean |  | İşaretli mi? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `user_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
