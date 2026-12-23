# İzin ve Yoklama Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`hr_leave`](#hr_leave) | İzin istekleri | 28 |
| [`hr_leave_allocation`](#hr_leave_allocation) | İzin hakları | 21 |
| [`hr_work_entry_type`](#hr_work_entry_type) | Süre türleri: çalışma, fazla mesai ve izin türleri | 31 |
| [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | İzin hak ediş planları | 12 |
| [`hr_leave_accrual_level`](#hr_leave_accrual_level) | İzin hak ediş düzeyleri | 27 |
| [`hr_leave_mandatory_day`](#hr_leave_mandatory_day) | Zorunlu çalışma günleri (izin alınamayan günler) | 6 |
| [`hr_attendance`](#hr_attendance) | Yoklama: giriş ve çıkış kayıtları | 24 |
| [`hr_time_rule`](#hr_time_rule) | Süre kuralları (fazla mesai gibi) | 30 |
| [`hr_time_rule_allocation_log`](#hr_time_rule_allocation_log) | Süre kurallarıyla verilen izin hakları | 4 |
| [`hr_user_work_entry_employee`](#hr_user_work_entry_employee) | Kullanıcının süre takviminde izlediği çalışanlar | 4 |

## hr_leave

İzin istekleri

> Odoo modeli `hr.leave`, `hr_holidays` modülüyle gelir.

> `request_` ile başlayan alanlar çalışanın yazdığı yerel tarihlerdir; `date_from` ve `date_to` UTC saattir. İzin raporlarında `request_date_from` kullanın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `state` | varchar |  | Durum (confirm: Onay bekliyor, validate1: İkinci onayda, validate: Onaylandı, refuse: Reddedildi, cancel: İptal) |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `private_name` | varchar |  | İzin açıklaması |
| `date_from` | timestamp |  | Başlangıç zamanı (UTC) |
| `date_to` | timestamp |  | Bitiş zamanı (UTC) |
| `number_of_days` | double precision |  | Gün sayısı |
| `number_of_hours` | double precision |  | Saat sayısı |
| `request_date_from` | date |  | İstenen ilk gün |
| `request_date_to` | date |  | İstenen son gün |
| `request_hour_from` | double precision |  | İstenen başlangıç saati |
| `request_hour_to` | double precision |  | İstenen bitiş saati |
| `request_date_from_period` | varchar |  | İlk günün yarısı (am: Sabah, pm: Öğleden sonra) |
| `request_date_to_period` | varchar |  | Son günün yarısı (am: Sabah, pm: Öğleden sonra) |
| `request_duration` | varchar |  | Süre biçimi (full: Tam gün, am: Sabah, pm: Öğleden sonra, specific: Belirli saatler) |
| `meeting_id` | integer |  | Takvim kaydı |
| `first_approver_id` | integer |  | İlk onayı veren |
| `source_leave_id` | integer |  | Bölünen asıl izin |
| `notes` | text |  | İK notları |
| `is_time_rule_trimmed` | boolean |  | Süre kuralı izni kısalttı mı? |
| `work_entry_type_id` | integer |  | Süre türü |
| `employee_company_id` | integer |  | Çalışanın şirketi |
| `department_id` | integer |  | Departman |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `second_approver_id` | integer |  | İkinci onayı veren çalışan |
| `time_rule_id` | integer |  | Uygulanan süre kuralı |
| `message_main_attachment_id` | integer |  | Ana ek dosya |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `employee_id`, `work_entry_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `meeting_id` | [`calendar_event`](20-takvim.md#calendar_event) | `calendar_event.id` alanına eşit |
| `first_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `source_leave_id` | [`hr_leave`](#hr_leave) | `hr_leave.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `employee_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `second_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `time_rule_id` | [`hr_time_rule`](#hr_time_rule) | `hr_time_rule.id` alanına eşit |
| `message_main_attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_leave_allocation

İzin hakları

> Odoo modeli `hr.leave.allocation`, `hr_holidays` modülüyle gelir.

> Kalan izin: onaylı haklardan onaylı izinler düşülür. Yalnızca hak gerektiren süre türlerinde anlamlıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Açıklama |
| `employee_id` | integer |  | Çalışan |
| `state` | varchar |  | Durum (confirm: Onay bekliyor, validate1: İkinci onayda, validate: Onaylandı, refuse: Reddedildi) |
| `date_from` | date |  | Hakkın geçerlilik başlangıcı |
| `date_to` | date |  | Hakkın geçerlilik bitişi; boşsa süresiz |
| `number_of_days` | double precision |  | Verilen gün sayısı |
| `approver_id` | integer |  | İlk onayı veren |
| `last_accrual` | date |  | Son hak ediş tarihi |
| `lastcall` | date |  | Son hak ediş hesabının tarihi |
| `nextcall` | date |  | Sonraki hak ediş hesabının tarihi |
| `yearly_accrued_days` | double precision |  | Yıl içinde kazanılan gün |
| `carried_over_days_expiration_date` | date |  | Devreden günlerin bitiş tarihi |
| `previous_carryover_number_of_days` | double precision |  | Önceki devirdeki gün sayısı |
| `work_entry_type_id` | integer |  | Süre türü |
| `employee_company_id` | integer |  | Çalışanın şirketi |
| `manager_id` | integer |  | Yönetici |
| `notes` | text |  | Notlar |
| `number_of_hours` | double precision |  | Saat sayısı |
| `second_approver_id` | integer |  | İkinci onayı veren çalışan |
| `department_id` | integer |  | Departman |
| `accrual_plan_id` | integer |  | İzin hak ediş planı |

**Boş olamaz:** `employee_id`, `date_from`, `work_entry_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `employee_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `manager_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `second_approver_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `accrual_plan_id` | [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | `hr_leave_accrual_plan.id` alanına eşit |

## hr_work_entry_type

Süre türleri: çalışma, fazla mesai ve izin türleri

> Odoo modeli `hr.work.entry.type`, `hr_work_entry` modülüyle gelir.

> 20.0'da izin türleri de buraya taşındı; önceki sürümlerde `hr_leave_type` tablosundaydı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `code` | varchar |  | Bordro kodu |
| `count_as` | varchar |  | Nasıl sayılır? (working_time: Çalışma, absence: Devamsızlık) |
| `request_unit` | varchar |  | İzin isteme birimi (day: Gün, half_day: Yarım gün, hour: Saat) [`hr_holidays` modülü] |
| `unit_of_measure` | varchar |  | Hakkın birimi (day: Gün, hour: Saat) [`hr_holidays` modülü] |
| `requires_allocation` | boolean |  | Önceden hak verilmesi gerekir mi? [`hr_holidays` modülü] |
| `leave_validation_type` | varchar |  | İzin onayı (no_validation: Onaysız, hr: İK, manager: Yönetici, both: Yönetici ve İK) [`hr_holidays` modülü] |
| `allocation_validation_type` | varchar |  | Hak onayı (no_validation: Onaysız, hr: İK, manager: Yönetici, both: Yönetici ve İK) [`hr_holidays` modülü] |
| `employee_requests` | boolean |  | Çalışan hak isteyebilir mi? [`hr_holidays` modülü] |
| `unpaid` | boolean |  | Ücretsiz mi? [`hr_holidays` modülü] |
| `include_public_holidays_in_duration` | boolean |  | Resmî tatiller de izinden sayılsın mı? [`hr_holidays` modülü] |
| `support_document` | boolean |  | Belge istensin mi? [`hr_holidays` modülü] |
| `count_days_as` | varchar |  | Gün sayımı (working: İş günü, calendar: Takvim günü) [`hr_holidays` modülü] |
| `allows_negative` | boolean |  | Eksi bakiyeye izin var mı? [`hr_holidays` modülü] |
| `max_allowed_negative` | integer |  | En çok eksi bakiye [`hr_holidays` modülü] |
| `time_off_selectable` | boolean |  | İzin olarak seçilebilir mi? [`hr_holidays` modülü] |
| `amount_rate` | double precision |  | Ücret çarpanı |
| `display_code` | jsonb | 3 | Takvimde gösterilen kısa kod [çevrilebilir] |
| `resource_calendar_selectable` | boolean |  | Çalışma takviminde seçilebilir mi? |
| `create_calendar_meeting` | boolean |  | İzin takvimde gösterilsin mi? [`hr_holidays` modülü] |
| `hide_on_dashboard` | boolean |  | İzin panosunda gizlensin mi? [`hr_holidays` modülü] |
| `leave_notif_subtype_id` | integer |  | İzin bildiriminin alt türü [`hr_holidays` modülü] |
| `allocation_notif_subtype_id` | integer |  | İzin hakkı bildiriminin alt türü [`hr_holidays` modülü] |
| `allow_request_on_top` | boolean |  | Başka iznin üstüne istenebilir mi? [`hr_holidays` modülü] |
| `external_code` | varchar |  | Dış sistemdeki kodu |
| `country_id` | integer |  | Ülke |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `elligible_for_accrual_rate` | boolean |  | İzin hak edişinde çalışılmış sayılır mı? [`hr_holidays` modülü] |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `code`, `count_as`, `request_unit`, `unit_of_measure`, `requires_allocation`, `employee_requests`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `leave_notif_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |
| `allocation_notif_subtype_id` | [`mail_message_subtype`](21-mesajlasma.md#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## hr_leave_accrual_plan

İzin hak ediş planları

> Odoo modeli `hr.leave.accrual.plan`, `hr_holidays` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `transition_mode` | varchar |  | Düzey geçişi (immediately: Hemen, end_of_accrual: Dönem sonunda) |
| `is_based_on_worked_time` | boolean |  | Çalışılan süreye göre mi? |
| `accrued_gain_time` | varchar |  | Kazanma anı (start: Dönem başı, end: Dönem sonu) |
| `can_be_carryover` | boolean |  | Sonraki yıla devreder mi? |
| `carryover_date` | varchar |  | Devir zamanı (year_start: Yıl başı, allocation: Hak verildiği gün, other: Belirli gün) |
| `carryover_day` | varchar |  | Devrin yapıldığı gün |
| `carryover_month` | varchar |  | Devrin yapıldığı ay (1: Ocak, 2: Şubat, 3: Mart, 4: Nisan, 5: Mayıs, 6: Haziran, 7: Temmuz, 8: Ağustos, 9: Eylül, 10: Ekim, 11: Kasım, 12: Aralık) |
| `work_entry_type_id` | integer |  | Süre türü |
| `added_value_type` | varchar |  | Hak edişin birimi. Değerler: `day`, `hour` |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `transition_mode`, `accrued_gain_time`, `carryover_date`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## hr_leave_accrual_level

İzin hak ediş düzeyleri

> Odoo modeli `hr.leave.accrual.level`, `hr_holidays` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `start_count` | integer |  | Düzeyin başladığı süre |
| `start_type` | varchar |  | Sürenin birimi (day: Gün, month: Ay, year: Yıl) |
| `added_value` | numeric |  | Kazanılan miktar |
| `added_value_type` | varchar |  | Kazanılanın birimi (day: Gün, hour: Saat) |
| `frequency` | varchar |  | Kazanma sıklığı (hourly: Saatlik, daily: Günlük, weekly: Haftalık, bimonthly: Ayda iki, monthly: Aylık, biyearly: Yılda iki, yearly: Yıllık, worked_hours: Çalışılan saat başına) |
| `cap_accrued_time` | boolean |  | Birikme sınırı var mı? |
| `maximum_leave` | numeric |  | En çok birikecek miktar |
| `cap_accrued_time_yearly` | boolean |  | Yıllık kazanma sınırı var mı? |
| `maximum_leave_yearly` | numeric |  | Yılda en çok kazanılacak miktar |
| `action_with_unused_accruals` | varchar |  | Kullanılmayan hak (lost: Yanar, all: Devreder) |
| `max_carriedover_duration` | integer |  | En çok devreden süre |
| `milestone_date` | varchar |  | Düzeyin başlangıcı (creation: Hak verildiğinde, after: Belirli süre sonra) |
| `week_day` | varchar |  | Haftalık kazanımın günü (0: Pazartesi, 1: Salı, 2: Çarşamba, 3: Perşembe, 4: Cuma, 5: Cumartesi, 6: Pazar) |
| `first_day` | varchar |  | Ayda iki kazanımda ilk gün |
| `second_day` | varchar |  | Ayda iki kazanımda ikinci gün |
| `first_month` | varchar |  | Yılda iki kazanımda ilk ay (1: Ocak, 2: Şubat, 3: Mart, 4: Nisan, 5: Mayıs, 6: Haziran) |
| `first_month_day` | varchar |  | Yılda iki kazanımda ilk ayın günü |
| `second_month` | varchar |  | Yılda iki kazanımda ikinci ay (7: Temmuz, 8: Ağustos, 9: Eylül, 10: Ekim, 11: Kasım, 12: Aralık) |
| `second_month_day` | varchar |  | Yılda iki kazanımda ikinci ayın günü |
| `yearly_month` | varchar |  | Yıllık kazanımın ayı (1: Ocak, 2: Şubat, 3: Mart, 4: Nisan, 5: Mayıs, 6: Haziran, 7: Temmuz, 8: Ağustos, 9: Eylül, 10: Ekim, 11: Kasım, 12: Aralık) |
| `yearly_day` | varchar |  | Yıllık kazanımın günü |
| `carryover_options` | varchar |  | Devir sınırı (unlimited: Sınırsız, limited: Sınırlı) |
| `accrual_validity` | boolean |  | Devreden günlerin süresi dolar mı? |
| `accrual_validity_count` | integer |  | Devreden günlerin geçerlilik süresi |
| `accrual_validity_type` | varchar |  | Geçerlilik süresinin birimi (day: Gün, month: Ay) |
| `accrual_plan_id` | integer |  | İzin hak ediş planı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `start_type`, `added_value`, `added_value_type`, `frequency`, `action_with_unused_accruals`, `milestone_date`, `week_day`, `carryover_options`, `accrual_validity_type`, `accrual_plan_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `accrual_plan_id` | [`hr_leave_accrual_plan`](#hr_leave_accrual_plan) | `hr_leave_accrual_plan.id` alanına eşit |

## hr_leave_mandatory_day

Zorunlu çalışma günleri (izin alınamayan günler)

> Odoo modeli `hr.leave.mandatory.day`, `hr_holidays` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `start_date` | date |  | Başlangıç |
| `end_date` | date |  | Bitiş |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `company_id` | integer |  | Şirket |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `start_date`, `end_date`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_department_hr_leave_mandatory_day_rel`](25-iliski-tablolari.md#hr_department_hr_leave_mandatory_day_rel) (`hr_leave_mandatory_day_id`, `hr_department_id` → [`hr_department`](14-calisan.md#hr_department)); [`hr_job_hr_leave_mandatory_day_rel`](25-iliski-tablolari.md#hr_job_hr_leave_mandatory_day_rel) (`hr_leave_mandatory_day_id`, `hr_job_id` → [`hr_job`](14-calisan.md#hr_job))

## hr_attendance

Yoklama: giriş ve çıkış kayıtları

> Odoo modeli `hr.attendance`, `hr_attendance` modülüyle gelir.

> Saatler UTC'dir. `check_out` boşsa çalışan hâlâ içeridedir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `date` | date |  | Yoklama günü |
| `state` | varchar |  | Durum (draft: Taslak, validated: Onaylandı, refused: Reddedildi) |
| `check_in` | timestamp |  | Giriş zamanı (UTC) |
| `check_out` | timestamp |  | Çıkış zamanı (UTC) |
| `worked_hours` | double precision |  | Çalışılan süre (saat) |
| `break_duration` | double precision |  | Mola süresi |
| `in_mode` | varchar |  | Giriş yöntemi (kiosk: Yoklama ekranı, systray: Odoo menüsü, manual: Elle, technical: Sistem) |
| `out_mode` | varchar |  | Çıkış yöntemi (kiosk: Yoklama ekranı, systray: Odoo menüsü, manual: Elle, technical: Sistem, auto_check_out: Otomatik) |
| `in_ip_address` | varchar |  | Girişteki IP adresi |
| `out_ip_address` | varchar |  | Çıkıştaki IP adresi |
| `in_location` | varchar |  | Girişteki konum |
| `out_location` | varchar |  | Çıkıştaki konum |
| `source_attendance_id` | integer |  | Kaynak yoklama kaydı |
| `in_latitude` | numeric |  | Girişteki enlem |
| `in_longitude` | numeric |  | Girişteki boylam |
| `in_browser` | varchar |  | Girişteki tarayıcı |
| `out_latitude` | numeric |  | Çıkıştaki enlem |
| `out_longitude` | numeric |  | Çıkıştaki boylam |
| `out_browser` | varchar |  | Çıkıştaki tarayıcı |
| `day_of_date` | varchar |  | Haftanın günü (0: Pazartesi, 1: Salı, 2: Çarşamba, 3: Perşembe, 4: Cuma, 5: Cumartesi, 6: Pazar) |
| `source_stale` | boolean |  | Kaynak kayıt sonradan değişti mi? |
| `work_entry_type_id` | integer |  | Süre türü |
| `time_rule_id` | integer |  | Uygulanan süre kuralı |

**Boş olamaz:** `employee_id`, `date`, `state`, `check_in`, `work_entry_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `source_attendance_id` | [`hr_attendance`](#hr_attendance) | `hr_attendance.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `time_rule_id` | [`hr_time_rule`](#hr_time_rule) | `hr_time_rule.id` alanına eşit |

## hr_time_rule

Süre kuralları (fazla mesai gibi)

> Odoo modeli `hr.time.rule`, `hr_work_entry` modülüyle gelir.

> 20.0'da geldi; 19.0'daki `hr_attendance_overtime_rule` tablosunun yerini aldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kural adı |
| `week_start` | varchar |  | Haftanın ilk günü (0: Pazartesi, 1: Salı, 2: Çarşamba, 3: Perşembe, 4: Cuma, 5: Cumartesi, 6: Pazar) |
| `threshold_operator` | varchar |  | Koşul (exceed: Aşarsa, less_than: Azsa) |
| `expected_hours` | double precision |  | Olağan çalışma saati |
| `quantity_period` | varchar |  | Dönem (day: Gün, week: Hafta) |
| `timing_start` | double precision |  | Başlangıç saati |
| `timing_stop` | double precision |  | Bitiş saati |
| `employee_tolerance` | double precision |  | Çalışan lehine tolerans |
| `employer_tolerance` | double precision |  | İşveren lehine tolerans |
| `apply_on_public_holidays` | boolean |  | Resmî tatilde uygulansın mı? |
| `leave_compensation_rate` | double precision |  | İzin olarak verilecek oran [`hr_holidays` modülü] |
| `allocation_type_id` | integer |  | Karşılığında verilen izin türü [`hr_holidays` modülü] |
| `employee_domain` | varchar |  | Kuralın geçerli olduğu çalışanların süzgeci |
| `working_hours_mode` | varchar |  | Olağan sürenin dayanağı (schedule_day: Takvimdeki gün, schedule_week: Takvimdeki hafta, day: Sabit günlük süre, week: Sabit haftalık süre) |
| `calendar_source` | varchar |  | Karşılaştırılan takvim (employee: Çalışanın takvimi, reference: Belirtilen takvim) |
| `apply_monday` | boolean |  | Pazartesi uygulansın mı? |
| `apply_tuesday` | boolean |  | Salı uygulansın mı? |
| `apply_wednesday` | boolean |  | Çarşamba uygulansın mı? |
| `apply_thursday` | boolean |  | Perşembe uygulansın mı? |
| `apply_friday` | boolean |  | Cuma uygulansın mı? |
| `apply_saturday` | boolean |  | Cumartesi uygulansın mı? |
| `apply_sunday` | boolean |  | Pazar uygulansın mı? |
| `description` | text |  | Açıklama |
| `country_id` | integer |  | Ülke |
| `resource_calendar_id` | integer |  | Çalışma takvimi |
| `work_entry_type_id` | integer |  | Süre türü |
| `amount_rate` | double precision |  | Ücret oranı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `threshold_operator`, `working_hours_mode`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `allocation_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `resource_calendar_id` | [`resource_calendar`](14-calisan.md#resource_calendar) | `resource_calendar.id` alanına eşit |
| `work_entry_type_id` | [`hr_work_entry_type`](#hr_work_entry_type) | `hr_work_entry_type.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`hr_time_rule_condition_work_entry_type_rel`](25-iliski-tablolari.md#hr_time_rule_condition_work_entry_type_rel) (`hr_time_rule_id`, `hr_work_entry_type_id` → [`hr_work_entry_type`](#hr_work_entry_type))

## hr_time_rule_allocation_log

Süre kurallarıyla verilen izin hakları

> Odoo modeli `hr.time.rule.allocation.log`, `hr_holidays` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `allocation_id` | integer |  | İzin hakkı |
| `days` | double precision |  | Verilen gün |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `res_id` | integer |  | Bağlı kaydın numarası; tablosunu model alanı söyler |

**Boş olamaz:** `allocation_id`, `days`, `res_model`, `res_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `allocation_id` | [`hr_leave_allocation`](#hr_leave_allocation) | `hr_leave_allocation.id` alanına eşit |

## hr_user_work_entry_employee

Kullanıcının süre takviminde izlediği çalışanlar

> Odoo modeli `hr.user.work.entry.employee`, `hr_work_entry` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Çalışan |
| `user_id` | integer |  | Kullanıcı |
| `is_checked` | boolean |  | İşaretli mi? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `employee_id`, `user_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
