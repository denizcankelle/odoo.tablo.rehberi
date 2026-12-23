# Proje ve Görev Modülü

[← Ana sayfa](../README.md) · 12 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`project_project`](#project_project) | Projeler | 33 |
| [`project_project_stage`](#project_project_stage) | Proje aşamaları | 8 |
| [`project_task`](#project_task) | Görevler | 46 |
| [`project_task_type`](#project_task_type) | Görev aşamaları | 14 |
| [`project_task_user_rel`](#project_task_user_rel) | Görevlerin sorumluları ve kişisel aşamaları | 3 |
| [`project_task_recurrence`](#project_task_recurrence) | Görev tekrar kuralları | 4 |
| [`project_milestone`](#project_milestone) | Kilometre taşları | 8 |
| [`project_update`](#project_update) | Proje durum raporları | 12 |
| [`project_tags`](#project_tags) | Görev ve proje etiketleri | 2 |
| [`project_role`](#project_role) | Proje rolleri | 4 |
| [`project_collaborator`](#project_collaborator) | Projeye davet edilen dış kişiler | 3 |
| [`project_sale_line_employee_map`](#project_sale_line_employee_map) | Çalışan bazında faturalama fiyatları | 7 |

## project_project

Projeler

> Odoo modeli `project.project`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Proje adı [çevrilebilir] |
| `partner_id` | integer |  | Müşteri |
| `date` | date |  | Bitiş tarihi |
| `user_id` | integer |  | Proje yöneticisi |
| `account_id` | integer |  | Projenin analitik hesabı |
| `stage_id` | integer |  | Proje aşaması |
| `date_start` | date |  | Başlangıç tarihi |
| `allocated_hours` | double precision |  | Ayrılan süre [`hr_timesheet` modülü] |
| `label_tasks` | jsonb |  | Görevlerin projedeki adı [çevrilebilir] |
| `privacy_visibility` | varchar |  | Kimler görür? (followers: Ekip, invited_users: Ekip ve davet edilenler, employees: Bütün çalışanlar, portal: Çalışanlar ve portal) |
| `allow_task_dependencies` | boolean |  | Görevler birbirine bağlanabilir mi? |
| `allow_milestones` | boolean |  | Kilometre taşları kullanılsın mı? |
| `allow_recurring_tasks` | boolean |  | Tekrarlı görev olsun mu? |
| `allow_timesheets` | boolean |  | Zaman çizelgesi kullanılsın mı? [`hr_timesheet` modülü] |
| `allow_billable` | boolean |  | Faturalanabilir mi? [`sale_project` modülü] |
| `task_properties_definition` | jsonb |  | Görevlerdeki ek alanların tanımı |
| `last_update_id` | integer |  | Son durum raporu |
| `last_update_status` | varchar |  | Son durum (on_track: Yolunda, at_risk: Riskli, off_track: Gecikmeli, on_hold: Beklemede, done: Tamamlandı, to_define: Belirsiz) |
| `sale_line_id` | integer |  | Satış sipariş satırı [`sale_project` modülü] |
| `reinvoiced_sale_order_id` | integer |  | Masrafların yansıtıldığı sipariş [`sale_project` modülü] |
| `timesheet_product_id` | integer |  | Zaman çizelgesi faturalanırken kullanılan ürün [`sale_timesheet` modülü] |
| `lead_id` | integer |  | Kaynak satış fırsatı [`crm_sale_project` modülü] |
| `billing_type` | varchar |  | Faturalama (not_billable: Faturalanmaz, manually: Elle faturalanır) [`sale_timesheet` modülü] |
| `alias_id` | integer |  | Bağlı e-posta takma adı |
| `description` | text |  | Açıklama |
| `date_last_stage_update` | timestamp |  | Aşamanın son değiştiği zaman |
| `is_template` | boolean |  | Şablon mu? |
| `duration_tracking` | jsonb |  | Her aşamada geçen süre |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `privacy_visibility`, `last_update_status`, `billing_type`, `alias_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `account_id` | [`account_analytic_account`](03-analitik.md#account_analytic_account) | `account_analytic_account.id` alanına eşit |
| `stage_id` | [`project_project_stage`](#project_project_stage) | `project_project_stage.id` alanına eşit |
| `last_update_id` | [`project_update`](#project_update) | `project_update.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `reinvoiced_sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `timesheet_product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`project_favorite_user_rel`](25-iliski-tablolari.md#project_favorite_user_rel) (`project_id`, `user_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`project_task_type_rel`](25-iliski-tablolari.md#project_task_type_rel) (`project_id`, `type_id` → [`project_task_type`](#project_task_type)); [`project_allowed_internal_users_rel`](25-iliski-tablolari.md#project_allowed_internal_users_rel) (`project_project_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`project_project_project_tags_rel`](25-iliski-tablolari.md#project_project_project_tags_rel) (`project_project_id`, `project_tags_id` → [`project_tags`](#project_tags))

## project_project_stage

Proje aşamaları

> Odoo modeli `project.project.stage`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `mail_template_id` | integer |  | E-posta şablonu |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `rotting_threshold_days` | integer |  | Kaydın bekliyor sayılması için gereken gün |
| `sms_template_id` | integer |  | SMS şablonu [`project_sms` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## project_task

Görevler

> Odoo modeli `project.task`, `project` modülüyle gelir.

> Görevin sorumluları tek alanda değil `project_task_user_rel` tablosundadır. Kapalı görevlerin `state` değeri `1_done` veya `1_canceled` olur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Görev adı |
| `partner_id` | integer |  | Müşteri |
| `state` | varchar |  | Durum (01_in_progress: Sürüyor, 02_changes_requested: Değişiklik istendi, 03_approved: Onaylandı, 04_waiting_normal: Başka görevi bekliyor, 1_done: Tamamlandı, 1_canceled: İptal) |
| `description` | text |  | Açıklama |
| `project_id` | integer |  | Proje; boşsa kişisel görev |
| `stage_id` | integer |  | Kanban aşaması |
| `parent_id` | integer |  | Üst görev |
| `priority` | varchar |  | Öncelik (0: Düşük, 1: Orta, 2: Yüksek, 3: Acil) |
| `date_assign` | timestamp |  | Atandığı zaman |
| `date_end` | timestamp |  | Bitiş zamanı |
| `date_deadline` | timestamp |  | Son tarih |
| `display_in_project` | boolean |  | Projede ayrı gösterilsin mi? |
| `task_properties` | jsonb |  | Ek alanların değerleri |
| `allocated_hours` | double precision |  | Ayrılan süre (saat) |
| `working_hours_open` | numeric |  | Atanana kadar geçen çalışma saati |
| `working_hours_close` | numeric |  | Kapanana kadar geçen çalışma saati |
| `working_days_open` | double precision |  | Atanana kadar geçen iş günü |
| `working_days_close` | double precision |  | Kapanana kadar geçen iş günü |
| `milestone_id` | integer |  | Kilometre taşı |
| `recurring_task` | boolean |  | Tekrarlı mı? |
| `effective_hours` | double precision |  | Harcanan süre (saat) [`hr_timesheet` modülü] |
| `subtask_effective_hours` | double precision |  | Alt görevlerde harcanan süre [`hr_timesheet` modülü] |
| `total_hours_spent` | double precision |  | Alt görevlerle birlikte harcanan süre [`hr_timesheet` modülü] |
| `overtime` | double precision |  | Ayrılan süreyi aşan kısım [`hr_timesheet` modülü] |
| `sale_line_id` | integer |  | Satış sipariş satırı [`sale_project` modülü] |
| `displayed_image_id` | integer |  | Kapak görseli |
| `html_field_history` | jsonb |  | Açıklamanın önceki sürümleri |
| `has_template_ancestor` | boolean |  | Bir şablon görevin altında mı? |
| `partner_company_name` | varchar |  | Web formunda yazılan şirket adı [`website_project` modülü] |
| `date_last_stage_update` | timestamp |  | Aşamanın son değiştiği zaman |
| `partner_phone` | varchar |  | Kişinin telefonu |
| `email_from` | varchar |  | Gönderen e-posta adresi |
| `recurrence_id` | integer |  | Tekrar kuralı |
| `display_name` | varchar |  | Görünen ad |
| `is_template` | boolean |  | Şablon mu? |
| `remaining_hours` | double precision |  | Kalan süre (saat) [`hr_timesheet` modülü] |
| `progress` | double precision |  | İlerleme (yüzde) [`hr_timesheet` modülü] |
| `partner_name` | varchar |  | Kişinin adı [`website_project` modülü] |
| `sale_order_id` | integer |  | Satış siparişi [`sale_project` modülü] |
| `duration_tracking` | jsonb |  | Her aşamada geçen süre |
| `rating_last_value` | double precision |  | Son alınan puan |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `state`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `project_id` | [`project_project`](#project_project) | `project_project.id` alanına eşit |
| `stage_id` | [`project_task_type`](#project_task_type) | `project_task_type.id` alanına eşit |
| `parent_id` | [`project_task`](#project_task) | `project_task.id` alanına eşit |
| `milestone_id` | [`project_milestone`](#project_milestone) | `project_milestone.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `displayed_image_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `recurrence_id` | [`project_task_recurrence`](#project_task_recurrence) | `project_task_recurrence.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`project_tags_project_task_rel`](25-iliski-tablolari.md#project_tags_project_task_rel) (`project_task_id`, `project_tags_id` → [`project_tags`](#project_tags)); [`project_role_project_task_rel`](25-iliski-tablolari.md#project_role_project_task_rel) (`project_task_id`, `project_role_id` → [`project_role`](#project_role)); [`task_dependencies_rel`](25-iliski-tablolari.md#task_dependencies_rel) (`task_id`, `depends_on_id` → [`project_task`](#project_task))

## project_task_type

Görev aşamaları

> Odoo modeli `project.task.type`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `user_id` | integer |  | Kişisel aşamanın sahibi; proje aşamalarında boş |
| `rating_active` | boolean |  | Müşteriden puan istensin mi? |
| `rating_template_id` | integer |  | Puan isteme e-postası |
| `auto_validation_state` | boolean |  | Puana göre durum değişsin mi? |
| `rating_request_deadline` | timestamp |  | Sonraki puan isteme zamanı |
| `rating_status` | varchar |  | Puan isteme zamanı (stage: Bu aşamaya gelince, periodic: Belirli aralıklarla) |
| `rating_status_period` | varchar |  | Puan isteme sıklığı (daily: Günlük, weekly: Haftalık, bimonthly: Ayda iki, monthly: Aylık, quarterly: Üç aylık, yearly: Yıllık) |
| `mail_template_id` | integer |  | E-posta şablonu |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `rotting_threshold_days` | integer |  | Kaydın bekliyor sayılması için gereken gün |
| `sms_template_id` | integer |  | SMS şablonu [`project_sms` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `rating_status`, `rating_status_period`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `rating_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`project_task_type_rel`](25-iliski-tablolari.md#project_task_type_rel) (`type_id`, `project_id` → [`project_project`](#project_project))

## project_task_user_rel

Görevlerin sorumluları ve kişisel aşamaları

> Odoo modeli `project.task.stage.personal`, `project` modülüyle gelir. Tablo adı model adından farklıdır.

> Bir görevin her sorumlusu için bir satır vardır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Sorumlu kullanıcı |
| `task_id` | integer |  | Görev |
| `stage_id` | integer |  | Kullanıcının kişisel aşaması |

**Boş olamaz:** `user_id`, `task_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `task_id` | [`project_task`](#project_task) | `project_task.id` alanına eşit |
| `stage_id` | [`project_task_type`](#project_task_type) | `project_task_type.id` alanına eşit |

## project_task_recurrence

Görev tekrar kuralları

> Odoo modeli `project.task.recurrence`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `repeat_interval` | integer |  | Tekrar aralığı |
| `repeat_unit` | varchar |  | Tekrar aralığının birimi. Değerler: `day`, `week`, `month`, `year` |
| `repeat_type` | varchar |  | Tekrarın bitişi (forever: Sürekli, until: Tarihe kadar) |
| `repeat_until` | date |  | Tekrarın bittiği tarih |

## project_milestone

Kilometre taşları

> Odoo modeli `project.milestone`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `is_reached` | boolean |  | Ulaşıldı mı? |
| `reached_date` | date |  | Ulaşıldığı tarih |
| `quantity_percentage` | double precision |  | Siparişte faturalanacak oran [`sale_project` modülü] |
| `deadline` | date |  | Hedef tarih |
| `project_id` | integer |  | Proje |
| `sale_line_id` | integer |  | Satış sipariş satırı [`sale_project` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `project_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `project_id` | [`project_project`](#project_project) | `project_project.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |

## project_update

Proje durum raporları

> Odoo modeli `project.update`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `date` | date |  | Tarih |
| `user_id` | integer |  | Raporu yazan |
| `status` | varchar |  | Durum (on_track: Yolunda, at_risk: Riskli, off_track: Gecikmeli, on_hold: Beklemede, done: Tamamlandı) |
| `task_count` | integer |  | Görev sayısı |
| `closed_task_count` | integer |  | Kapanan görev sayısı |
| `allocated_time` | integer |  | Ayrılan süre [`hr_timesheet` modülü] |
| `timesheet_time` | integer |  | Harcanan süre [`hr_timesheet` modülü] |
| `progress` | integer |  | İlerleme (yüzde) |
| `description` | text |  | Açıklama |
| `project_id` | integer |  | Proje |
| `uom_id` | integer |  | Ölçü birimi [`hr_timesheet` modülü] |

**Boş olamaz:** `name`, `user_id`, `status`, `project_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `project_id` | [`project_project`](#project_project) | `project_project.id` alanına eşit |
| `uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |

## project_tags

Görev ve proje etiketleri

> Odoo modeli `project.tags`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`project_tags_project_task_rel`](25-iliski-tablolari.md#project_tags_project_task_rel) (`project_tags_id`, `project_task_id` → [`project_task`](#project_task)); [`project_project_project_tags_rel`](25-iliski-tablolari.md#project_project_project_tags_rel) (`project_tags_id`, `project_project_id` → [`project_project`](#project_project))

## project_role

Proje rolleri

> Odoo modeli `project.role`, `project` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`project_role_res_users_rel`](25-iliski-tablolari.md#project_role_res_users_rel) (`project_role_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## project_collaborator

Projeye davet edilen dış kişiler

> Odoo modeli `project.collaborator`, `project` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `access_mode` | varchar |  | Erişim (view: Görür, edit: Düzenler, advanced_edit: Gelişmiş düzenler) |
| `project_id` | integer |  | Proje |

**Boş olamaz:** `partner_id`, `access_mode`, `project_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `project_id` | [`project_project`](#project_project) | `project_project.id` alanına eşit |

## project_sale_line_employee_map

Çalışan bazında faturalama fiyatları

> Odoo modeli `project.sale.line.employee.map`, `sale_timesheet` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `sale_line_id` | integer |  | Satış sipariş satırı |
| `price_unit` | double precision |  | Saat ücreti |
| `cost` | numeric |  | Çalışanın saat maliyeti |
| `is_cost_changed` | boolean |  | Maliyet elle mi değiştirildi? |
| `project_id` | integer |  | Proje |
| `currency_id` | integer |  | Para birimi |

**Boş olamaz:** `employee_id`, `project_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `sale_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `project_id` | [`project_project`](#project_project) | `project_project.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
