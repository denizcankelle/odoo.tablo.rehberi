# Takvim Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`calendar_event`](#calendar_event) | Takvim kayıtları (toplantılar) | 35 |
| [`calendar_attendee`](#calendar_attendee) | Toplantı katılımcıları | 6 |
| [`calendar_recurrence`](#calendar_recurrence) | Toplantı tekrar kuralları | 28 |
| [`calendar_alarm`](#calendar_alarm) | Toplantı hatırlatmaları | 9 |
| [`calendar_event_type`](#calendar_event_type) | Toplantı etiketleri | 2 |
| [`calendar_calendar`](#calendar_calendar) | Kullanıcı takvimleri | 5 |
| [`calendar_user`](#calendar_user) | Takvimlerin kullanıcıları ve yetkileri | 10 |
| [`calendar_filters`](#calendar_filters) | Takvimde izlenen kişiler | 3 |

## calendar_event

Takvim kayıtları (toplantılar)

> Odoo modeli `calendar.event`, `calendar` modülüyle gelir.

> Saatler UTC'dir. Tüm gün süren kayıtlarda `start_date` ve `stop_date` kullanılır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Konu |
| `user_id` | integer |  | Düzenleyen |
| `start` | timestamp |  | Başlangıç zamanı (UTC) |
| `stop` | timestamp |  | Bitiş zamanı (UTC) |
| `allday` | boolean |  | Tüm gün mü? |
| `start_date` | date |  | Başlangıç tarihi (tüm gün ise) |
| `stop_date` | date |  | Bitiş tarihi (tüm gün ise) |
| `duration` | double precision |  | Süre (saat) |
| `videocall_location` | varchar |  | Görüntülü görüşme adresi |
| `videocall_channel_id` | integer |  | Görüşmenin kanalı |
| `privacy` | varchar |  | Gizlilik (public: Açık, private: Özel, confidential: Yalnızca çalışanlar, members_only: Takvim üyeleri) |
| `show_as` | varchar |  | Takvimde (free: Müsait, busy: Meşgul) |
| `is_draft` | boolean |  | Taslak mı? |
| `recurrence_id` | integer |  | Tekrar kuralı |
| `follow_recurrence` | boolean |  | Tekrara uyuyor mu? |
| `calendar_id` | integer |  | Kullanıcı takvimi |
| `google_id` | varchar |  | Google'daki kayıt numarası [`google_calendar` modülü] |
| `need_sync` | boolean |  | Google'a gönderilmesi gerekiyor mu? [`google_calendar` modülü] |
| `last_google_calendar_sync_path` | varchar |  | Son Google eşitlemesinin yolu [`google_calendar` modülü] |
| `guests_readonly` | boolean |  | Katılımcılar değiştiremesin mi? [`google_calendar` modülü] |
| `microsoft_id` | varchar |  | Outlook'taki kayıt numarası [`microsoft_calendar` modülü] |
| `ms_universal_event_id` | varchar |  | Outlook'taki evrensel kayıt numarası [`microsoft_calendar` modülü] |
| `need_sync_m` | boolean |  | Outlook'a gönderilmesi gerekiyor mu? [`microsoft_calendar` modülü] |
| `microsoft_recurrence_master_id` | varchar |  | Outlook'ta bağlı olduğu tekrar kaydı [`microsoft_calendar` modülü] |
| `description` | text |  | Açıklama |
| `location` | varchar |  | Yer |
| `notes` | text |  | Notlar |
| `res_id` | integer |  | Bağlı kaydın numarası; tablosunu model alanı söyler |
| `res_model_id` | integer |  | Bağlı kaydın modeli |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `recurrency` | boolean |  | Tekrar ediyor mu? |
| `opportunity_id` | integer |  | Satış fırsatı [`crm` modülü] |
| `applicant_id` | integer |  | Aday [`hr_recruitment` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `name`, `start`, `stop`, `show_as`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `videocall_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `recurrence_id` | [`calendar_recurrence`](#calendar_recurrence) | `calendar_recurrence.id` alanına eşit |
| `calendar_id` | [`calendar_calendar`](#calendar_calendar) | `calendar_calendar.id` alanına eşit |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `opportunity_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`calendar_event_res_partner_rel`](25-iliski-tablolari.md#calendar_event_res_partner_rel) (`calendar_event_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`meeting_category_rel`](25-iliski-tablolari.md#meeting_category_rel) (`event_id`, `type_id` → [`calendar_event_type`](#calendar_event_type)); [`calendar_alarm_calendar_event_rel`](25-iliski-tablolari.md#calendar_alarm_calendar_event_rel) (`calendar_event_id`, `calendar_alarm_id` → [`calendar_alarm`](#calendar_alarm))

## calendar_attendee

Toplantı katılımcıları

> Odoo modeli `calendar.attendee`, `calendar` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `state` | varchar |  | Yanıt (needsAction: Yanıt bekleniyor, accepted: Kabul, declined: Ret, tentative: Belki) |
| `common_name` | varchar |  | Katılımcının adı |
| `availability` | varchar |  | Müsaitlik (free: Müsait, busy: Meşgul) |
| `event_id` | integer |  | Etkinlik |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `partner_id`, `event_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `event_id` | [`calendar_event`](#calendar_event) | `calendar_event.id` alanına eşit |

## calendar_recurrence

Toplantı tekrar kuralları

> Odoo modeli `calendar.recurrence`, `calendar` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `base_event_id` | integer |  | İlk toplantı |
| `rrule` | varchar |  | Tekrar kuralı (iCalendar biçimi) |
| `rrule_type` | varchar |  | Sıklık (daily: Günlük, weekly: Haftalık, monthly: Aylık, yearly: Yıllık) |
| `end_type` | varchar |  | Bitiş (count: Tekrar sayısı, end_date: Tarih, forever: Sürekli) |
| `until` | date |  | Bitiş tarihi |
| `event_tz` | varchar |  | Saat dilimi |
| `mon` | boolean |  | Pazartesi |
| `tue` | boolean |  | Salı |
| `wed` | boolean |  | Çarşamba |
| `thu` | boolean |  | Perşembe |
| `fri` | boolean |  | Cuma |
| `sat` | boolean |  | Cumartesi |
| `sun` | boolean |  | Pazar |
| `month_by` | varchar |  | Aylık tekrar (date: Ayın günü, day: Haftanın günü) |
| `day` | integer |  | Ayın günü |
| `weekday` | varchar |  | Haftanın günü. Değerler: `MON`, `TUE`, `WED`, `THU`, `FRI`, `SAT`, `SUN` |
| `byday` | varchar |  | Ayın kaçıncı haftası (1: Birinci, 2: İkinci, 3: Üçüncü, 4: Dördüncü, -1: Son) |
| `count` | integer |  | Tekrar sayısı |
| `interval` | integer |  | Tekrar aralığı |
| `google_id` | varchar |  | Google'daki kayıt numarası [`google_calendar` modülü] |
| `need_sync` | boolean |  | Google'a gönderilmesi gerekiyor mu? [`google_calendar` modülü] |
| `last_google_calendar_sync_path` | varchar |  | Son Google eşitlemesinin yolu [`google_calendar` modülü] |
| `microsoft_id` | varchar |  | Outlook'taki kayıt numarası [`microsoft_calendar` modülü] |
| `ms_universal_event_id` | varchar |  | Outlook'taki evrensel kayıt numarası [`microsoft_calendar` modülü] |
| `need_sync_m` | boolean |  | Outlook'a gönderilmesi gerekiyor mu? [`microsoft_calendar` modülü] |
| `trigger_id` | integer |  | Sonraki hatırlatma tetikleyicisi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez [`google_calendar` modülü] |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `base_event_id` | [`calendar_event`](#calendar_event) | `calendar_event.id` alanına eşit |
| `trigger_id` | [`ir_cron_trigger`](24-sistem.md#ir_cron_trigger) | `ir_cron_trigger.id` alanına eşit |

## calendar_alarm

Toplantı hatırlatmaları

> Odoo modeli `calendar.alarm`, `calendar` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `alarm_type` | varchar |  | Tür (notification: Bildirim, email: E-posta, sms: SMS) |
| `duration_minutes` | integer |  | Süre (dakika) |
| `notify_responsible` | boolean |  | Düzenleyene de gönderilsin mi? |
| `interval` | varchar |  | Süre birimi (minutes: Dakika, hours: Saat, days: Gün) |
| `body` | text |  | Ek mesaj |
| `duration` | integer |  | Süre |
| `mail_template_id` | integer |  | E-posta şablonu |
| `sms_template_id` | integer |  | SMS şablonu [`calendar_sms` modülü] |

**Boş olamaz:** `name`, `alarm_type`, `interval`, `duration`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |

## calendar_event_type

Toplantı etiketleri

> Odoo modeli `calendar.event.type`, `calendar` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## calendar_calendar

Kullanıcı takvimleri

> Odoo modeli `calendar.calendar`, `calendar` modülüyle gelir.

> 20.0'da geldi.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `calendar_default_privacy` | varchar |  | Varsayılan gizlilik (public: Açık, private: Özel, confidential: Yalnızca çalışanlar, members_only: Takvim üyeleri) |
| `google_id` | varchar |  | Google'daki takvim numarası [`google_calendar` modülü] |
| `need_sync` | boolean |  | Google'a gönderilmesi gerekiyor mu? [`google_calendar` modülü] |
| `is_import_pending` | boolean |  | Google'dan alınmayı bekliyor mu? [`google_calendar` modülü] |

**Boş olamaz:** `calendar_default_privacy`

## calendar_user

Takvimlerin kullanıcıları ve yetkileri

> Odoo modeli `calendar.user`, `calendar` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `is_primary` | boolean |  | Ana takvim mi? |
| `access_role` | varchar |  | Yetki (owner: Sahip, writer: Düzenler, reader: Görür, freeBusyReader: Yalnızca müsaitliği görür) |
| `filter_color` | integer |  | Renk |
| `is_filter_active` | boolean |  | Listede görünüyor mu? |
| `is_filter_checked` | boolean |  | Seçili mi? |
| `google_sync_enabled` | boolean |  | Google ile eşitleniyor mu? [`google_calendar` modülü] |
| `google_sync_token` | varchar |  | Google eşitlemesinin kaldığı yer [`google_calendar` modülü] |
| `calendar_id` | integer |  | Çalışma takvimi |

**Boş olamaz:** `user_id`, `access_role`, `calendar_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `calendar_id` | [`calendar_calendar`](#calendar_calendar) | `calendar_calendar.id` alanına eşit |

## calendar_filters

Takvimde izlenen kişiler

> Odoo modeli `calendar.filters`, `calendar` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | İzlenen kişi |
| `user_id` | integer |  | Kullanıcı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `partner_id`, `user_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
