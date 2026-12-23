# Canlı Destek Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`im_livechat_channel`](#im_livechat_channel) | Canlı destek kanalları | 11 |
| [`im_livechat_channel_rule`](#im_livechat_channel_rule) | Canlı desteğin sayfalarda görünme kuralları | 7 |
| [`im_livechat_channel_member_history`](#im_livechat_channel_member_history) | Canlı destek görüşmelerinin katılımcı geçmişi | 13 |
| [`im_livechat_expertise`](#im_livechat_expertise) | Canlı destek temsilcilerinin uzmanlıkları | 2 |
| [`chatbot_script`](#chatbot_script) | Sohbet robotları | 3 |
| [`chatbot_script_step`](#chatbot_script_step) | Sohbet robotunun adımları | 5 |
| [`chatbot_script_answer`](#chatbot_script_answer) | Sohbet robotunun yanıt seçenekleri | 4 |
| [`chatbot_message`](#chatbot_message) | Sohbet robotu görüşmelerindeki yanıtlar | 6 |

## im_livechat_channel

Canlı destek kanalları

> Odoo modeli `im_livechat.channel`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kanal adı |
| `button_text` | jsonb |  | Düğmenin yazısı [çevrilebilir] |
| `default_message` | jsonb |  | Karşılama mesajı [çevrilebilir] |
| `header_background_color` | varchar |  | Pencere başlığının rengi |
| `title_color` | varchar |  | Pencere başlığının yazı rengi |
| `button_background_color` | varchar |  | Düğme rengi |
| `button_text_color` | varchar |  | Düğmenin yazı rengi |
| `max_sessions_mode` | varchar |  | Temsilci başına görüşme (unlimited: Sınırsız, limited: Sınırlı) |
| `max_sessions` | integer |  | Temsilci başına en çok görüşme |
| `block_assignment_during_call` | boolean |  | Sesli görüşmedeki temsilciye sohbet verilmesin mi? |
| `review_link` | varchar |  | Memnun ziyaretçiye gösterilen değerlendirme adresi |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`im_livechat_channel_im_user`](25-iliski-tablolari.md#im_livechat_channel_im_user) (`channel_id`, `user_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## im_livechat_channel_rule

Canlı desteğin sayfalarda görünme kuralları

> Odoo modeli `im_livechat.channel.rule`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `channel_id` | integer |  | Canlı destek kanalı |
| `regex_url` | varchar |  | Kuralın geçerli olduğu adres kalıbı |
| `action` | varchar |  | Düğme (display_button: Göster, display_button_and_text: Uyarıyla göster, auto_popup: Kendiliğinden aç, hide_button: Gizle) |
| `auto_popup_timer` | integer |  | Kendiliğinden açılma süresi (saniye) |
| `chatbot_script_id` | integer |  | Sohbet robotu |
| `chatbot_enabled_condition` | varchar |  | Robotun çalışması (always: Her zaman, only_if_no_operator: Temsilci yoksa, only_if_operator: Temsilci varsa) |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `action`, `chatbot_enabled_condition`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `channel_id` | [`im_livechat_channel`](#im_livechat_channel) | `im_livechat_channel.id` alanına eşit |
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | `chatbot_script.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`im_livechat_channel_country_rel`](25-iliski-tablolari.md#im_livechat_channel_country_rel) (`channel_id`, `country_id` → [`res_country`](01-kisi-sirket-kullanici.md#res_country))

## im_livechat_channel_member_history

Canlı destek görüşmelerinin katılımcı geçmişi

> Odoo modeli `im_livechat.channel.member.history`, `im_livechat` modülüyle gelir.

> Görüşmenin kendisi `discuss_channel` tablosunda `channel_type = 'livechat'` kaydıdır. Temsilci süresi ve yanıt hızı raporları bu tablodan çıkar.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Katılımcının cari kartı |
| `channel_id` | integer |  | Görüşme |
| `member_id` | integer |  | Kanal üyesi kaydı |
| `livechat_member_type` | varchar |  | Katılımcı türü (agent: Temsilci, visitor: Ziyaretçi, bot: Sohbet robotu) |
| `guest_id` | integer |  | Misafir ziyaretçi |
| `chatbot_script_id` | integer |  | Sohbet robotu |
| `session_duration_hour` | double precision |  | Görüşme süresi (saat) |
| `rating` | varchar |  | Ziyaretçinin puanı (1: Memnun değil, 3: Orta, 5: Memnun) |
| `has_call` | double precision |  | Sesli görüşme oranı (1: Var, 0: Yok) |
| `call_duration_hour` | double precision |  | Sesli görüşme süresi (saat) |
| `message_count` | integer |  | Mesaj sayısı |
| `help_status` | varchar |  | Yardım durumu (requested: İstedi, provided: Yardım etti) |
| `response_time_hour` | double precision |  | İlk yanıt süresi (saat) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `member_id` | [`discuss_channel_member`](21-mesajlasma.md#discuss_channel_member) | `discuss_channel_member.id` alanına eşit |
| `guest_id` | [`mail_guest`](21-mesajlasma.md#mail_guest) | `mail_guest.id` alanına eşit |
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | `chatbot_script.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`discuss_call_history_im_livechat_channel_member_history_rel`](25-iliski-tablolari.md#discuss_call_history_im_livechat_channel_member_history_rel) (`im_livechat_channel_member_history_id`, `discuss_call_history_id` → [`discuss_call_history`](21-mesajlasma.md#discuss_call_history)); [`im_livechat_channel_member_history_im_livechat_expertise_rel`](25-iliski-tablolari.md#im_livechat_channel_member_history_im_livechat_expertise_rel) (`im_livechat_channel_member_history_id`, `im_livechat_expertise_id` → [`im_livechat_expertise`](#im_livechat_expertise))

## im_livechat_expertise

Canlı destek temsilcilerinin uzmanlıkları

> Odoo modeli `im_livechat.expertise`, `im_livechat` modülüyle gelir.

> 19.0'da geldi, 18.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## chatbot_script

Sohbet robotları

> Odoo modeli `chatbot.script`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `title` | jsonb |  | Robotun adı [çevrilebilir] |
| `operator_partner_id` | integer |  | Robotun mesajlaşmada görünen kişisi |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `title`, `operator_partner_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `operator_partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |

## chatbot_script_step

Sohbet robotunun adımları

> Odoo modeli `chatbot.script.step`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `message` | jsonb |  | Gönderilen mesaj [çevrilebilir] |
| `chatbot_script_id` | integer |  | Sohbet robotu |
| `step_type` | varchar |  | Adım türü (text: Metin, question_selection: Seçmeli soru, question_email: E-posta sorusu, question_phone: Telefon sorusu, forward_operator: Temsilciye aktarma, free_input_single: Tek satır yanıt, free_input_multi: Çok satır yanıt, create_lead: Müşteri adayı açma) |
| `crm_team_id` | integer |  | Müşteri adayının verileceği satış ekibi [`crm_livechat` modülü] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `chatbot_script_id`, `step_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chatbot_script_id` | [`chatbot_script`](#chatbot_script) | `chatbot_script.id` alanına eşit |
| `crm_team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`chatbot_script_answer_chatbot_script_step_rel`](25-iliski-tablolari.md#chatbot_script_answer_chatbot_script_step_rel) (`chatbot_script_step_id`, `chatbot_script_answer_id` → [`chatbot_script_answer`](#chatbot_script_answer)); [`chatbot_script_step_im_livechat_expertise_rel`](25-iliski-tablolari.md#chatbot_script_step_im_livechat_expertise_rel) (`chatbot_script_step_id`, `im_livechat_expertise_id` → [`im_livechat_expertise`](#im_livechat_expertise))

## chatbot_script_answer

Sohbet robotunun yanıt seçenekleri

> Odoo modeli `chatbot.script.answer`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Seçenek [çevrilebilir] |
| `redirect_link` | varchar |  | Seçilince açılan adres |
| `script_step_id` | integer |  | Bağlı olduğu adım |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `script_step_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `script_step_id` | [`chatbot_script_step`](#chatbot_script_step) | `chatbot_script_step.id` alanına eşit |

## chatbot_message

Sohbet robotu görüşmelerindeki yanıtlar

> Odoo modeli `chatbot.message`, `im_livechat` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `discuss_channel_id` | integer |  | Görüşme |
| `mail_message_id` | integer |  | Mesaj |
| `script_step_id` | integer |  | Robotun adımı |
| `user_script_answer_id` | integer |  | Seçilen yanıt |
| `user_raw_script_answer_id` | integer |  | Seçilen yanıtın numarası; seçenek silinse de kalır |
| `user_raw_answer` | text |  | Yazılan yanıt |

**Boş olamaz:** `discuss_channel_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `discuss_channel_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `mail_message_id` | [`mail_message`](21-mesajlasma.md#mail_message) | `mail_message.id` alanına eşit |
| `script_step_id` | [`chatbot_script_step`](#chatbot_script_step) | `chatbot_script_step.id` alanına eşit |
| `user_script_answer_id` | [`chatbot_script_answer`](#chatbot_script_answer) | `chatbot_script_answer.id` alanına eşit |
