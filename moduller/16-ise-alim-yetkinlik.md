# İşe Alım ve Yetkinlik Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`hr_applicant`](#hr_applicant) | İş başvuruları | 47 |
| [`hr_applicant_category`](#hr_applicant_category) | Başvuru etiketleri | 2 |
| [`hr_applicant_refuse_reason`](#hr_applicant_refuse_reason) | Başvuru ret nedenleri | 4 |
| [`hr_recruitment_stage`](#hr_recruitment_stage) | İşe alım aşamaları | 8 |
| [`hr_recruitment_source`](#hr_recruitment_source) | İşe alım kaynakları | 5 |
| [`hr_recruitment_degree`](#hr_recruitment_degree) | Öğrenim düzeyleri | 3 |
| [`hr_talent_pool`](#hr_talent_pool) | Yetenek havuzları | 6 |
| [`hr_job_platform`](#hr_job_platform) | İş ilanı siteleri | 3 |
| [`hr_applicant_skill`](#hr_applicant_skill) | Adayların yetkinlikleri | 7 |
| [`hr_employee_skill`](#hr_employee_skill) | Çalışanların yetkinlikleri | 7 |
| [`hr_job_skill`](#hr_job_skill) | İş pozisyonunun istediği yetkinlikler | 7 |
| [`hr_skill`](#hr_skill) | Yetkinlikler | 3 |
| [`hr_skill_level`](#hr_skill_level) | Yetkinlik düzeyleri | 4 |
| [`hr_skill_type`](#hr_skill_type) | Yetkinlik türleri | 6 |
| [`hr_resume_line`](#hr_resume_line) | Özgeçmiş satırları (deneyim, eğitim) | 15 |
| [`hr_resume_line_type`](#hr_resume_line_type) | Özgeçmiş satırı türleri | 4 |

## hr_applicant

İş başvuruları

> Odoo modeli `hr.applicant`, `hr_recruitment` modülüyle gelir.

> Aday için ayrı tablo yoktur; 18.0'daki `hr_candidate` 19.0'da kalktı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Adayın iletişim kaydı |
| `employee_id` | integer |  | İşe alınınca açılan çalışan kartı |
| `partner_name` | varchar |  | Adayın adı |
| `email_from` | varchar | 128 | Adayın e-postası |
| `partner_phone` | varchar | 32 | Adayın telefonu |
| `stage_id` | integer |  | İşe alım aşaması |
| `last_stage_id` | integer |  | Önceki aşama |
| `type_id` | integer |  | Öğrenim düzeyi |
| `availability` | date |  | İşe başlayabileceği tarih |
| `salary_expected` | numeric |  | İstediği ücret |
| `salary_proposed` | numeric |  | Önerilen ücret |
| `refuse_reason_id` | integer |  | Ret nedeni |
| `refuse_date` | timestamp |  | Ret zamanı |
| `delay_close` | double precision |  | Kapanana kadar geçen gün |
| `priority` | varchar |  | Değerlendirme (yıldız). Değerler: `0`, `1`, `2`, `3` |
| `linkedin_profile` | varchar |  | LinkedIn adresi |
| `applicant_notes` | text |  | Notlar |
| `pool_applicant_id` | integer |  | Yetenek havuzundaki kaydı |
| `matching_score` | integer |  | Pozisyona uygunluk puanı [`hr_recruitment_skills` modülü] |
| `probability` | double precision |  | İşe alınma olasılığı (yüzde) |
| `kanban_state` | varchar |  | Durum (normal: Sürüyor, done: Hazır, waiting: Bekliyor, blocked: Engelli) |
| `partner_phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon |
| `salary_proposed_extra` | varchar |  | Önerilen yan haklar |
| `salary_expected_extra` | varchar |  | İstenen yan haklar |
| `schedule_pay` | varchar |  | Ücretin dönemi (hourly: Saatlik, daily: Günlük, weekly: Haftalık, biweekly: İki haftalık, monthly: Aylık, yearly: Yıllık) |
| `applicant_properties` | jsonb |  | Ek alanların değerleri |
| `degree_score` | integer |  | Öğrenim puanı [`hr_recruitment_skills` modülü] |
| `skills_score` | integer |  | Yetkinlik puanı [`hr_recruitment_skills` modülü] |
| `phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi |
| `recruiter_id` | integer |  | İşe alım sorumlusu |
| `date_closed` | timestamp |  | Kapanış zamanı |
| `date_open` | timestamp |  | Sorumluya atandığı zaman |
| `date_last_stage_update` | timestamp |  | Aşamanın son değiştiği zaman |
| `job_id` | integer |  | İş pozisyonu |
| `department_id` | integer |  | Departman |
| `duration_tracking` | jsonb |  | Her aşamada geçen süre |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `utm_reference` | varchar |  | Pazarlama kaynağı olan kayıt (model,numara) |
| `message_bounce` | integer |  | Geri dönen e-posta sayısı |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `kanban_state`, `schedule_pay`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `stage_id` | [`hr_recruitment_stage`](#hr_recruitment_stage) | `hr_recruitment_stage.id` alanına eşit |
| `last_stage_id` | [`hr_recruitment_stage`](#hr_recruitment_stage) | `hr_recruitment_stage.id` alanına eşit |
| `type_id` | [`hr_recruitment_degree`](#hr_recruitment_degree) | `hr_recruitment_degree.id` alanına eşit |
| `refuse_reason_id` | [`hr_applicant_refuse_reason`](#hr_applicant_refuse_reason) | `hr_applicant_refuse_reason.id` alanına eşit |
| `pool_applicant_id` | [`hr_applicant`](#hr_applicant) | `hr_applicant.id` alanına eşit |
| `recruiter_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_applicant_hr_applicant_category_rel`](25-iliski-tablolari.md#hr_applicant_hr_applicant_category_rel) (`hr_applicant_id`, `hr_applicant_category_id` → [`hr_applicant_category`](#hr_applicant_category)); [`hr_applicant_res_users_interviewers_rel`](25-iliski-tablolari.md#hr_applicant_res_users_interviewers_rel) (`hr_applicant_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`hr_applicant_hr_talent_pool_rel`](25-iliski-tablolari.md#hr_applicant_hr_talent_pool_rel) (`hr_applicant_id`, `hr_talent_pool_id` → [`hr_talent_pool`](#hr_talent_pool)); [`hr_applicant_hr_skill_rel`](25-iliski-tablolari.md#hr_applicant_hr_skill_rel) (`hr_applicant_id`, `hr_skill_id` → [`hr_skill`](#hr_skill))

## hr_applicant_category

Başvuru etiketleri

> Odoo modeli `hr.applicant.category`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## hr_applicant_refuse_reason

Başvuru ret nedenleri

> Odoo modeli `hr.applicant.refuse.reason`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `template_id` | integer |  | E-posta şablonu |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |

## hr_recruitment_stage

İşe alım aşamaları

> Odoo modeli `hr.recruitment.stage`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `hired_stage` | boolean |  | İşe alındı aşaması mı? |
| `requirements` | text |  | Gereklilikler |
| `template_id` | integer |  | E-posta şablonu |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `rotting_threshold_days` | integer |  | Kaydın bekliyor sayılması için gereken gün |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_job_hr_recruitment_stage_rel`](25-iliski-tablolari.md#hr_job_hr_recruitment_stage_rel) (`hr_recruitment_stage_id`, `hr_job_id` → [`hr_job`](14-calisan.md#hr_job))

## hr_recruitment_source

İşe alım kaynakları

> Odoo modeli `hr.recruitment.source`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `job_id` | integer |  | İş pozisyonu |
| `alias_id` | integer |  | Bağlı e-posta takma adı |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |

**Boş olamaz:** `source_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |

## hr_recruitment_degree

Öğrenim düzeyleri

> Odoo modeli `hr.recruitment.degree`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `score` | double precision |  | Puan |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `score`

## hr_talent_pool

Yetenek havuzları

> Odoo modeli `hr.talent.pool`, `hr_recruitment` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `pool_manager` | integer |  | Havuz sorumlusu |
| `description` | text |  | Açıklama |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pool_manager` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_applicant_hr_talent_pool_rel`](25-iliski-tablolari.md#hr_applicant_hr_talent_pool_rel) (`hr_talent_pool_id`, `hr_applicant_id` → [`hr_applicant`](#hr_applicant)); [`hr_applicant_category_hr_talent_pool_rel`](25-iliski-tablolari.md#hr_applicant_category_hr_talent_pool_rel) (`hr_talent_pool_id`, `hr_applicant_category_id` → [`hr_applicant_category`](#hr_applicant_category))

## hr_job_platform

İş ilanı siteleri

> Odoo modeli `hr.job.platform`, `hr_recruitment` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `regex` | varchar |  | Aday adını bulan düzenli ifade |
| `email` | varchar |  | E-posta adresi |

**Boş olamaz:** `name`, `email`

## hr_applicant_skill

Adayların yetkinlikleri

> Odoo modeli `hr.applicant.skill`, `hr_recruitment_skills` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `skill_id` | integer |  | Yetkinlik |
| `skill_level_id` | integer |  | Yetkinlik düzeyi |
| `skill_type_id` | integer |  | Yetkinlik türü |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_to` | date |  | Geçerlilik bitişi |
| `display_warning_message` | boolean |  | Uyarı gösterilsin mi? |
| `applicant_id` | integer |  | Aday |

**Boş olamaz:** `skill_id`, `skill_level_id`, `skill_type_id`, `applicant_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `skill_id` | [`hr_skill`](#hr_skill) | `hr_skill.id` alanına eşit |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | `hr_skill_level.id` alanına eşit |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | `hr_skill_type.id` alanına eşit |
| `applicant_id` | [`hr_applicant`](#hr_applicant) | `hr_applicant.id` alanına eşit |

## hr_employee_skill

Çalışanların yetkinlikleri

> Odoo modeli `hr.employee.skill`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `skill_id` | integer |  | Yetkinlik |
| `skill_level_id` | integer |  | Yetkinlik düzeyi |
| `skill_type_id` | integer |  | Yetkinlik türü |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_to` | date |  | Geçerlilik bitişi |
| `display_warning_message` | boolean |  | Uyarı gösterilsin mi? |

**Boş olamaz:** `employee_id`, `skill_id`, `skill_level_id`, `skill_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `skill_id` | [`hr_skill`](#hr_skill) | `hr_skill.id` alanına eşit |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | `hr_skill_level.id` alanına eşit |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | `hr_skill_type.id` alanına eşit |

## hr_job_skill

İş pozisyonunun istediği yetkinlikler

> Odoo modeli `hr.job.skill`, `hr_skills` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `skill_id` | integer |  | Yetkinlik |
| `skill_level_id` | integer |  | Yetkinlik düzeyi |
| `skill_type_id` | integer |  | Yetkinlik türü |
| `valid_from` | date |  | Geçerlilik başlangıcı |
| `valid_to` | date |  | Geçerlilik bitişi |
| `display_warning_message` | boolean |  | Uyarı gösterilsin mi? |
| `job_id` | integer |  | İş pozisyonu |

**Boş olamaz:** `skill_id`, `skill_level_id`, `skill_type_id`, `job_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `skill_id` | [`hr_skill`](#hr_skill) | `hr_skill.id` alanına eşit |
| `skill_level_id` | [`hr_skill_level`](#hr_skill_level) | `hr_skill_level.id` alanına eşit |
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | `hr_skill_type.id` alanına eşit |
| `job_id` | [`hr_job`](14-calisan.md#hr_job) | `hr_job.id` alanına eşit |

## hr_skill

Yetkinlikler

> Odoo modeli `hr.skill`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `skill_type_id` | integer |  | Yetkinlik türü |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `skill_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | `hr_skill_type.id` alanına eşit |

## hr_skill_level

Yetkinlik düzeyleri

> Odoo modeli `hr.skill.level`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `level_progress` | integer |  | Düzeyin yüzdesi |
| `default_level` | boolean |  | Varsayılan mı? |
| `skill_type_id` | integer |  | Yetkinlik türü |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `skill_type_id` | [`hr_skill_type`](#hr_skill_type) | `hr_skill_type.id` alanına eşit |

## hr_skill_type

Yetkinlik türleri

> Odoo modeli `hr.skill.type`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_certification` | boolean |  | Sertifika mı? |
| `levels_count` | integer |  | Düzey sayısı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## hr_resume_line

Özgeçmiş satırları (deneyim, eğitim)

> Odoo modeli `hr.resume.line`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `employee_id` | integer |  | Çalışan |
| `line_type_id` | integer |  | Satırın türü |
| `course_type` | varchar |  | Eğitim türü (external: Dış, onsite: Yerinde, elearning: E-öğrenme) |
| `external_url` | varchar |  | Eğitimin adresi |
| `expiration_status` | varchar |  | Sertifika durumu (expired: Bitti, expiring: Bitmek üzere, valid: Geçerli) [`hr_skills_survey` modülü] |
| `resume_line_properties` | jsonb |  | Ek alanların değerleri |
| `department_id` | integer |  | Departman [`hr_skills_survey` modülü] |
| `date_start` | date |  | Başlangıç tarihi |
| `date_end` | date |  | Bitiş tarihi |
| `duration` | integer |  | Süre |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `event_id` | integer |  | Etkinlik [`hr_skills_event` modülü] |
| `survey_id` | integer |  | Anket [`hr_skills_survey` modülü] |
| `channel_id` | integer |  | Mesajlaşma kanalı [`hr_skills_slides` modülü] |

**Boş olamaz:** `name`, `employee_id`, `course_type`, `date_start`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `line_type_id` | [`hr_resume_line_type`](#hr_resume_line_type) | `hr_resume_line_type.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |
| `channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |

## hr_resume_line_type

Özgeçmiş satırı türleri

> Odoo modeli `hr.resume.line.type`, `hr_skills` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_course` | boolean |  | Eğitim mi? |
| `resume_line_type_properties_definition` | jsonb |  | Özgeçmiş satırlarındaki ek alanların tanımı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`
