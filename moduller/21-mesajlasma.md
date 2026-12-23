# Mesajlaşma, E-posta ve SMS Modülü

[← Ana sayfa](../README.md) · 55 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`mail_message`](#mail_message) | Mesajlar, notlar ve e-postalar | 29 |
| [`mail_tracking_value`](#mail_tracking_value) | Belgelerde değişen alanların eski ve yeni değerleri | 13 |
| [`mail_message_subtype`](#mail_message_subtype) | Mesaj alt türleri | 10 |
| [`mail_notification`](#mail_notification) | Mesajların alıcılara iletim durumu | 14 |
| [`mail_mail`](#mail_mail) | Giden e-postalar | 14 |
| [`mail_followers`](#mail_followers) | Belgeleri izleyen kişiler | 3 |
| [`mail_activity`](#mail_activity) | Yapılacak aktiviteler (arama, toplantı, hatırlatma) | 21 |
| [`mail_activity_type`](#mail_activity_type) | Aktivite türleri | 16 |
| [`mail_activity_plan`](#mail_activity_plan) | Aktivite planları | 6 |
| [`mail_activity_plan_template`](#mail_activity_plan_template) | Aktivite planının adımları | 11 |
| [`mail_template`](#mail_template) | E-posta şablonları | 24 |
| [`mail_scheduled_message`](#mail_scheduled_message) | İleri tarihli mesajlar | 11 |
| [`mail_message_schedule`](#mail_message_schedule) | Bildirimi ertelenen mesajlar | 3 |
| [`mail_message_reaction`](#mail_message_reaction) | Mesajlara verilen tepkiler | 4 |
| [`mail_message_translation`](#mail_message_translation) | Mesaj çevirileri | 4 |
| [`mail_message_link_preview`](#mail_message_link_preview) | Mesaj ile bağlantı önizlemesi eşlemesi | 4 |
| [`mail_link_preview`](#mail_link_preview) | Bağlantı önizlemeleri | 8 |
| [`mail_alias`](#mail_alias) | E-posta takma adları (gelen e-postadan kayıt açma) | 12 |
| [`mail_alias_domain`](#mail_alias_domain) | E-posta alan adları | 5 |
| [`mail_blacklist`](#mail_blacklist) | Toplu e-posta gönderilmeyecek adresler | 3 |
| [`mail_gateway_allowed`](#mail_gateway_allowed) | Hız sınırı uygulanmayan gönderenler | 2 |
| [`mail_canned_response`](#mail_canned_response) | Hazır yanıtlar | 4 |
| [`mail_guest`](#mail_guest) | Giriş yapmamış sohbet misafirleri | 6 |
| [`mail_presence`](#mail_presence) | Kullanıcıların çevrim içi durumu | 5 |
| [`mail_poll`](#mail_poll) | Kanal oylamaları | 5 |
| [`mail_poll_option`](#mail_poll_option) | Oylama seçenekleri | 3 |
| [`mail_poll_vote`](#mail_poll_vote) | Oylar | 3 |
| [`mail_push`](#mail_push) | Gönderilecek anlık bildirimler | 2 |
| [`mail_push_device`](#mail_push_device) | Anlık bildirim alan cihazlar | 4 |
| [`fetchmail_server`](#fetchmail_server) | Gelen e-posta sunucuları | 24 |
| [`discuss_channel`](#discuss_channel) | Mesajlaşma kanalları ve sohbetler | 34 |
| [`discuss_channel_member`](#discuss_channel_member) | Kanal üyeleri | 14 |
| [`discuss_category`](#discuss_category) | Kanal kategorileri | 2 |
| [`discuss_call_history`](#discuss_call_history) | Sesli ve görüntülü görüşme geçmişi | 4 |
| [`discuss_channel_rtc_session`](#discuss_channel_rtc_session) | Süren görüşmelerin katılımcıları | 7 |
| [`discuss_channel_last_interest_update`](#discuss_channel_last_interest_update) | Bekleyen kanal etkileşim güncellemeleri | 2 |
| [`res_users_settings_volumes`](#res_users_settings_volumes) | Görüşmelerde kullanıcı bazında ses ayarı | 4 |
| [`bus_bus`](#bus_bus) | Tarayıcılara giden anlık bildirim kuyruğu | 2 |
| [`sms_sms`](#sms_sms) | SMS kayıtları | 11 |
| [`sms_template`](#sms_template) | SMS şablonları | 7 |
| [`sms_tracker`](#sms_tracker) | SMS ile bildirim ve gönderim izi eşlemesi | 4 |
| [`phone_blacklist`](#phone_blacklist) | SMS gönderilmeyecek numaralar | 2 |
| [`rating_rating`](#rating_rating) | Müşteri puanları | 21 |
| [`digest_digest`](#digest_digest) | Özet e-postaları | 27 |
| [`digest_tip`](#digest_tip) | Özet e-postalarındaki ipuçları | 4 |
| [`mail_group`](#mail_group) | E-posta grupları | 12 |
| [`mail_group_member`](#mail_group_member) | E-posta grubu üyeleri | 4 |
| [`mail_group_message`](#mail_group_message) | E-posta grubu mesajları | 6 |
| [`mail_group_moderation`](#mail_group_moderation) | E-posta grubunda her zaman izin verilen veya engellenen adresler | 3 |
| [`mail_ice_server`](#mail_ice_server) | Görüntülü görüşme bağlantı sunucuları | 4 |
| [`mail_call_artifact`](#mail_call_artifact) | Görüşme kayıtları ve dökümleri | 5 |
| [`discuss_gif_favorite`](#discuss_gif_favorite) | Sık kullanılan hareketli görseller | 1 |
| [`discuss_voice_metadata`](#discuss_voice_metadata) | Sesli mesaj olan dosyalar | 1 |
| [`snailmail_letter`](#snailmail_letter) | Postayla gönderilen belgeler | 21 |
| [`sms_twilio_number`](#sms_twilio_number) | Twilio'daki gönderici numaralar | 4 |

## mail_message

Mesajlar, notlar ve e-postalar

> Odoo modeli `mail.message`, `mail` modülüyle gelir.

> Belge altındaki bütün yazışmalar buradadır. Belgeye `model` ve `res_id` ile bağlanır: satış siparişi için `model = 'sale.order'`.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `date` | timestamp |  | Tarih |
| `subject` | varchar |  | Konu |
| `body` | text |  | İçerik |
| `parent_id` | integer |  | Yanıtladığı mesaj |
| `model` | varchar |  | Bağlı kaydın modeli |
| `res_id` | integer |  | Bağlı kaydın numarası |
| `record_company_id` | integer |  | Bağlı kaydın şirketi |
| `message_type` | varchar |  | Tür (email: Gelen e-posta, comment: Yorum, email_outgoing: Giden e-posta, notification: Sistem bildirimi, auto_comment: Otomatik ileti, out_of_office: Ofis dışı yanıtı, user_notification: Kullanıcıya özel bildirim, tracking: Değişiklik kaydı, sms: SMS, snailmail: Posta) |
| `subtype_id` | integer |  | Alt tür |
| `mail_activity_type_id` | integer |  | Aktivite türü |
| `is_internal` | boolean |  | Yalnızca çalışanlara mı görünür? |
| `author_id` | integer |  | Yazan (cari kart) |
| `author_guest_id` | integer |  | Yazan misafir |
| `message_id` | varchar |  | E-postanın teknik kimliği |
| `pinned_at` | timestamp |  | Sabitlendiği zaman |
| `incoming_email_to` | text |  | Gelen e-postanın alıcıları |
| `incoming_email_cc` | varchar |  | Gelen e-postanın bilgi alıcıları |
| `outgoing_email_to` | varchar |  | Giden e-postanın ek alıcıları |
| `record_alias_domain_id` | integer |  | Bağlı kaydın e-posta alan adı |
| `reply_to_force_new` | boolean |  | Yanıtlar ayrı kayıt mı açsın? |
| `email_add_signature` | boolean |  | İmza eklensin mi? |
| `source_template_id` | integer |  | Mesajı üreten e-posta şablonu [`mail_tracking` modülü] |
| `source_view_id` | integer |  | Mesajı üreten görünüm [`mail_tracking` modülü] |
| `source_sms_template_id` | integer |  | Mesajı üreten SMS şablonu [`mail_tracking_sms` modülü] |
| `source_mailing_id` | integer |  | Mesajı üreten toplu gönderim [`mail_tracking_mass_mailing` modülü] |
| `email_from` | varchar |  | Gönderen e-posta adresi |
| `reply_to` | varchar |  | Yanıt adresi |
| `mail_server_id` | integer |  | Giden e-posta sunucusu |
| `email_layout_xmlid` | varchar |  | E-posta tasarımının teknik kimliği |

**Boş olamaz:** `message_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `record_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `subtype_id` | [`mail_message_subtype`](#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |
| `mail_activity_type_id` | [`mail_activity_type`](#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `author_guest_id` | [`mail_guest`](#mail_guest) | `mail_guest.id` alanına eşit |
| `record_alias_domain_id` | [`mail_alias_domain`](#mail_alias_domain) | `mail_alias_domain.id` alanına eşit |
| `source_template_id` | [`mail_template`](#mail_template) | `mail_template.id` alanına eşit |
| `source_view_id` | [`ir_ui_view`](24-sistem.md#ir_ui_view) | `ir_ui_view.id` alanına eşit |
| `source_sms_template_id` | [`sms_template`](#sms_template) | `sms_template.id` alanına eşit |
| `source_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | `ir_mail_server.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`message_attachment_rel`](25-iliski-tablolari.md#message_attachment_rel) (`message_id`, `attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment)); [`mail_message_res_partner_rel`](25-iliski-tablolari.md#mail_message_res_partner_rel) (`mail_message_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`mail_message_res_partner_cc_rel`](25-iliski-tablolari.md#mail_message_res_partner_cc_rel) (`mail_message_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`mail_message_res_partner_bookmarked_rel`](25-iliski-tablolari.md#mail_message_res_partner_bookmarked_rel) (`mail_message_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## mail_tracking_value

Belgelerde değişen alanların eski ve yeni değerleri

> Odoo modeli `mail.tracking.value`, `mail_tracking` modülüyle gelir.

> Yalnızca izlenen alanlar yazılır. Kimin değiştirdiği bağlı mesajdadır (`mail_message_id`). 20.0'da `mail_tracking` modülüne ayrıldı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `field_id` | integer |  | Değişen alan |
| `field_info` | jsonb |  | Silinen alanın bilgisi |
| `old_value_integer` | integer |  | Eski değer (sayı veya kayıt numarası) |
| `old_value_float` | double precision |  | Eski değer (ondalıklı) |
| `old_value_char` | varchar |  | Eski değer (metin veya kaydın adı) |
| `old_value_text` | text |  | Eski değer (uzun metin) |
| `old_value_datetime` | timestamp |  | Eski değer (tarih) |
| `new_value_integer` | integer |  | Yeni değer (sayı veya kayıt numarası) |
| `new_value_float` | double precision |  | Yeni değer (ondalıklı) |
| `new_value_char` | varchar |  | Yeni değer (metin veya kaydın adı) |
| `new_value_text` | text |  | Yeni değer (uzun metin) |
| `new_value_datetime` | timestamp |  | Yeni değer (tarih) |
| `mail_message_id` | integer |  | Mesaj kaydı |

**Boş olamaz:** `mail_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_message_subtype

Mesaj alt türleri

> Odoo modeli `mail.message.subtype`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `internal` | boolean |  | Yalnızca çalışanlara mı? |
| `hidden` | boolean |  | İzleyici ayarlarında gizli mi? |
| `res_model` | varchar |  | Geçerli olduğu model |
| `track_recipients` | boolean |  | Alıcılar mesajda gösterilsin mi? |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `parent_id` | integer |  | Üst kayıt |
| `relation_field` | varchar |  | Karşı modeldeki alanın adı |
| `default` | boolean |  | Varsayılan mı? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_id` | [`mail_message_subtype`](#mail_message_subtype) | `mail_message_subtype.id` alanına eşit |

## mail_notification

Mesajların alıcılara iletim durumu

> Odoo modeli `mail.notification`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `res_partner_id` | integer |  | Alıcı |
| `mail_email_address` | varchar |  | Alıcı e-posta adresi |
| `notification_type` | varchar |  | İletim yolu. Değerler: `inbox`, `email`, `sms`, `snail` |
| `notification_status` | varchar |  | Durum (ready: Gönderilecek, process: İşleniyor, pending: Gönderildi, sent: Teslim edildi, bounce: Geri döndü, exception: Hata, canceled: İptal) |
| `is_read` | boolean |  | Okundu mu? |
| `read_date` | timestamp |  | Okunma zamanı |
| `letter_id` | integer |  | Posta (mektup) kaydı [`snailmail` modülü] |
| `author_id` | integer |  | Yazan kişi |
| `mail_message_id` | integer |  | Mesaj kaydı |
| `mail_mail_id` | integer |  | Giden e-posta kaydı |
| `failure_type` | varchar |  | Hatanın türü |
| `failure_reason` | text |  | Hatanın açıklaması |
| `sms_id_int` | integer |  | SMS kaydının numarası; SMS silinse de kalır [`sms` modülü] |
| `sms_number` | varchar |  | SMS gönderilen numara [`sms` modülü] |

**Boş olamaz:** `notification_type`, `mail_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `letter_id` | [`snailmail_letter`](#snailmail_letter) | `snailmail_letter.id` alanına eşit |
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `mail_mail_id` | [`mail_mail`](#mail_mail) | `mail_mail.id` alanına eşit |

## mail_mail

Giden e-postalar

> Odoo modeli `mail.mail`, `mail` modülüyle gelir.

> Gönderilen e-postalar çoğunlukla silinir (`auto_delete`); geçmiş için `mail_message` tablosuna bakın.

> Odoo bu modelde `mail.message` alanlarını da gösterir, ama onlar bu tabloda değil, `mail_message_id` ile bağlı `mail_message` tablosundadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `state` | varchar |  | Durum (outgoing: Sırada, sent: Gönderildi, received: Alındı, exception: Gönderilemedi, cancel: İptal) |
| `mail_message_id` | integer |  | Mesaj kaydı |
| `headers` | text |  | E-posta başlıkları |
| `references` | text |  | Bağlı e-postaların kimlikleri |
| `is_notification` | boolean |  | Bildirim e-postası mı? |
| `fetchmail_server_id` | integer |  | Gelen e-posta sunucusu |
| `body_html` | text |  | HTML içerik |
| `email_to` | text |  | Alıcı adresleri |
| `failure_type` | varchar |  | Hatanın türü. Değerler: `unknown`, `mail_spam`, `mail_email_invalid`, `mail_email_missing`, `mail_from_invalid`, `mail_from_missing`, `mail_smtp`, `mail_bl`, `mail_optout`, `mail_dup` |
| `failure_reason` | text |  | Hatanın açıklaması |
| `auto_delete` | boolean |  | Gönderildikten sonra silinsin mi? |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `mailing_id` | integer |  | Toplu gönderim [`mass_mailing` modülü] |
| `email_cc` | varchar |  | Bilgi (CC) alıcıları |

**Boş olamaz:** `mail_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `fetchmail_server_id` | [`fetchmail_server`](#fetchmail_server) | `fetchmail_server.id` alanına eşit |
| `mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mail_mail_res_partner_rel`](25-iliski-tablolari.md#mail_mail_res_partner_rel) (`mail_mail_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`mail_mail_res_partner_cc_rel`](25-iliski-tablolari.md#mail_mail_res_partner_cc_rel) (`mail_mail_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## mail_followers

Belgeleri izleyen kişiler

> Odoo modeli `mail.followers`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | İzleyen |
| `res_model` | varchar |  | Belgenin modeli |
| `res_id` | integer |  | Belgenin numarası |

**Boş olamaz:** `partner_id`, `res_model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mail_followers_mail_message_subtype_rel`](25-iliski-tablolari.md#mail_followers_mail_message_subtype_rel) (`mail_followers_id`, `mail_message_subtype_id` → [`mail_message_subtype`](#mail_message_subtype))

## mail_activity

Yapılacak aktiviteler (arama, toplantı, hatırlatma)

> Odoo modeli `mail.activity`, `mail` modülüyle gelir.

> Tamamlanan aktiviteler arşivlenir (`active = false`).

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Yapacak kullanıcı |
| `summary` | varchar |  | Özet |
| `date_deadline` | date |  | Son tarih |
| `date_done` | date |  | Tamamlandığı tarih |
| `role_id` | integer |  | Yapacak rol |
| `automated` | boolean |  | Kendiliğinden mi oluştu? |
| `calendar_event_id` | integer |  | Takvim kaydı [`calendar` modülü] |
| `activity_template_id` | integer |  | Plandaki kaynağı |
| `user_tz` | varchar |  | Sorumlunun saat dilimi |
| `request_partner_id` | integer |  | İsteği yapan kişi (ör. kursa katılmak isteyen) [`website_slides` modülü] |
| `res_model_id` | integer |  | Bağlı kaydın modeli |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `res_id` | integer |  | Bağlı kaydın numarası; tablosunu model alanı söyler |
| `res_name` | varchar |  | Bağlı kaydın adı |
| `phone` | varchar |  | Telefon |
| `note` | text |  | Not |
| `feedback` | text |  | Geri bildirim |
| `technical_usage` | varchar |  | Teknik kullanım türü. Değerler: `none`, `hr_expiring_contract`, `hr_expiring_work_permit` |
| `activity_type_id` | integer |  | Aktivite türü |
| `activity_plan_id` | integer |  | Aktivite planı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `date_deadline`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | `res_role.id` alanına eşit |
| `calendar_event_id` | [`calendar_event`](20-takvim.md#calendar_event) | `calendar_event.id` alanına eşit |
| `activity_template_id` | [`mail_activity_plan_template`](#mail_activity_plan_template) | `mail_activity_plan_template.id` alanına eşit |
| `request_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `activity_type_id` | [`mail_activity_type`](#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `activity_plan_id` | [`mail_activity_plan`](#mail_activity_plan) | `mail_activity_plan.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`activity_attachment_rel`](25-iliski-tablolari.md#activity_attachment_rel) (`activity_id`, `attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment))

## mail_activity_type

Aktivite türleri

> Odoo modeli `mail.activity.type`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `category` | varchar |  | Özel davranış (default: Yok, upload_file: Belge yükleme, phonecall: Telefon, meeting: Toplantı) |
| `delay_unit` | varchar |  | Sürenin birimi (days: Gün, weeks: Hafta, months: Ay) |
| `suggested_next_type_id` | integer |  | Sonra önerilen tür |
| `default_user_id` | integer |  | Varsayılan sorumlu |
| `default_note` | jsonb |  | Varsayılan not [çevrilebilir] |
| `decoration_type` | varchar |  | Uyarı biçimi (warning: Uyarı, danger: Hata) |
| `default_role_id` | integer |  | Varsayılan rol |
| `kpi_provider_visibility` | varchar |  | Gösterge panosunda (none: Gösterme, own: Kendi aktiviteleri, all: Bütün aktiviteler) |
| `summary` | jsonb |  | Özet [çevrilebilir] |
| `delay_count` | integer |  | Süre |
| `delay_from` | varchar |  | Sürenin başladığı an. Değerler: `current_date`, `previous_activity` |
| `icon` | varchar |  | Simge |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `delay_unit`, `delay_from`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `suggested_next_type_id` | [`mail_activity_type`](#mail_activity_type) | `mail_activity_type.id` alanına eşit |
| `default_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `default_role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | `res_role.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mail_activity_rel`](25-iliski-tablolari.md#mail_activity_rel) (`recommended_id`, `activity_id` → [`mail_activity_type`](#mail_activity_type)); [`mail_activity_type_mail_template_rel`](25-iliski-tablolari.md#mail_activity_type_mail_template_rel) (`mail_activity_type_id`, `mail_template_id` → [`mail_template`](#mail_template))

## mail_activity_plan

Aktivite planları

> Odoo modeli `mail.activity.plan`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `res_model_id` | integer |  | Bağlı kaydın modeli |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `department_id` | integer |  | Departman [`hr` modülü] |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `res_model_id`, `res_model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `department_id` | [`hr_department`](14-calisan.md#hr_department) | `hr_department.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

## mail_activity_plan_template

Aktivite planının adımları

> Odoo modeli `mail.activity.plan.template`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `responsible_type` | varchar |  | Sorumlu (on_demand: Başlatırken sorulur, other: Belirli kullanıcı, role: Rol, manager: Yönetici, employee: Çalışan) |
| `plan_id` | integer |  | Plan |
| `delay_count` | integer |  | Süre |
| `delay_unit` | varchar |  | Sürenin birimi. Değerler: `days`, `weeks`, `months` |
| `delay_from` | varchar |  | Sürenin başladığı an. Değerler: `before_plan_date`, `after_plan_date` |
| `summary` | varchar |  | Özet |
| `responsible_id` | integer |  | Sorumlu |
| `role_id` | integer |  | Rol |
| `note` | text |  | Not |
| `sequence` | integer |  | Sıra |
| `activity_type_id` | integer |  | Aktivite türü |

**Boş olamaz:** `responsible_type`, `plan_id`, `delay_unit`, `delay_from`, `activity_type_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `plan_id` | [`mail_activity_plan`](#mail_activity_plan) | `mail_activity_plan.id` alanına eşit |
| `responsible_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `role_id` | [`res_role`](01-kisi-sirket-kullanici.md#res_role) | `res_role.id` alanına eşit |
| `activity_type_id` | [`mail_activity_type`](#mail_activity_type) | `mail_activity_type.id` alanına eşit |

## mail_template

E-posta şablonları

> Odoo modeli `mail.template`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Şablon adı [çevrilebilir] |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `model_id` | integer |  | Geçerli olduğu model |
| `use_default_to` | boolean |  | Varsayılan alıcılar kullanılsın mı? |
| `partner_to` | varchar |  | Alıcı cari kartlar |
| `ref_ir_act_window` | integer |  | Kenar menü işlemi |
| `scheduled_date` | varchar |  | Gönderim zamanı ifadesi |
| `partner_cc` | varchar |  | Bilgi alıcısı cari kartlar |
| `email_layout_force_header` | boolean |  | Üst bölüm her zaman eklensin mi? |
| `email_layout_force_footer` | boolean |  | Alt bölüm her zaman eklensin mi? |
| `template_fs` | varchar |  | Şablonun sıfırlanacağı dosya |
| `lang` | varchar |  | Dil |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `model` | varchar |  | Modelin teknik adı (ör. sale.order) |
| `subject` | jsonb |  | Konu [çevrilebilir] |
| `email_from` | varchar |  | Gönderen e-posta adresi |
| `email_to` | varchar |  | Alıcı adresleri |
| `reply_to` | varchar |  | Yanıt adresi |
| `body_html` | jsonb |  | HTML içerik [çevrilebilir] |
| `email_layout_xmlid` | varchar |  | E-posta tasarımının teknik kimliği |
| `mail_server_id` | integer |  | Giden e-posta sunucusu |
| `auto_delete` | boolean |  | Gönderildikten sonra silinsin mi? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `email_cc` | varchar |  | Bilgi (CC) alıcıları |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `ref_ir_act_window` | [`ir_act_window`](24-sistem.md#ir_act_window) | `ir_act_window.id` alanına eşit |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | `ir_mail_server.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`email_template_attachment_rel`](25-iliski-tablolari.md#email_template_attachment_rel) (`email_template_id`, `attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment)); [`mail_template_ir_actions_report_rel`](25-iliski-tablolari.md#mail_template_ir_actions_report_rel) (`mail_template_id`, `ir_actions_report_id` → [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml))

## mail_scheduled_message

İleri tarihli mesajlar

> Odoo modeli `mail.scheduled.message`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `is_note` | boolean |  | Not mu? |
| `composition_comment_option` | varchar |  | Biçim (reply_all: Hepsini yanıtla, forward: İlet) |
| `model` | varchar |  | Belgenin modeli |
| `send_context` | jsonb |  | Gönderimde kullanılacak ek bilgiler |
| `send_method` | varchar |  | Gönderim yolu (email: E-posta, sms: SMS) [`sms` modülü] |
| `subject` | varchar |  | Konu |
| `body` | text |  | İçerik |
| `scheduled_date` | timestamp |  | Planlanan zaman |
| `res_id` | integer |  | Bağlı kaydın numarası; tablosunu model alanı söyler |
| `author_id` | integer |  | Yazan kişi |
| `notification_parameters` | text |  | Bildirim ayarları |

**Boş olamaz:** `model`, `send_method`, `scheduled_date`, `res_id`, `author_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`scheduled_message_attachment_rel`](25-iliski-tablolari.md#scheduled_message_attachment_rel) (`scheduled_message_id`, `attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment)); [`mail_scheduled_message_res_partner_rel`](25-iliski-tablolari.md#mail_scheduled_message_res_partner_rel) (`mail_scheduled_message_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`mail_scheduled_message_res_partner_cc_rel`](25-iliski-tablolari.md#mail_scheduled_message_res_partner_cc_rel) (`mail_scheduled_message_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## mail_message_schedule

Bildirimi ertelenen mesajlar

> Odoo modeli `mail.message.schedule`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `scheduled_datetime` | timestamp |  | Gönderim zamanı |
| `mail_message_id` | integer |  | Mesaj kaydı |
| `notification_parameters` | text |  | Bildirim ayarları |

**Boş olamaz:** `scheduled_datetime`, `mail_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_message_reaction

Mesajlara verilen tepkiler

> Odoo modeli `mail.message.reaction`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Tepkiyi veren |
| `content` | varchar |  | Tepki simgesi |
| `guest_id` | integer |  | Misafir kullanıcı |
| `message_id` | integer |  | Mesaj |

**Boş olamaz:** `content`, `message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `guest_id` | [`mail_guest`](#mail_guest) | `mail_guest.id` alanına eşit |
| `message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_message_translation

Mesaj çevirileri

> Odoo modeli `mail.message.translation`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `source_lang` | varchar |  | Kaynak dil |
| `target_lang` | varchar |  | Hedef dil |
| `body` | text |  | İçerik |
| `message_id` | integer |  | Mesaj |

**Boş olamaz:** `source_lang`, `target_lang`, `body`, `message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_message_link_preview

Mesaj ile bağlantı önizlemesi eşlemesi

> Odoo modeli `mail.message.link.preview`, `mail` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `link_preview_id` | integer |  | Önizleme |
| `is_hidden` | boolean |  | Gizlendi mi? |
| `message_id` | integer |  | Mesaj |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `link_preview_id`, `message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `link_preview_id` | [`mail_link_preview`](#mail_link_preview) | `mail_link_preview.id` alanına eşit |
| `message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_link_preview

Bağlantı önizlemeleri

> Odoo modeli `mail.link.preview`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `source_url` | varchar |  | Adres |
| `og_title` | varchar |  | Başlık |
| `og_description` | text |  | Açıklama |
| `og_image` | varchar |  | Görsel adresi |
| `og_type` | varchar |  | İçerik türü |
| `og_site_name` | varchar |  | Site adı |
| `og_mimetype` | varchar |  | İçeriğin dosya türü |
| `image_mimetype` | varchar |  | Görselin dosya türü |

**Boş olamaz:** `source_url`

## mail_alias

E-posta takma adları (gelen e-postadan kayıt açma)

> Odoo modeli `mail.alias`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `alias_name` | varchar |  | Takma ad (@ işaretinin solu) |
| `alias_full_name` | varchar |  | Tam e-posta adresi |
| `alias_model_id` | integer |  | Açılacak kaydın modeli |
| `alias_defaults` | text |  | Açılan kaydın varsayılan değerleri |
| `alias_force_thread_id` | integer |  | Mesajların ekleneceği kayıt |
| `alias_parent_model_id` | integer |  | Sahibi olan model |
| `alias_parent_thread_id` | integer |  | Sahibi olan kayıt |
| `alias_contact` | varchar |  | Kimler yazabilir? (everyone: Herkes, partners: Kayıtlı kişiler, followers: İzleyenler, employees: Çalışanlar) |
| `alias_status` | varchar |  | Durum (not_tested: Denenmedi, valid: Geçerli, invalid: Geçersiz) |
| `alias_incoming_local` | boolean |  | Yalnızca @ işaretinin soluna mı bakılsın? |
| `alias_bounced_content` | jsonb |  | Reddedilen e-postaya gönderilen yanıt [çevrilebilir] |
| `alias_domain_id` | integer |  | E-posta alan adı |

**Boş olamaz:** `alias_model_id`, `alias_defaults`, `alias_contact`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `alias_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `alias_parent_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `alias_domain_id` | [`mail_alias_domain`](#mail_alias_domain) | `mail_alias_domain.id` alanına eşit |

## mail_alias_domain

E-posta alan adları

> Odoo modeli `mail.alias.domain`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Alan adı |
| `bounce_alias` | varchar |  | Geri dönen e-postaların adresi |
| `catchall_alias` | varchar |  | Yanıtların toplandığı adres |
| `default_from` | varchar |  | Varsayılan gönderen |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `bounce_alias`, `catchall_alias`

## mail_blacklist

Toplu e-posta gönderilmeyecek adresler

> Odoo modeli `mail.blacklist`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `email` | varchar |  | E-posta adresi |
| `opt_out_reason_id` | integer |  | Listeden çıkma nedeni [`mass_mailing` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `email`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `opt_out_reason_id` | [`mailing_subscription_optout`](23-anket-bulten.md#mailing_subscription_optout) | `mailing_subscription_optout.id` alanına eşit |

## mail_gateway_allowed

Hız sınırı uygulanmayan gönderenler

> Odoo modeli `mail.gateway.allowed`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `email` | varchar |  | E-posta adresi |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi |

**Boş olamaz:** `email`

## mail_canned_response

Hazır yanıtlar

> Odoo modeli `mail.canned.response`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `source` | varchar |  | Kısaltma |
| `substitution` | text |  | Yerine yazılan metin |
| `last_used` | timestamp |  | Son kullanım zamanı |
| `is_shared` | boolean |  | Paylaşılıyor mu? |

**Boş olamaz:** `source`, `substitution`

**Çoktan çoğa ilişki tabloları:** [`mail_canned_response_res_groups_rel`](25-iliski-tablolari.md#mail_canned_response_res_groups_rel) (`mail_canned_response_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups))

## mail_guest

Giriş yapmamış sohbet misafirleri

> Odoo modeli `mail.guest`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `country_id` | integer |  | Ülke |
| `email` | varchar |  | E-posta adresi |
| `lang` | varchar |  | Dil |
| `timezone` | varchar |  | Saat dilimi |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `name`, `access_token`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

## mail_presence

Kullanıcıların çevrim içi durumu

> Odoo modeli `mail.presence`, `mail` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `status` | varchar |  | Durum (online: Çevrim içi, away: Uzakta, offline: Çevrim dışı) |
| `last_poll` | timestamp |  | Son bağlantı zamanı |
| `last_presence` | timestamp |  | Son hareket zamanı |
| `guest_id` | integer |  | Misafir kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `guest_id` | [`mail_guest`](#mail_guest) | `mail_guest.id` alanına eşit |

## mail_poll

Kanal oylamaları

> Odoo modeli `mail.poll`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `poll_question` | varchar |  | Soru |
| `allow_multiple_options` | boolean |  | Birden çok seçim olur mu? |
| `poll_end_dt` | timestamp |  | Bitiş zamanı |
| `start_message_id` | integer |  | Oylamanın mesajı |
| `end_message_id` | integer |  | Oylama sonucunun mesajı |

**Boş olamaz:** `poll_question`, `start_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `start_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `end_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_poll_option

Oylama seçenekleri

> Odoo modeli `mail.poll.option`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `option_label` | varchar |  | Seçenek |
| `poll_id` | integer |  | Oylama |
| `option_emoji` | varchar |  | Seçeneğin simgesi |

**Boş olamaz:** `option_label`, `poll_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `poll_id` | [`mail_poll`](#mail_poll) | `mail_poll.id` alanına eşit |

## mail_poll_vote

Oylar

> Odoo modeli `mail.poll.vote`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `option_id` | integer |  | Seçenek |
| `guest_id` | integer |  | Misafir kullanıcı |

**Boş olamaz:** `option_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `option_id` | [`mail_poll_option`](#mail_poll_option) | `mail_poll_option.id` alanına eşit |
| `guest_id` | [`mail_guest`](#mail_guest) | `mail_guest.id` alanına eşit |

## mail_push

Gönderilecek anlık bildirimler

> Odoo modeli `mail.push`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_push_device_id` | integer |  | Cihaz |
| `payload` | text |  | İşlenecek veri |

**Boş olamaz:** `mail_push_device_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_push_device_id` | [`mail_push_device`](#mail_push_device) | `mail_push_device.id` alanına eşit |

## mail_push_device

Anlık bildirim alan cihazlar

> Odoo modeli `mail.push.device`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kullanıcının cari kartı |
| `endpoint` | varchar |  | Bildirim adresi |
| `keys` | varchar |  | Tarayıcının şifreleme anahtarları |
| `expiration_time` | timestamp |  | Geçerlilik bitişi |

**Boş olamaz:** `partner_id`, `endpoint`, `keys`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## fetchmail_server

Gelen e-posta sunucuları

> Odoo modeli `fetchmail.server`, `mail` modülüyle gelir.

> Parola içerir; dışa aktarmayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `date` | timestamp |  | Son çekme zamanı |
| `state` | varchar |  | Durum (draft: Onaysız, done: Onaylı) |
| `server` | varchar |  | Sunucu adresi |
| `port` | integer |  | Bağlantı noktası |
| `server_type` | varchar |  | Tür. Değerler: `imap`, `pop`, `local`, `gmail`, `outlook` |
| `user` | varchar |  | Kullanıcı adı |
| `object_id` | integer |  | Gelen e-postadan açılacak kayıt |
| `is_ssl` | boolean |  | SSL/TLS kullanılsın mı? |
| `attach` | boolean |  | Ekler saklansın mı? |
| `original` | boolean |  | Özgün e-posta saklansın mı? |
| `error_date` | timestamp |  | Son hata zamanı |
| `error_message` | text |  | Son hata |
| `google_gmail_refresh_token` | varchar |  | Gmail yenileme anahtarı (gizli) [`google_gmail` modülü] |
| `google_gmail_access_token` | varchar |  | Gmail erişim anahtarı (gizli) [`google_gmail` modülü] |
| `google_gmail_access_token_expiration` | integer |  | Gmail anahtarının bitişi (Unix zamanı) [`google_gmail` modülü] |
| `microsoft_outlook_refresh_token` | varchar |  | Outlook yenileme anahtarı (gizli) [`microsoft_outlook` modülü] |
| `microsoft_outlook_access_token` | varchar |  | Outlook erişim anahtarı (gizli) [`microsoft_outlook` modülü] |
| `microsoft_outlook_access_token_expiration` | integer |  | Outlook anahtarının bitişi (Unix zamanı) [`microsoft_outlook` modülü] |
| `configuration` | text |  | Yerel sunucu için kurulum örneği |
| `script` | varchar |  | Yerel sunucuda e-postayı aktaran betik |
| `password` | varchar |  | Parola (rapora almayın) |
| `priority` | integer |  | Öncelik |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `server_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `object_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |

## discuss_channel

Mesajlaşma kanalları ve sohbetler

> Odoo modeli `discuss.channel`, `mail` modülüyle gelir.

> Kanalın mesajları `mail_message` tablosunda `model = 'discuss.channel'` ile durur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kanal adı |
| `channel_type` | varchar |  | Tür (chat: Sohbet, channel: Kanal, group: Grup sohbeti, livechat: Canlı destek) |
| `description` | text |  | Açıklama |
| `is_readonly` | boolean |  | Salt okunur mu? |
| `parent_channel_id` | integer |  | Üst kanal |
| `from_message_id` | integer |  | Kanalın açıldığı mesaj |
| `group_public_id` | integer |  | Erişebilen yetki grubu |
| `default_display_mode` | varchar |  | Açılış görünümü (video_full_screen: Tam ekran görüntü) |
| `discuss_category_id` | integer |  | Kanal kategorisi |
| `member_indices` | varchar |  | Birleştirilmiş görselde yer alan üyeler |
| `sfu_channel_uuid` | varchar |  | Görüntülü görüşme sunucusundaki kanal kimliği |
| `sfu_server_url` | varchar |  | Görüntülü görüşme sunucusunun adresi |
| `livechat_lang_id` | integer |  | Canlı destek ziyaretçisinin dili [`im_livechat` modülü] |
| `livechat_end_dt` | timestamp |  | Canlı destek görüşmesinin bitişi; sürüyorsa boş [`im_livechat` modülü] |
| `livechat_channel_id` | integer |  | Canlı destek kanalı [`im_livechat` modülü] |
| `livechat_agent_requesting_help_history` | integer |  | Yardım isteyen temsilci [`im_livechat` modülü] |
| `livechat_agent_providing_help_history` | integer |  | Yardım eden temsilci [`im_livechat` modülü] |
| `livechat_note` | text |  | Canlı destek notu [`im_livechat` modülü] |
| `livechat_status` | varchar |  | Canlı destek durumu. Değerler: `in_progress`, `need_help` [`im_livechat` modülü] |
| `livechat_looking_for_help_since_dt` | timestamp |  | Yardımın istendiği zaman [`im_livechat` modülü] |
| `livechat_outcome` | varchar |  | Görüşmenin sonucu (no_answer: Yanıtlanmadı, no_agent: Temsilci yoktu, no_failure: Başarılı, escalated: Başkasına aktarıldı) [`im_livechat` modülü] |
| `livechat_start_hour` | double precision |  | Görüşmenin başladığı saat [`im_livechat` modülü] |
| `livechat_week_day` | varchar |  | Görüşmenin günü (0: Pazartesi, 1: Salı, 2: Çarşamba, 3: Perşembe, 4: Cuma, 5: Cumartesi, 6: Pazar) [`im_livechat` modülü] |
| `chatbot_current_step_id` | integer |  | Sohbet robotunun bulunduğu adım [`im_livechat` modülü] |
| `livechat_failure` | varchar |  | Başarısızlık nedeni (no_answer: Yanıtlanmadı, no_agent: Temsilci yoktu, no_failure: Sorun yok) [`im_livechat` modülü] |
| `livechat_is_escalated` | boolean |  | Başka temsilciye aktarıldı mı? [`im_livechat` modülü] |
| `livechat_rating` | varchar |  | Ziyaretçinin puanı (1: Memnun değil, 3: Orta, 5: Memnun) [`im_livechat` modülü] |
| `has_crm_lead` | boolean |  | Müşteri adayı oluştu mu? [`crm_livechat` modülü] |
| `is_pending_chat_request` | boolean |  | Temsilcinin başlattığı, ziyaretçinin henüz yanıtlamadığı sohbet mi? [`website_livechat` modülü] |
| `livechat_visitor_id` | integer |  | Site ziyaretçisi [`website_livechat` modülü] |
| `last_interest_dt` | timestamp |  | Son etkileşim zamanı |
| `uuid` | varchar | 50 | Benzersiz kimlik |
| `country_id` | integer |  | Ülke [`im_livechat` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `channel_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `parent_channel_id` | [`discuss_channel`](#discuss_channel) | `discuss_channel.id` alanına eşit |
| `from_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `group_public_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `discuss_category_id` | [`discuss_category`](#discuss_category) | `discuss_category.id` alanına eşit |
| `livechat_lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `livechat_channel_id` | [`im_livechat_channel`](29-canli-destek.md#im_livechat_channel) | `im_livechat_channel.id` alanına eşit |
| `livechat_agent_requesting_help_history` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | `im_livechat_channel_member_history.id` alanına eşit |
| `livechat_agent_providing_help_history` | [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history) | `im_livechat_channel_member_history.id` alanına eşit |
| `chatbot_current_step_id` | [`chatbot_script_step`](29-canli-destek.md#chatbot_script_step) | `chatbot_script_step.id` alanına eşit |
| `livechat_visitor_id` | [`website_visitor`](18-web-magaza.md#website_visitor) | `website_visitor.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`discuss_channel_res_groups_rel`](25-iliski-tablolari.md#discuss_channel_res_groups_rel) (`discuss_channel_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`discuss_channel_hr_department_rel`](25-iliski-tablolari.md#discuss_channel_hr_department_rel) (`discuss_channel_id`, `hr_department_id` → [`hr_department`](14-calisan.md#hr_department)); [`discuss_channel_im_livechat_expertise_rel`](25-iliski-tablolari.md#discuss_channel_im_livechat_expertise_rel) (`discuss_channel_id`, `im_livechat_expertise_id` → [`im_livechat_expertise`](29-canli-destek.md#im_livechat_expertise)); [`im_livechat_channel_member_history_discuss_channel_agent_rel`](25-iliski-tablolari.md#im_livechat_channel_member_history_discuss_channel_agent_rel) (`discuss_channel_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`im_livechat_channel_member_history_discuss_channel_bot_rel`](25-iliski-tablolari.md#im_livechat_channel_member_history_discuss_channel_bot_rel) (`discuss_channel_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner)); [`im_livechat_channel_member_history_discuss_channel_customer_rel`](25-iliski-tablolari.md#im_livechat_channel_member_history_discuss_channel_customer_rel) (`discuss_channel_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## discuss_channel_member

Kanal üyeleri

> Odoo modeli `discuss.channel.member`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Üye |
| `channel_role` | varchar |  | Rol (owner: Sahip, admin: Yönetici) |
| `seen_message_id` | integer |  | Son görülen mesaj |
| `last_seen_dt` | timestamp |  | Son görme zamanı |
| `mute_until_dt` | timestamp |  | Sessizde kalacağı zaman |
| `unpin_dt` | timestamp |  | Listeden kaldırdığı zaman |
| `custom_notifications` | varchar |  | Bildirim (all: Bütün mesajlar, mentions: Adı geçenler, no_notif: Yok) |
| `new_message_separator` | integer |  | Yeni mesajlar çizgisinin altındaki ilk mesajın numarası |
| `invitation_sent_dt` | timestamp |  | Davetin gönderildiği zaman |
| `rtc_inviting_session_id` | integer |  | Üyeyi görüşmeye çağıran oturum |
| `guest_id` | integer |  | Misafir kullanıcı |
| `channel_id` | integer |  | Mesajlaşma kanalı |
| `is_favorite` | boolean |  | Sık kullanılan mı? |
| `last_interest_dt` | timestamp |  | Son etkileşim zamanı |

**Boş olamaz:** `new_message_separator`, `channel_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `seen_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `rtc_inviting_session_id` | [`discuss_channel_rtc_session`](#discuss_channel_rtc_session) | `discuss_channel_rtc_session.id` alanına eşit |
| `guest_id` | [`mail_guest`](#mail_guest) | `mail_guest.id` alanına eşit |
| `channel_id` | [`discuss_channel`](#discuss_channel) | `discuss_channel.id` alanına eşit |

## discuss_category

Kanal kategorileri

> Odoo modeli `discuss.category`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## discuss_call_history

Sesli ve görüntülü görüşme geçmişi

> Odoo modeli `discuss.call.history`, `mail` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `start_dt` | timestamp |  | Başlangıç zamanı |
| `end_dt` | timestamp |  | Bitiş zamanı |
| `start_call_message_id` | integer |  | Görüşmenin mesajı |
| `channel_id` | integer |  | Mesajlaşma kanalı |

**Boş olamaz:** `start_dt`, `channel_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `start_call_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `channel_id` | [`discuss_channel`](#discuss_channel) | `discuss_channel.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`discuss_call_history_im_livechat_channel_member_history_rel`](25-iliski-tablolari.md#discuss_call_history_im_livechat_channel_member_history_rel) (`discuss_call_history_id`, `im_livechat_channel_member_history_id` → [`im_livechat_channel_member_history`](29-canli-destek.md#im_livechat_channel_member_history))

## discuss_channel_rtc_session

Süren görüşmelerin katılımcıları

> Odoo modeli `discuss.channel.rtc.session`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `channel_member_id` | integer |  | Kanal üyesi |
| `is_camera_on` | boolean |  | Kamera açık mı? |
| `is_muted` | boolean |  | Mikrofon kapalı mı? |
| `is_screen_sharing_on` | boolean |  | Ekran paylaşılıyor mu? |
| `is_deaf` | boolean |  | Gelen ses kapalı mı? |
| `channel_id` | integer |  | Mesajlaşma kanalı |

**Boş olamaz:** `channel_member_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `channel_member_id` | [`discuss_channel_member`](#discuss_channel_member) | `discuss_channel_member.id` alanına eşit |
| `channel_id` | [`discuss_channel`](#discuss_channel) | `discuss_channel.id` alanına eşit |

## discuss_channel_last_interest_update

Bekleyen kanal etkileşim güncellemeleri

> Odoo modeli `discuss.channel.last.interest.update`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | Mesajlaşma kanalı |
| `last_interest_dt` | timestamp |  | Son etkileşim zamanı |

**Boş olamaz:** `channel_id`, `last_interest_dt`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`discuss_channel`](#discuss_channel) | `discuss_channel.id` alanına eşit |

## res_users_settings_volumes

Görüşmelerde kullanıcı bazında ses ayarı

> Odoo modeli `res.users.settings.volumes`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Sesi ayarlanan kişi |
| `user_setting_id` | integer |  | Kullanıcı ayarı |
| `volume` | double precision |  | Ses düzeyi |
| `guest_id` | integer |  | Misafir kullanıcı |

**Boş olamaz:** `user_setting_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_setting_id` | [`res_users_settings`](01-kisi-sirket-kullanici.md#res_users_settings) | `res_users_settings.id` alanına eşit |
| `guest_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## bus_bus

Tarayıcılara giden anlık bildirim kuyruğu

> Odoo modeli `bus.bus`, `bus` modülüyle gelir.

> Kısa süre sonra kendiliğinden silinir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel` | varchar |  | Kanal |
| `message` | varchar |  | Mesaj |

## sms_sms

SMS kayıtları

> Odoo modeli `sms.sms`, `sms` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `number` | varchar |  | Telefon numarası |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `state` | varchar |  | Durum (outgoing: Sırada, process: İşleniyor, pending: Gönderildi, sent: Teslim edildi, error: Hata, canceled: İptal) |
| `body` | text |  | Mesaj metni |
| `to_delete` | boolean |  | Silinecek mi? |
| `sms_type` | varchar |  | Tür (marketing: Pazarlama, alert: Bilgilendirme) |
| `record_company_id` | integer |  | Gönderen şirket [`sms_twilio` modülü] |
| `uuid` | varchar |  | Benzersiz kimlik |
| `mail_message_id` | integer |  | Mesaj kaydı |
| `failure_type` | varchar |  | Hatanın türü |
| `mailing_id` | integer |  | Toplu gönderim [`mass_mailing_sms` modülü] |

**Boş olamaz:** `state`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `record_company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |
| `mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |

## sms_template

SMS şablonları

> Odoo modeli `sms.template`, `sms` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sidebar_action_id` | integer |  | Kenar menü işlemi |
| `template_fs` | varchar |  | Şablonun sıfırlanacağı dosya |
| `lang` | varchar |  | Dil |
| `model_id` | integer |  | Model kaydı |
| `model` | varchar |  | Modelin teknik adı (ör. sale.order) |
| `body` | jsonb |  | İçerik [çevrilebilir] |

**Boş olamaz:** `model_id`, `body`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sidebar_action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | `ir_act_window.id` alanına eşit |
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |

## sms_tracker

SMS ile bildirim ve gönderim izi eşlemesi

> Odoo modeli `sms.tracker`, `sms` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sms_uuid` | varchar |  | SMS kimliği |
| `mail_notification_id` | integer |  | Bildirim |
| `sms_twilio_sid` | varchar |  | Twilio'daki mesaj numarası [`sms_twilio` modülü] |
| `mailing_trace_id` | integer |  | Gönderim izi [`mass_mailing_sms` modülü] |

**Boş olamaz:** `sms_uuid`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_notification_id` | [`mail_notification`](#mail_notification) | `mail_notification.id` alanına eşit |
| `mailing_trace_id` | [`mailing_trace`](23-anket-bulten.md#mailing_trace) | `mailing_trace.id` alanına eşit |

## phone_blacklist

SMS gönderilmeyecek numaralar

> Odoo modeli `phone.blacklist`, `phone_validation` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `number` | varchar |  | Telefon numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `number`

## rating_rating

Müşteri puanları

> Odoo modeli `rating.rating`, `rating` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Puanı veren |
| `rating` | double precision |  | Puan |
| `rating_text` | varchar |  | Puanın karşılığı |
| `res_id` | integer |  | Puanlanan kaydın numarası |
| `rated_partner_id` | integer |  | Puanlanan kişi |
| `parent_res_model` | varchar |  | Üst kaydın modeli |
| `parent_res_id` | integer |  | Üst kaydın numarası |
| `consumed` | boolean |  | Puan verildi mi? |
| `rated_on` | timestamp |  | Puanlama zamanı |
| `publisher_comment` | text |  | Şirketin yanıtı [`portal_rating` modülü] |
| `parent_res_name` | varchar |  | Üst kaydın adı |
| `parent_res_model_id` | integer |  | Üst kaydın model kaydı |
| `publisher_id` | integer |  | Yanıtı yazan [`portal_rating` modülü] |
| `publisher_datetime` | timestamp |  | Yanıtın yazıldığı zaman [`portal_rating` modülü] |
| `res_name` | varchar |  | Bağlı kaydın adı |
| `res_model_id` | integer |  | Bağlı kaydın modeli |
| `res_model` | varchar |  | Bağlı kaydın model adı |
| `feedback` | text |  | Geri bildirim |
| `is_internal` | boolean |  | Yalnızca çalışanlara mı görünür? |
| `message_id` | integer |  | Mesaj |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `res_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `rated_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `parent_res_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `publisher_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `res_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## digest_digest

Özet e-postaları

> Odoo modeli `digest.digest`, `digest` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `state` | varchar |  | Durum (activated: Açık, deactivated: Kapalı) |
| `periodicity` | varchar |  | Sıklık (daily: Günlük, weekly: Haftalık, monthly: Aylık, quarterly: Üç aylık) |
| `next_run_date` | date |  | Sonraki gönderim tarihi |
| `kpi_res_users_connected` | boolean |  | Bağlanan kullanıcı sayısı gösterilsin mi? |
| `kpi_mail_message_total` | boolean |  | Mesaj sayısı gösterilsin mi? |
| `kpi_account_total_revenue` | boolean |  | Gelir gösterilsin mi? [`account` modülü] |
| `kpi_all_sale_total` | boolean |  | Satış toplamı gösterilsin mi? [`sale_management` modülü] |
| `kpi_crm_lead_created` | boolean |  | Yeni aday sayısı gösterilsin mi? [`crm` modülü] |
| `kpi_crm_opportunities_won` | boolean |  | Kazanılan fırsatlar gösterilsin mi? [`crm` modülü] |
| `kpi_nbr_of_registrations` | boolean |  | Etkinlik kayıtları gösterilsin mi? [`event` modülü] |
| `kpi_livechat_rating` | boolean |  | Canlı destek memnuniyeti gösterilsin mi? [`im_livechat` modülü] |
| `kpi_livechat_conversations` | boolean |  | Canlı destek görüşme sayısı gösterilsin mi? [`im_livechat` modülü] |
| `kpi_livechat_response` | boolean |  | Canlı destek yanıt süresi gösterilsin mi? [`im_livechat` modülü] |
| `kpi_project_task_opened` | boolean |  | Açık görevler gösterilsin mi? [`project` modülü] |
| `kpi_stock_delivery_count` | boolean |  | Sevkiyat sayısı gösterilsin mi? [`stock` modülü] |
| `kpi_stock_receipt_count` | boolean |  | Teslim alma sayısı gösterilsin mi? [`stock` modülü] |
| `kpi_nbr_of_answers` | boolean |  | Anket katılımcı sayısı gösterilsin mi? [`survey` modülü] |
| `kpi_nbr_of_certified_participants` | boolean |  | Sertifika alan sayısı gösterilsin mi? [`survey` modülü] |
| `kpi_website_visitor_count` | boolean |  | Site ziyaretçi sayısı gösterilsin mi? [`website` modülü] |
| `kpi_website_track_count` | boolean |  | İzlenen sayfa sayısı gösterilsin mi? [`website` modülü] |
| `kpi_hr_recruitment_new_colleagues` | boolean |  | Yeni çalışan sayısı gösterilsin mi? [`hr_recruitment` modülü] |
| `kpi_pos_total` | boolean |  | Kasa satışı gösterilsin mi? [`point_of_sale` modülü] |
| `kpi_nbr_of_certified_attendees` | boolean |  | Kursta sertifika alan sayısı gösterilsin mi? [`website_slides` modülü] |
| `kpi_nbr_of_new_attendees` | boolean |  | Yeni kurs katılımcısı sayısı gösterilsin mi? [`website_slides` modülü] |
| `kpi_website_sale_total` | boolean |  | Mağaza satışı gösterilsin mi? [`website_sale` modülü] |
| `company_id` | integer |  | Şirket |

**Boş olamaz:** `name`, `periodicity`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`digest_digest_res_users_rel`](25-iliski-tablolari.md#digest_digest_res_users_rel) (`digest_digest_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## digest_tip

Özet e-postalarındaki ipuçları

> Odoo modeli `digest.tip`, `digest` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `tip_description` | jsonb |  | İpucu [çevrilebilir] |
| `group_id` | integer |  | Yetki grubu |
| `sequence` | integer |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`digest_tip_res_users_rel`](25-iliski-tablolari.md#digest_tip_res_users_rel) (`digest_tip_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## mail_group

E-posta grupları

> Odoo modeli `mail.group`, `mail_group` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Grup adı [çevrilebilir] |
| `is_closed` | boolean |  | Kapatıldı mı? |
| `moderation` | boolean |  | Mesajlar onaydan geçsin mi? |
| `moderation_notify` | boolean |  | Onay bekleyene bildirim gönderilsin mi? |
| `moderation_notify_msg` | text |  | Onay bildirimi metni |
| `moderation_guidelines` | boolean |  | Yeni üyelere kurallar gönderilsin mi? |
| `moderation_guidelines_msg` | text |  | Kurallar metni |
| `access_mode` | varchar |  | Kimler görür? (public: Herkes, members: Üyeler, groups: Seçilen yetki grubu) |
| `access_group_id` | integer |  | Erişebilen yetki grubu |
| `alias_id` | integer |  | Bağlı e-posta takma adı |
| `description` | text |  | Açıklama |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `access_mode`, `alias_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `access_group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `alias_id` | [`mail_alias`](#mail_alias) | `mail_alias.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mail_group_moderator_rel`](25-iliski-tablolari.md#mail_group_moderator_rel) (`mail_group_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## mail_group_member

E-posta grubu üyeleri

> Odoo modeli `mail.group.member`, `mail_group` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Üyenin cari kartı |
| `mail_group_id` | integer |  | E-posta grubu |
| `email` | varchar |  | E-posta adresi |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi |

**Boş olamaz:** `mail_group_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `mail_group_id` | [`mail_group`](#mail_group) | `mail_group.id` alanına eşit |

## mail_group_message

E-posta grubu mesajları

> Odoo modeli `mail.group.message`, `mail_group` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_group_id` | integer |  | E-posta grubu |
| `email_from_normalized` | varchar |  | Gönderenin sadeleştirilmiş adresi |
| `group_message_parent_id` | integer |  | Yanıtladığı mesaj |
| `moderation_status` | varchar |  | Durum (pending_moderation: Onay bekliyor, accepted: Kabul edildi, rejected: Reddedildi) |
| `moderator_id` | integer |  | Onaylayan |
| `mail_message_id` | integer |  | Mesaj kaydı |

**Boş olamaz:** `mail_group_id`, `moderation_status`, `mail_message_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_group_id` | [`mail_group`](#mail_group) | `mail_group.id` alanına eşit |
| `group_message_parent_id` | [`mail_group_message`](#mail_group_message) | `mail_group_message.id` alanına eşit |
| `moderator_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `mail_message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## mail_group_moderation

E-posta grubunda her zaman izin verilen veya engellenen adresler

> Odoo modeli `mail.group.moderation`, `mail_group` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mail_group_id` | integer |  | E-posta grubu |
| `status` | varchar |  | Kural (allow: İzin ver, ban: Engelle) |
| `email` | varchar |  | E-posta adresi |

**Boş olamaz:** `mail_group_id`, `status`, `email`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_group_id` | [`mail_group`](#mail_group) | `mail_group.id` alanına eşit |

## mail_ice_server

Görüntülü görüşme bağlantı sunucuları

> Odoo modeli `mail.ice.server`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `server_type` | varchar |  | Tür (stun: STUN, turn: TURN) |
| `uri` | varchar |  | Adres |
| `username` | varchar |  | Kullanıcı adı |
| `credential` | varchar |  | Parola (sorgulamayın) |

**Boş olamaz:** `server_type`, `uri`

## mail_call_artifact

Görüşme kayıtları ve dökümleri

> Odoo modeli `mail.call.artifact`, `mail` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_call_history_id` | integer |  | Görüşme |
| `recording_started_by_id` | integer |  | Kaydı başlatan |
| `recording_upload_pending` | boolean |  | Kayıt yüklenmeyi bekliyor mu? |
| `start_ms` | integer |  | Bölümün başlangıcı (milisaniye) |
| `end_ms` | integer |  | Bölümün bitişi (milisaniye) |

**Boş olamaz:** `start_ms`, `end_ms`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_call_history_id` | [`discuss_call_history`](#discuss_call_history) | `discuss_call_history.id` alanına eşit |
| `recording_started_by_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## discuss_gif_favorite

Sık kullanılan hareketli görseller

> Odoo modeli `discuss.gif.favorite`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tenor_gif_id` | varchar |  | Görselin Tenor'daki numarası |

**Boş olamaz:** `tenor_gif_id`

## discuss_voice_metadata

Sesli mesaj olan dosyalar

> Odoo modeli `discuss.voice.metadata`, `mail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `attachment_id` | integer |  | Dosya |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |

## snailmail_letter

Postayla gönderilen belgeler

> Odoo modeli `snailmail.letter`, `snailmail` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Alıcı |
| `state` | varchar |  | Durum (pending: Sırada, process: İşleniyor, sent: Gönderildi, error: Hata, canceled: İptal) |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `model` | varchar |  | Belgenin modeli |
| `res_id` | integer |  | Belgenin numarası |
| `report_template` | integer |  | Yazdırılan rapor |
| `attachment_id` | integer |  | Dosya |
| `cover` | boolean |  | Kapak sayfası var mı? |
| `duplex` | boolean |  | İki yüzlü mü? |
| `color` | boolean |  | Renkli mi? |
| `error_code` | varchar |  | Hata kodu |
| `info_msg` | text |  | Bilgi mesajı |
| `letter_uid` | varchar |  | Posta hizmetindeki numara |
| `street` | varchar |  | Adres |
| `street2` | varchar |  | Adres 2 |
| `zip` | varchar |  | Posta kodu |
| `city` | varchar |  | Şehir veya ilçe |
| `state_id` | integer |  | İl |
| `country_id` | integer |  | Ülke |
| `company_id` | integer |  | Şirket |
| `message_id` | integer |  | Mesaj |

**Boş olamaz:** `partner_id`, `state`, `model`, `res_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `report_template` | [`ir_act_report_xml`](24-sistem.md#ir_act_report_xml) | `ir_act_report_xml.id` alanına eşit |
| `attachment_id` | [`ir_attachment`](24-sistem.md#ir_attachment) | `ir_attachment.id` alanına eşit |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
| `message_id` | [`mail_message`](#mail_message) | `mail_message.id` alanına eşit |

## sms_twilio_number

Twilio'daki gönderici numaralar

> Odoo modeli `sms.twilio.number`, `sms_twilio` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `number` | varchar |  | Telefon numarası |
| `country_id` | integer |  | Ülke |
| `company_id` | integer |  | Şirket |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `number`, `country_id`, `company_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |
