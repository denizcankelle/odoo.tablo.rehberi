# Oyunlaştırma Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`gamification_challenge`](#gamification_challenge) | Yarışmalar (hedef kümeleri) | 22 |
| [`gamification_challenge_line`](#gamification_challenge_line) | Yarışmanın hedefleri | 4 |
| [`gamification_goal`](#gamification_goal) | Kullanıcıların hedefleri | 13 |
| [`gamification_goal_definition`](#gamification_goal_definition) | Hedef tanımları | 17 |
| [`gamification_badge`](#gamification_badge) | Rozetler | 11 |
| [`gamification_badge_user`](#gamification_badge_user) | Kullanıcılara verilen rozetler | 7 |
| [`gamification_karma_rank`](#gamification_karma_rank) | Puan rütbeleri | 4 |
| [`gamification_karma_tracking`](#gamification_karma_tracking) | Kullanıcı puan hareketleri | 8 |

## gamification_challenge

Yarışmalar (hedef kümeleri)

> Odoo modeli `gamification.challenge`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Yarışma adı [çevrilebilir] |
| `state` | varchar |  | Durum (draft: Taslak, inprogress: Sürüyor, done: Bitti) |
| `manager_id` | integer |  | Sorumlu |
| `user_domain` | varchar |  | Katılımcıları seçen süzgeç |
| `period` | varchar |  | Tekrarı (once: Bir kez, daily: Günlük, weekly: Haftalık, monthly: Aylık, yearly: Yıllık) |
| `start_date` | date |  | Başlangıç tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `reward_id` | integer |  | Hedefe ulaşan herkese verilen rozet |
| `reward_first_id` | integer |  | Birinciye verilen rozet |
| `reward_second_id` | integer |  | İkinciye verilen rozet |
| `reward_third_id` | integer |  | Üçüncüye verilen rozet |
| `reward_failure` | boolean |  | Hedefe ulaşılmasa da en iyilere rozet verilsin mi? |
| `reward_realtime` | boolean |  | Rozet hedefe ulaşılınca hemen verilsin mi? |
| `visibility_mode` | varchar |  | Gösterim (personal: Kişisel, ranking: Sıralama tablosu) |
| `report_message_frequency` | varchar |  | Rapor sıklığı (never: Yok, onchange: Değişince, daily: Günlük, weekly: Haftalık, monthly: Aylık, yearly: Yıllık) |
| `report_message_group_id` | integer |  | Raporun gönderildiği kanal |
| `report_template_id` | integer |  | Rapor e-posta şablonu |
| `remind_update_delay` | integer |  | Güncellenmeyen hedefin hatırlatılacağı gün sayısı |
| `last_report_date` | date |  | Son rapor tarihi |
| `next_report_date` | date |  | Sonraki rapor tarihi |
| `challenge_category` | varchar |  | Göründüğü yer (hr: İnsan kaynakları, other: Ayarlar, certification: Sertifikalar, forum: Forum, slides: E-öğrenme) |
| `description` | jsonb |  | Açıklama [çevrilebilir] |

**Boş olamaz:** `name`, `state`, `period`, `visibility_mode`, `report_message_frequency`, `report_template_id`, `challenge_category`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `manager_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `reward_id` | [`gamification_badge`](#gamification_badge) | `gamification_badge.id` alanına eşit |
| `reward_first_id` | [`gamification_badge`](#gamification_badge) | `gamification_badge.id` alanına eşit |
| `reward_second_id` | [`gamification_badge`](#gamification_badge) | `gamification_badge.id` alanına eşit |
| `reward_third_id` | [`gamification_badge`](#gamification_badge) | `gamification_badge.id` alanına eşit |
| `report_message_group_id` | [`discuss_channel`](21-mesajlasma.md#discuss_channel) | `discuss_channel.id` alanına eşit |
| `report_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`gamification_challenge_users_rel`](25-iliski-tablolari.md#gamification_challenge_users_rel) (`gamification_challenge_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`gamification_invited_user_ids_rel`](25-iliski-tablolari.md#gamification_invited_user_ids_rel) (`gamification_challenge_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## gamification_challenge_line

Yarışmanın hedefleri

> Odoo modeli `gamification.challenge.line`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `challenge_id` | integer |  | Yarışma |
| `definition_id` | integer |  | Hedef tanımı |
| `target_goal` | double precision |  | Hedef değer |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `challenge_id`, `definition_id`, `target_goal`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | `gamification_challenge.id` alanına eşit |
| `definition_id` | [`gamification_goal_definition`](#gamification_goal_definition) | `gamification_goal_definition.id` alanına eşit |

## gamification_goal

Kullanıcıların hedefleri

> Odoo modeli `gamification.goal`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `state` | varchar |  | Durum (draft: Taslak, inprogress: Sürüyor, reached: Ulaşıldı, failed: Ulaşılamadı, canceled: İptal) |
| `user_id` | integer |  | Kullanıcı |
| `definition_id` | integer |  | Hedef tanımı |
| `line_id` | integer |  | Yarışma satırı |
| `challenge_id` | integer |  | Yarışma |
| `start_date` | date |  | Başlangıç tarihi |
| `end_date` | date |  | Bitiş tarihi |
| `target_goal` | double precision |  | Hedef değer |
| `current` | double precision |  | Ulaşılan değer |
| `to_update` | boolean |  | Elle güncellenmesi gerekiyor mu? |
| `closed` | boolean |  | Kapandı mı? |
| `remind_update_delay` | integer |  | Hatırlatma süresi (gün) |
| `last_update` | date |  | Son güncelleme tarihi |

**Boş olamaz:** `state`, `user_id`, `definition_id`, `target_goal`, `current`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `definition_id` | [`gamification_goal_definition`](#gamification_goal_definition) | `gamification_goal_definition.id` alanına eşit |
| `line_id` | [`gamification_challenge_line`](#gamification_challenge_line) | `gamification_challenge_line.id` alanına eşit |
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | `gamification_challenge.id` alanına eşit |

## gamification_goal_definition

Hedef tanımları

> Odoo modeli `gamification.goal.definition`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Hedef adı [çevrilebilir] |
| `monetary` | boolean |  | Değer para mı? |
| `suffix` | jsonb |  | Birim (ör. adet) [çevrilebilir] |
| `computation_mode` | varchar |  | Hesaplama (manually: Elle, count: Kayıt sayısı, sum: Alan toplamı, python: Python kodu) |
| `display_mode` | varchar |  | Gösterim (progress: İlerleme, boolean: Yapıldı veya yapılmadı) |
| `model_id` | integer |  | Ölçülen model |
| `field_id` | integer |  | Toplanan alan |
| `field_date_id` | integer |  | Dönemi belirleyen tarih alanı |
| `domain` | varchar |  | Kayıt süzgeci |
| `batch_mode` | boolean |  | Bütün kullanıcılar tek sorguyla mı hesaplanır? |
| `batch_distinctive_field` | integer |  | Kaydın hangi kullanıcıya ait olduğunu gösteren alan |
| `batch_user_expression` | varchar |  | Bu alanla karşılaştırılan kullanıcı ifadesi |
| `compute_code` | text |  | Python hesaplama kodu |
| `condition` | varchar |  | Başarı yönü (higher: Yüksek olan iyi, lower: Düşük olan iyi) |
| `action_id` | integer |  | Hedefi güncellemek için açılan ekran |
| `res_id_field` | varchar |  | Açılan ekranda kullanıcı kaydını bulan alan |
| `description` | text |  | Açıklama |

**Boş olamaz:** `name`, `computation_mode`, `display_mode`, `domain`, `condition`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `field_date_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `batch_distinctive_field` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |
| `action_id` | [`ir_act_window`](24-sistem.md#ir_act_window) | `ir_act_window.id` alanına eşit |

## gamification_badge

Rozetler

> Odoo modeli `gamification.badge`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Rozet adı [çevrilebilir] |
| `level` | varchar |  | Düzey (bronze: Bronz, silver: Gümüş, gold: Altın) |
| `rule_auth` | varchar |  | Kimler verebilir? (everyone: Herkes, users: Seçilen kişiler, having: Belirli rozeti olanlar, nobody: Yalnızca yarışmalar) |
| `rule_max` | boolean |  | Aylık verme sınırı var mı? |
| `rule_max_number` | integer |  | Kişi başına aylık sınır |
| `survey_id` | integer |  | Rozeti kazandıran anket [`survey` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? [`website_profile` modülü] |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman [`website_profile` modülü] |
| `published_date` | timestamp |  | Yayımlandığı zaman [`website_profile` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `rule_auth`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`rel_badge_auth_users`](25-iliski-tablolari.md#rel_badge_auth_users) (`gamification_badge_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`gamification_badge_rule_badge_rel`](25-iliski-tablolari.md#gamification_badge_rule_badge_rel) (`badge1_id`, `badge2_id` → [`gamification_badge`](#gamification_badge)); [`badge_unlocked_definition_rel`](25-iliski-tablolari.md#badge_unlocked_definition_rel) (`gamification_badge_id`, `gamification_goal_definition_id` → [`gamification_goal_definition`](#gamification_goal_definition))

## gamification_badge_user

Kullanıcılara verilen rozetler

> Odoo modeli `gamification.badge.user`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `employee_id` | integer |  | Rozeti alan çalışan [`hr_gamification` modülü] |
| `user_id` | integer |  | Rozeti alan |
| `sender_id` | integer |  | Rozeti veren |
| `badge_id` | integer |  | Rozet |
| `challenge_id` | integer |  | Rozeti kazandıran yarışma |
| `comment` | text |  | Açıklama |
| `level` | varchar |  | Rozetin düzeyi (bronze: Bronz, silver: Gümüş, gold: Altın) |

**Boş olamaz:** `user_id`, `badge_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `employee_id` | [`hr_employee`](14-calisan.md#hr_employee) | `hr_employee.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `sender_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `badge_id` | [`gamification_badge`](#gamification_badge) | `gamification_badge.id` alanına eşit |
| `challenge_id` | [`gamification_challenge`](#gamification_challenge) | `gamification_challenge.id` alanına eşit |

## gamification_karma_rank

Puan rütbeleri

> Odoo modeli `gamification.karma.rank`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Rütbe adı [çevrilebilir] |
| `description_motivational` | jsonb |  | Teşvik metni [çevrilebilir] |
| `karma_min` | integer |  | Rütbe için gereken puan |
| `description` | jsonb |  | Açıklama [çevrilebilir] |

**Boş olamaz:** `name`, `karma_min`

## gamification_karma_tracking

Kullanıcı puan hareketleri

> Odoo modeli `gamification.karma.tracking`, `gamification` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı |
| `old_value` | integer |  | Önceki puan |
| `new_value` | integer |  | Yeni puan |
| `consolidated` | boolean |  | Aylık toplama kaydı mı? |
| `tracking_date` | timestamp |  | İşlem zamanı |
| `reason` | text |  | Açıklama |
| `origin_ref` | varchar |  | Puanın kaynağı (model,numara) |
| `origin_ref_model_name` | varchar |  | Kaynağın modeli |

**Boş olamaz:** `user_id`, `new_value`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
