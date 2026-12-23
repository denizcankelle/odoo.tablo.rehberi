# Çalışan ve Çalışma Takvimi Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`hr_employee`](#hr_employee) | Çalışan kartları | 62 |
| [`hr_version`](#hr_version) | Çalışanın tarihe göre değişen bilgileri (sözleşme, görev, ücret) | 46 |
| [`hr_department`](#hr_department) | Departmanlar | 10 |
| [`hr_job`](#hr_job) | İş pozisyonları | 35 |
| [`hr_job_tag`](#hr_job_tag) | İş pozisyonu etiketleri | 2 |
| [`hr_employee_type`](#hr_employee_type) | Çalışan türleri | 5 |
| [`hr_employee_category`](#hr_employee_category) | Çalışan etiketleri | 2 |
| [`hr_employee_location`](#hr_employee_location) | Çalışanın gün bazında çalışma yeri | 3 |
| [`hr_employee_departure`](#hr_employee_departure) | İşten ayrılış kayıtları | 8 |
| [`hr_departure_reason`](#hr_departure_reason) | İşten ayrılma nedenleri | 4 |
| [`hr_work_location`](#hr_work_location) | Çalışma yerleri | 6 |
| [`hr_payroll_structure_type`](#hr_payroll_structure_type) | Ücret yapısı türleri | 3 |
| [`hr_expense`](#hr_expense) | Masraflar | 36 |
| [`hr_expense_product_job_position_limit`](#hr_expense_product_job_position_limit) | İş pozisyonuna göre masraf sınırları | 3 |
| [`resource_calendar`](#resource_calendar) | Çalışma takvimleri | 11 |
| [`resource_calendar_attendance`](#resource_calendar_attendance) | Çalışma takviminin gün ve saatleri | 17 |
| [`resource_calendar_leaves`](#resource_calendar_leaves) | Resmî tatiller ve takvimdeki kapalı zamanlar | 10 |
| [`resource_resource`](#resource_resource) | Kaynaklar: çalışan ve iş merkezi kayıtlarının ortak bölümü | 9 |

## hr_employee

Çalışan kartları

> Odoo modeli `hr.employee`, `hr` modülüyle gelir.

> 19.0'dan beri departman, unvan, çalışma takvimi, ücret ve sözleşme bilgileri `hr_version` tablosundadır; geçerli kayıt `current_version_id` ile bulunur. Kişisel veri içerir, erişimi sınırlayın.

> Odoo bu modelde `hr.version` alanlarını da gösterir, ama onlar bu tabloda değil, `version_id` ile bağlı `hr_version` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Çalışanın adı |
| `user_id` | integer |  | Odoo kullanıcısı |
| `resource_id` | integer |  | Kaynak kaydı (ad, takvim, kullanıcı) |
| `current_version_id` | integer |  | Bugün geçerli olan çalışan kaydı |
| `company_id` | integer |  | Şirket |
| `work_contact_id` | integer |  | İş iletişim kaydı (cari kart) |
| `legal_name` | varchar |  | Resmî ad |
| `place_of_birth` | varchar |  | Doğum yeri |
| `country_of_birth` | integer |  | Doğduğu ülke |
| `birthday_month` | varchar |  | Doğum ayı. Değerler: `0`, `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `10`, `11`, `12` |
| `salary_distribution` | jsonb |  | Maaşın banka hesaplarına dağılımı |
| `permit_no` | varchar |  | Çalışma izni numarası |
| `visa_no` | varchar |  | Vize numarası |
| `work_permit_expiration_date` | date |  | Çalışma izninin bitiş tarihi |
| `certificate` | varchar |  | Öğrenim düzeyi |
| `study_field` | varchar |  | Öğrenim alanı |
| `first_contract_date` | date |  | İlk sözleşme tarihi |
| `hourly_cost` | numeric |  | Saatlik maliyet |
| `parent_id` | integer |  | Yöneticisi |
| `coach_id` | integer |  | Danışmanı |
| `barcode` | varchar |  | Yaka kartı numarası |
| `employee_properties` | jsonb |  | Ek alanların değerleri |
| `expense_manager_id` | integer |  | Masraflarını onaylayan [`hr_expense` modülü] |
| `attendance_manager_id` | integer |  | Yoklamasını onaylayan [`hr_attendance` modülü] |
| `leave_manager_id` | integer |  | İzinlerini onaylayan [`hr_holidays` modülü] |
| `last_attendance_id` | integer |  | Son yoklama kaydı [`hr_attendance` modülü] |
| `last_check_in` | timestamp |  | Son giriş zamanı [`hr_attendance` modülü] |
| `last_check_out` | timestamp |  | Son çıkış zamanı [`hr_attendance` modülü] |
| `work_permit_scheduled_activity` | boolean |  | Çalışma izni bitişi için aktivite açıldı mı? |
| `id_card_name` | varchar |  | Kimlik kartı dosyasının adı |
| `driving_license_name` | varchar |  | Ehliyet dosyasının adı |
| `today_location_name` | varchar |  | Bugünkü çalışma yeri |
| `email_sent` | boolean |  | Bugün yeterli e-posta gönderdi mi? [`hr_presence` modülü] |
| `ip_connected` | boolean |  | İş yeri IP adresinden bağlandı mı? [`hr_presence` modülü] |
| `manually_set_present` | boolean |  | Elle burada olarak işaretlendi mi? [`hr_presence` modülü] |
| `manually_set_presence` | boolean |  | Varlık durumu elle mi girildi? [`hr_presence` modülü] |
| `phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon |
| `contract_template_id` | integer |  | Sözleşme şablonu |
| `work_phone` | varchar |  | İş telefonu |
| `mobile_phone` | varchar |  | İş cep telefonu |
| `work_email` | varchar |  | İş e-postası |
| `private_phone` | varchar |  | Kişisel telefon |
| `private_email` | varchar |  | Kişisel e-posta |
| `lang` | varchar |  | Dil |
| `birthday` | date |  | Doğum tarihi |
| `birthday_public_display` | boolean |  | Doğum günü çalışanlara gösterilsin mi? |
| `visa_expire` | date |  | Vize bitiş tarihi |
| `emergency_contact` | varchar |  | Acil durumda aranacak kişi |
| `emergency_phone` | varchar |  | Acil durum telefonu |
| `additional_note` | text |  | Ek not |
| `pin` | varchar |  | Çalışanın PIN kodu (rapora almayın) |
| `monday_location_id` | integer |  | Pazartesi günü çalıştığı yer |
| `tuesday_location_id` | integer |  | Salı günü çalıştığı yer |
| `wednesday_location_id` | integer |  | Çarşamba günü çalıştığı yer |
| `thursday_location_id` | integer |  | Perşembe günü çalıştığı yer |
| `friday_location_id` | integer |  | Cuma günü çalıştığı yer |
| `saturday_location_id` | integer |  | Cumartesi günü çalıştığı yer |
| `sunday_location_id` | integer |  | Pazar günü çalıştığı yer |
| `external_code` | varchar |  | Dış sistemdeki kodu [`hr_work_entry` modülü] |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `resource_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `resource_id` | [`resource_resource`](#resource_resource) | `resource_resource.id` alanına eşit |
| `current_version_id` | [`hr_version`](#hr_version) | `hr_version.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `work_contact_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `country_of_birth` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `parent_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `coach_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `expense_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `attendance_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `leave_manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `last_attendance_id` | [`hr_attendance`](15-izin-yoklama.md#hr_attendance) | `hr_attendance.id` alanına eşit |
| `contract_template_id` | [`hr_version`](#hr_version) | `hr_version.id` alanına eşit |
| `monday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `tuesday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `wednesday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `thursday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `friday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `saturday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `sunday_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`employee_bank_account_rel`](25-iliski-tablolari.md#employee_bank_account_rel) (`employee_id`, `bank_account_id` → [`res_partner_bank`](01-kisi-sirket-kullanici.md#res_partner_bank)); [`employee_category_rel`](25-iliski-tablolari.md#employee_category_rel) (`employee_id`, `category_id` → [`hr_employee_category`](#hr_employee_category)); [`hr_employee_hr_skill_rel`](25-iliski-tablolari.md#hr_employee_hr_skill_rel) (`hr_employee_id`, `hr_skill_id` → [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill))

## hr_version

Çalışanın tarihe göre değişen bilgileri (sözleşme, görev, ücret)

> Odoo modeli `hr.version`, `hr` modülüyle gelir.

> 19.0'da geldi, `hr_contract` tablosunun yerini aldı. Bir çalışanın birden çok satırı olabilir; belli bir tarih için `date_version` o tarihten küçük veya eşit olan en son satırı alın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kayıt adı |
| `employee_id` | integer |  | Çalışan; sözleşme şablonlarında boş |
| `date_version` | date |  | Bilgilerin geçerli olduğu tarih |
| `last_modified_uid` | integer |  | Son değiştiren |
| `last_modified_date` | timestamp |  | Son değişiklik zamanı |
| `identification_id` | varchar |  | Kimlik numarası |
| `passport_id` | varchar |  | Pasaport numarası |
| `passport_expiration_date` | date |  | Pasaport bitiş tarihi |
| `sex` | varchar |  | Cinsiyet (male: Erkek, female: Kadın) |
| `marital` | varchar |  | Medeni durum |
| `spouse_complete_name` | varchar |  | Eşinin adı |
| `spouse_birthdate` | date |  | Eşinin doğum tarihi |
| `children` | integer |  | Çocuk sayısı |
| `country_id` | integer |  | Uyruğu |
| `distance_home_work` | integer |  | Ev ile iş arası uzaklık |
| `distance_home_work_unit` | varchar |  | Uzaklığın birimi (kilometers: km, miles: mil) |
| `department_id` | integer |  | Departman |
| `job_id` | integer |  | İş pozisyonu |
| `job_title` | varchar |  | Unvan |
| `address_id` | integer |  | İş yeri adresi |
| `departure_id` | integer |  | İşten ayrılış kaydı |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `contract_date_start` | date |  | Sözleşme başlangıcı |
| `contract_date_end` | date |  | Sözleşme bitişi; süresizse boş |
| `trial_date_end` | date |  | Deneme süresinin bitişi |
| `fixed_term` | boolean |  | Süreli sözleşme mi? |
| `structure_type_id` | integer |  | Ücret yapısı türü |
| `wage` | numeric |  | Brüt aylık ücret |
| `hr_responsible_id` | integer |  | İK sorumlusu |
| `is_custom_job_title` | boolean |  | Unvan elle mi yazıldı? |
| `private_city_id` | integer |  | Ev adresinin şehir kaydı [`hr_address_extended` modülü] |
| `allocation_from_working_schedule_id` | integer |  | Çalışma takviminden doğan izin hakkı [`hr_holidays` modülü] |
| `private_street` | varchar |  | Ev adresi |
| `private_street2` | varchar |  | Ev adresi 2 |
| `private_city` | varchar |  | Ev adresinin şehri |
| `private_state_id` | integer |  | Ev adresinin ili |
| `private_zip` | varchar |  | Ev adresinin posta kodu |
| `private_country_id` | integer |  | Ev adresinin ülkesi |
| `km_home_work` | integer |  | Ev ile iş arası uzaklık (km) |
| `work_location_id` | integer |  | Çalışma yeri |
| `tz` | varchar |  | Saat dilimi |
| `contract_template_id` | integer |  | Sözleşme şablonu |
| `employee_type_id` | integer |  | Çalışan türü |
| `attendance_based` | boolean |  | Yoklamaya göre mi hesaplanır? [`hr_attendance` modülü] |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `date_version`, `last_modified_uid`, `last_modified_date`, `marital`, `distance_home_work_unit`, `resource_calendar_id`, `hr_responsible_id`, `tz`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `last_modified_uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `department_id` | [`hr_department`](#hr_department) | `hr_department.id` alanına eşit |
| `job_id` | [`hr_job`](#hr_job) | `hr_job.id` alanına eşit |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `departure_id` | [`hr_employee_departure`](#hr_employee_departure) | `hr_employee_departure.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `structure_type_id` | [`hr_payroll_structure_type`](#hr_payroll_structure_type) | `hr_payroll_structure_type.id` alanına eşit |
| `hr_responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `private_city_id` | [`res_city`](01-kisi-sirket-kullanici.md#res_city) | `res_city.id` alanına eşit |
| `allocation_from_working_schedule_id` | [`hr_leave_allocation`](15-izin-yoklama.md#hr_leave_allocation) | `hr_leave_allocation.id` alanına eşit |
| `private_state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
| `private_country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `work_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |
| `contract_template_id` | [`hr_version`](#hr_version) | `hr_version.id` alanına eşit |
| `employee_type_id` | [`hr_employee_type`](#hr_employee_type) | `hr_employee_type.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_department

Departmanlar

> Odoo modeli `hr.department`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `manager_id` | integer |  | Departman yöneticisi |
| `master_department_id` | integer |  | En üst departman |
| `parent_id` | integer |  | Üst kayıt |
| `note` | text |  | Not |
| `parent_path` | varchar |  | Üst kayıtların numaraları, eğik çizgiyle (ör. 1/5/12/) |
| `display_name` | varchar |  | Görünen ad [`website_hr_recruitment` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `manager_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `master_department_id` | [`hr_department`](#hr_department) | `hr_department.id` alanına eşit |
| `parent_id` | [`hr_department`](#hr_department) | `hr_department.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_job

İş pozisyonları

> Odoo modeli `hr.job`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Pozisyon adı [çevrilebilir] |
| `no_of_recruitment` | integer |  | Alınacak kişi sayısı |
| `no_of_hired_employee` | integer |  | Alınan kişi sayısı [`hr_recruitment` modülü] |
| `expected_degree` | integer |  | Beklenen öğrenim düzeyi [`hr_recruitment` modülü] |
| `description` | jsonb |  | İş tanımı [çevrilebilir] |
| `salary_min` | numeric |  | En düşük ücret [`hr_recruitment` modülü] |
| `salary_max` | numeric |  | En yüksek ücret [`hr_recruitment` modülü] |
| `payment_interval` | varchar |  | Ücretin dönemi. Değerler: `hourly`, `daily`, `weekly`, `biweekly`, `monthly`, `yearly` [`hr_recruitment` modülü] |
| `job_properties` | jsonb |  | Ek alanların değerleri [`hr_recruitment` modülü] |
| `website_rating` | jsonb |  | İlan sayfasındaki puan bölümü [çevrilebilir, `website_hr_recruitment` modülü] |
| `job_details` | jsonb |  | İlan sayfasındaki süreç bilgileri [çevrilebilir, `website_hr_recruitment` modülü] |
| `requirements` | text |  | Gereklilikler |
| `recruiter_id` | integer |  | İşe alım sorumlusu |
| `department_id` | integer |  | Departman |
| `employee_type_id` | integer |  | Çalışan türü |
| `alias_id` | integer |  | Bağlı e-posta takma adı [`hr_recruitment` modülü] |
| `address_id` | integer |  | Adres (kişi kaydı) [`hr_recruitment` modülü] |
| `manager_id` | integer |  | Yönetici [`hr_recruitment` modülü] |
| `industry_id` | integer |  | Sektör [`hr_recruitment` modülü] |
| `survey_id` | integer |  | Anket [`hr_recruitment_survey` modülü] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi [`website_hr_recruitment` modülü] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_hr_recruitment` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_hr_recruitment` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_hr_recruitment` modülü] |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? [`website_hr_recruitment` modülü] |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir, `website_hr_recruitment` modülü] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir, `website_hr_recruitment` modülü] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir, `website_hr_recruitment` modülü] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli [`website_hr_recruitment` modülü] |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir, `website_hr_recruitment` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası [`hr_recruitment` modülü] |
| `website_description` | jsonb |  | Web sitesinde gösterilen açıklama [çevrilebilir, `website_hr_recruitment` modülü] |

**Boş olamaz:** `name`, `payment_interval`, `alias_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `expected_degree` | [`hr_recruitment_degree`](16-ise-alim-yetkinlik.md#hr_recruitment_degree) | `hr_recruitment_degree.id` alanına eşit |
| `recruiter_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `department_id` | [`hr_department`](#hr_department) | `hr_department.id` alanına eşit |
| `employee_type_id` | [`hr_employee_type`](#hr_employee_type) | `hr_employee_type.id` alanına eşit |
| `alias_id` | [`mail_alias`](21-mesajlasma.md#mail_alias) | `mail_alias.id` alanına eşit |
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `manager_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `industry_id` | [`res_partner_industry`](01-kisi-sirket-kullanici.md#res_partner_industry) | `res_partner_industry.id` alanına eşit |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`job_favorite_recruiter_rel`](25-iliski-tablolari.md#job_favorite_recruiter_rel) (`job_id`, `recruiter_id` → [`hr_employee`](#hr_employee)); [`hr_job_res_users_rel`](25-iliski-tablolari.md#hr_job_res_users_rel) (`hr_job_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`hr_job_extended_interviewer_res_users`](25-iliski-tablolari.md#hr_job_extended_interviewer_res_users) (`hr_job_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`hr_job_hr_job_tag_rel`](25-iliski-tablolari.md#hr_job_hr_job_tag_rel) (`hr_job_id`, `hr_job_tag_id` → [`hr_job_tag`](#hr_job_tag)); [`hr_job_hr_skill_rel`](25-iliski-tablolari.md#hr_job_hr_skill_rel) (`hr_job_id`, `hr_skill_id` → [`hr_skill`](16-ise-alim-yetkinlik.md#hr_skill))

## hr_job_tag

İş pozisyonu etiketleri

> Odoo modeli `hr.job.tag`, `hr_recruitment` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## hr_employee_type

Çalışan türleri

> Odoo modeli `hr.employee.type`, `hr` modülüyle gelir.

> 20.0'da geldi; önceki sürümlerde sözleşme türleri `hr_contract_type` tablosundaydı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Kod |
| `country_id` | integer |  | Ülke |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_employee_category

Çalışan etiketleri

> Odoo modeli `hr.employee.category`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`employee_category_rel`](25-iliski-tablolari.md#employee_category_rel) (`category_id`, `employee_id` → [`hr_employee`](#hr_employee))

## hr_employee_location

Çalışanın gün bazında çalışma yeri

> Odoo modeli `hr.employee.location`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `date` | date |  | Tarih |
| `work_location_id` | integer |  | Çalışma yeri |

**Boş olamaz:** `employee_id`, `work_location_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `work_location_id` | [`hr_work_location`](#hr_work_location) | `hr_work_location.id` alanına eşit |

## hr_employee_departure

İşten ayrılış kayıtları

> Odoo modeli `hr.employee.departure`, `hr` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `departure_reason_id` | integer |  | Ayrılma nedeni |
| `departure_description` | text |  | Ayrılma açıklaması |
| `departure_date` | date |  | Ayrılma tarihi |
| `dismissal_date` | date |  | Bildirim tarihi |
| `action_date` | date |  | Çalışanın arşivleneceği tarih |
| `apply_date` | date |  | İşlemin uygulandığı tarih |
| `last_contract_date_end` | date |  | Son sözleşmenin bitişi |

**Boş olamaz:** `employee_id`, `departure_reason_id`, `dismissal_date`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `departure_reason_id` | [`hr_departure_reason`](#hr_departure_reason) | `hr_departure_reason.id` alanına eşit |

## hr_departure_reason

İşten ayrılma nedenleri

> Odoo modeli `hr.departure.reason`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `country_id` | integer |  | Ülke |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## hr_work_location

Çalışma yerleri

> Odoo modeli `hr.work.location`, `hr` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `location_type` | varchar |  | Tür (home: Ev, office: Ofis, other: Diğer) |
| `location_number` | varchar |  | Yer numarası |
| `address_id` | integer |  | Adres (kişi kaydı) |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `location_type`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `address_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_payroll_structure_type

Ücret yapısı türleri

> Odoo modeli `hr.payroll.structure.type`, `hr` modülüyle gelir.

> Bordro hesabı Enterprise sürümündedir; Community'de bordro tablosu yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `default_resource_calendar_id` | integer |  | Varsayılan çalışma takvimi |
| `country_id` | integer |  | Ülke |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `default_resource_calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## hr_expense

Masraflar

> Odoo modeli `hr.expense`, `hr_expense` modülüyle gelir.

> 19.0'da masraf raporu tablosu (`hr_expense_sheet`) kalktı; her masraf tek başına onaylanır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Açıklama |
| `product_id` | integer |  | Masraf türü |
| `employee_id` | integer |  | Masrafı yapan çalışan |
| `date` | date |  | Masraf tarihi |
| `state` | varchar |  | Durum (draft: Taslak, submitted: Gönderildi, approved: Onaylandı, posted: Muhasebeleşti, in_payment: Ödeme sürecinde, paid: Ödendi, refused: Reddedildi) |
| `approval_state` | varchar |  | Onay durumu (submitted: Gönderildi, approved: Onaylandı, refused: Reddedildi) |
| `approval_date` | timestamp |  | Onay zamanı |
| `split_expense_origin_id` | integer |  | Bölünen asıl masraf |
| `total_amount` | numeric |  | Vergi dahil tutar (şirket para birimi) |
| `total_amount_currency` | numeric |  | Vergi dahil tutar (masrafın para birimi) |
| `untaxed_amount` | numeric |  | Vergi hariç tutar (şirket para birimi) |
| `untaxed_amount_currency` | numeric |  | Vergi hariç tutar (masrafın para birimi) |
| `tax_amount` | numeric |  | Vergi (şirket para birimi) |
| `tax_amount_currency` | numeric |  | Vergi (masrafın para birimi) |
| `price_unit` | double precision |  | Birim fiyat |
| `payment_mode` | varchar |  | Ödeyen (own_account: Çalışan, company_account: Şirket kartı) |
| `manager_id` | integer |  | Onaylayan |
| `account_move_id` | integer |  | Muhasebe fişi |
| `sale_order_id` | integer |  | Yansıtılacak satış siparişi [`sale_expense` modülü] |
| `former_sheet_id` | integer |  | Eski sürümdeki masraf raporunun numarası |
| `has_existing_bill` | boolean |  | Faturası zaten var mı? |
| `existing_bill_id` | integer |  | Var olan fatura |
| `attach_receipts_to_invoice` | boolean |  | Fişler müşteri faturasına eklensin mi? [`sale_expense` modülü] |
| `analytic_distribution` | jsonb |  | Analitik dağılım: analitik hesap numarası ve yüzde çiftleri |
| `department_id` | integer |  | Departman |
| `product_uom_id` | integer |  | Ölçü birimi |
| `quantity` | numeric |  | Miktar |
| `description` | text |  | Açıklama |
| `last_notification_date` | timestamp |  | Son bildirim zamanı |
| `currency_id` | integer |  | Para birimi |
| `payment_method_line_id` | integer |  | Yevmiyedeki ödeme yöntemi |
| `vendor_id` | integer |  | Tedarikçi |
| `account_id` | integer |  | Muhasebe hesabı |
| `sale_order_line_id` | integer |  | Satış sipariş satırı [`sale_expense` modülü] |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `price_unit`, `payment_mode`, `quantity`, `currency_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `employee_id` | [`hr_employee`](#hr_employee) | `hr_employee.id` alanına eşit |
| `split_expense_origin_id` | [`hr_expense`](#hr_expense) | `hr_expense.id` alanına eşit |
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `account_move_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `sale_order_id` | [`sale_order`](05-satis.md#sale_order) | `sale_order.id` alanına eşit |
| `existing_bill_id` | [`account_move`](02-muhasebe.md#account_move) | `account_move.id` alanına eşit |
| `department_id` | [`hr_department`](#hr_department) | `hr_department.id` alanına eşit |
| `product_uom_id` | [`uom_uom`](08-urun.md#uom_uom) | `uom_uom.id` alanına eşit |
| `currency_id` | [`res_currency`](01-kisi-sirket-kullanici.md#res_currency) | `res_currency.id` alanına eşit |
| `payment_method_line_id` | [`account_payment_method_line`](02-muhasebe.md#account_payment_method_line) | `account_payment_method_line.id` alanına eşit |
| `vendor_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `account_id` | [`account_account`](02-muhasebe.md#account_account) | `account_account.id` alanına eşit |
| `sale_order_line_id` | [`sale_order_line`](05-satis.md#sale_order_line) | `sale_order_line.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`expense_tax`](25-iliski-tablolari.md#expense_tax) (`expense_id`, `tax_id` → [`account_tax`](02-muhasebe.md#account_tax))

## hr_expense_product_job_position_limit

İş pozisyonuna göre masraf sınırları

> Odoo modeli `hr.expense.product.job.position.limit`, `hr_expense` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `product_id` | integer |  | Ürün varyantı |
| `limit_amount` | numeric |  | Üst sınır |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `product_id`, `limit_amount`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_expense_product_job_position_limit_hr_job_rel`](25-iliski-tablolari.md#hr_expense_product_job_position_limit_hr_job_rel) (`hr_expense_product_job_position_limit_id`, `hr_job_id` → [`hr_job`](#hr_job))

## resource_calendar

Çalışma takvimleri

> Odoo modeli `resource.calendar`, `resource` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `full_time_required_hours` | double precision |  | Tam zamanlı haftalık saat |
| `days_per_week` | numeric |  | Haftalık gün sayısı |
| `hours_per_day` | numeric |  | Günlük ortalama saat |
| `hours_per_week` | numeric |  | Haftalık saat |
| `work_time_rate` | double precision |  | Tam zamana göre oran |
| `calendar_type` | varchar |  | Tür (fixed: Sabit, variable: Değişken, undefined: Belirsiz) |
| `reference_calendar_id` | integer |  | Tam zamanlı karşılaştırma takvimi |
| `leave_accrual_plan_id` | integer |  | Takvime bağlı izin hak ediş planı [`hr_holidays` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `calendar_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `reference_calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `leave_accrual_plan_id` | [`hr_leave_accrual_plan`](15-izin-yoklama.md#hr_leave_accrual_plan) | `hr_leave_accrual_plan.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## resource_calendar_attendance

Çalışma takviminin gün ve saatleri

> Odoo modeli `resource.calendar.attendance`, `resource` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `date` | date |  | Tarih |
| `dayofweek` | varchar |  | Gün (0: Pazartesi, 1: Salı, 2: Çarşamba, 3: Perşembe, 4: Cuma, 5: Cumartesi, 6: Pazar) |
| `day_period` | varchar |  | Günün bölümü (morning: Sabah, afternoon: Öğleden sonra, full_day: Tam gün) |
| `duration_hours` | double precision |  | Süre (saat) |
| `duration_based` | boolean |  | Saat aralığı yerine süreyle mi tanımlı? |
| `recurrency_type` | varchar |  | Tekrar türü (days: Gün, weeks: Hafta) |
| `recurrency_interval` | integer |  | Tekrar aralığı |
| `recurrency_end_type` | varchar |  | Tekrarın bitişi (forever: Sürekli, times: Tekrar sayısı, date: Tarih) |
| `recurrency_count` | integer |  | Tekrar sayısı |
| `recurrency_until` | date |  | Tekrarın bittiği tarih |
| `recurrency_excluded_occurences` | jsonb |  | Tekrardan çıkarılan günler |
| `hour_from` | double precision |  | Başlangıç saati (9,5 = 09.30) |
| `hour_to` | double precision |  | Bitiş saati (17,5 = 17.30) |
| `calendar_id` | integer |  | Çalışma takvimi |
| `recurrency` | boolean |  | Tekrar ediyor mu? |
| `work_entry_type_id` | integer |  | Süre türü [`hr_work_entry` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `dayofweek`, `hour_from`, `hour_to`, `calendar_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |

## resource_calendar_leaves

Resmî tatiller ve takvimdeki kapalı zamanlar

> Odoo modeli `resource.calendar.leaves`, `resource` modülüyle gelir.

> `resource_id` boşsa kayıt herkes için geçerlidir (resmî tatil); doluysa tek bir çalışanın iznidir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Neden |
| `date_from` | timestamp |  | Başlangıç zamanı (UTC) |
| `date_to` | timestamp |  | Bitiş zamanı (UTC) |
| `calendar_id` | integer |  | Çalışma takvimi |
| `resource_id` | integer |  | Kaynak kaydı |
| `count_as` | varchar |  | Süre nasıl sayılır?. Değerler: `absence`, `working_time` |
| `work_entry_type_id` | integer |  | Süre türü [`hr_work_entry` modülü] |
| `holiday_id` | integer |  | İzin kaydı [`hr_holidays` modülü] |
| `elligible_for_accrual_rate` | boolean |  | İzin hak edişinde çalışılmış sayılır mı? [`hr_holidays` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `date_from`, `date_to`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `resource_id` | [`resource_resource`](#resource_resource) | `resource_resource.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](15-izin-yoklama.md#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `holiday_id` | [`hr_leave`](15-izin-yoklama.md#hr_leave) | `hr_leave.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## resource_resource

Kaynaklar: çalışan ve iş merkezi kayıtlarının ortak bölümü

> Odoo modeli `resource.resource`, `resource` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `resource_type` | varchar |  | Tür (user: Kişi, material: Makine) |
| `time_efficiency` | double precision |  | Verimlilik (yüzde) |
| `calendar_id` | integer |  | Çalışma takvimi |
| `tz` | varchar |  | Saat dilimi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `resource_type`, `time_efficiency`, `calendar_id`, `tz`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `calendar_id` | [`resource_calendar`](#resource_calendar) | `resource_calendar.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
