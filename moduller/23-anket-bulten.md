# Anket ve Toplu Gönderim Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`survey_survey`](#survey_survey) | Anketler, sınavlar ve sertifikalar | 37 |
| [`survey_question`](#survey_question) | Anket soruları ve bölümleri | 40 |
| [`survey_question_answer`](#survey_question_answer) | Soruların seçenekleri | 8 |
| [`survey_user_input`](#survey_user_input) | Anket katılımları | 22 |
| [`survey_user_input_line`](#survey_user_input_line) | Anket yanıtları | 16 |
| [`mailing_mailing`](#mailing_mailing) | Toplu e-posta ve SMS gönderimleri | 36 |
| [`mailing_contact`](#mailing_contact) | Bülten kişileri | 15 |
| [`mailing_list`](#mailing_list) | Bülten listeleri | 4 |
| [`mailing_subscription`](#mailing_subscription) | Bülten listesi üyelikleri | 5 |
| [`mailing_subscription_optout`](#mailing_subscription_optout) | Listeden çıkma nedenleri | 3 |
| [`mailing_trace`](#mailing_trace) | Gönderim sonuçları (açma, tıklama, hata) | 20 |
| [`mailing_filter`](#mailing_filter) | Kayıtlı alıcı süzgeçleri | 5 |
| [`card_campaign`](#card_campaign) | Sosyal medyada paylaşılan kart kampanyaları | 27 |
| [`card_card`](#card_card) | Kişilere özel üretilen kartlar | 6 |
| [`card_template`](#card_template) | Kart tasarımları | 6 |
| [`card_campaign_tag`](#card_campaign_tag) | Kart kampanyası etiketleri | 2 |

## survey_survey

Anketler, sınavlar ve sertifikalar

> Odoo modeli `survey.survey`, `survey` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `title` | jsonb |  | Başlık [çevrilebilir] |
| `survey_type` | varchar |  | Tür (survey: Anket, live_session: Canlı oturum, assessment: Değerlendirme, custom: Özel, recruitment: İşe alım) |
| `access_mode` | varchar |  | Erişim (public: Bağlantısı olan herkes, token: Davet edilenler) |
| `questions_layout` | varchar |  | Sayfa düzeni (page_per_question: Her soru ayrı, page_per_section: Her bölüm ayrı, one_page: Tek sayfa) |
| `questions_selection` | varchar |  | Soru seçimi (all: Hepsi, random: Bölümden rastgele) |
| `users_login_required` | boolean |  | Giriş zorunlu mu? |
| `users_can_go_back` | boolean |  | Geri dönülebilir mi? |
| `scoring_type` | varchar |  | Puanlama. Değerler: `no_scoring`, `scoring_with_answers_after_page`, `scoring_with_answers`, `scoring_without_answers` |
| `scoring_success_min` | double precision |  | Geçme puanı (yüzde) |
| `is_attempts_limited` | boolean |  | Deneme sayısı sınırlı mı? |
| `attempts_limit` | integer |  | En çok deneme |
| `certification` | boolean |  | Sertifika mı? |
| `session_state` | varchar |  | Canlı oturum durumu (ready: Hazır, in_progress: Sürüyor) |
| `session_code` | varchar |  | Canlı oturum kodu |
| `description_done` | jsonb |  | Bitiş mesajı [çevrilebilir] |
| `background_image_filename` | varchar |  | Arka plan görselinin adı |
| `progression_mode` | varchar |  | İlerleme gösterimi (percent: Yüzde, number: Sayı) |
| `certification_mail_template_id` | integer |  | Sertifika e-posta şablonu |
| `certification_report_layout` | varchar |  | Sertifika tasarımı. Değerler: `modern_company`, `modern_black`, `minimal_company`, `minimal_black`, `classic-1_company`, `classic-1_black`, `classic-2_company`, `classic-2_black` |
| `certification_give_badge` | boolean |  | Rozet verilsin mi? |
| `certification_badge_id` | integer |  | Verilecek rozet |
| `certification_validity_months` | integer |  | Sertifikanın geçerlilik süresi (ay) [`hr_skills_survey` modülü] |
| `session_question_id` | integer |  | Canlı oturumdaki soru |
| `session_question_can_answer` | boolean |  | Canlı soru yanıtlanabilir mi? |
| `session_start_time` | timestamp |  | Canlı oturumun başlangıcı |
| `session_question_start_time` | timestamp |  | Canlı sorunun açıldığı zaman |
| `session_speed_rating` | boolean |  | Hızlı yanıt ödüllendirilsin mi? |
| `session_speed_rating_time_limit` | integer |  | Tam puan için süre sınırı (saniye) |
| `generate_lead` | boolean |  | Müşteri adayı oluşturuyor mu? [`survey_crm` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `is_time_limited` | boolean |  | Süre sınırlı mı? |
| `time_limit` | double precision |  | Süre sınırı |
| `team_id` | integer |  | Satış ekibi [`survey_crm` modülü] |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `title`, `survey_type`, `access_mode`, `questions_layout`, `questions_selection`, `scoring_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `certification_mail_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `certification_badge_id` | [`gamification_badge`](30-oyunlastirma.md#gamification_badge) | `gamification_badge.id` alanına eşit |
| `session_question_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_lang_survey_survey_rel`](25-iliski-tablolari.md#res_lang_survey_survey_rel) (`survey_survey_id`, `res_lang_id` → [`res_lang`](01-kisi-sirket-kullanici.md#res_lang)); [`res_users_survey_survey_rel`](25-iliski-tablolari.md#res_users_survey_survey_rel) (`survey_survey_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## survey_question

Anket soruları ve bölümleri

> Odoo modeli `survey.question`, `survey` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `title` | jsonb |  | Soru veya bölüm başlığı [çevrilebilir] |
| `is_page` | boolean |  | Bölüm mü? |
| `page_id` | integer |  | Bağlı olduğu bölüm |
| `question_type` | varchar |  | Soru türü (simple_choice: Tek seçim, multiple_choice: Çok seçim, text_box: Uzun metin, char_box: Kısa metin, numerical_box: Sayı, scale: Ölçek, date: Tarih, datetime: Tarih ve saat, matrix: Tablo) |
| `is_scored_question` | boolean |  | Puanlı mı? |
| `answer_numerical_box` | double precision |  | Doğru yanıt (sayı) |
| `answer_date` | date |  | Doğru yanıt (tarih) |
| `answer_datetime` | timestamp |  | Doğru yanıt (tarih ve saat) |
| `constr_mandatory` | boolean |  | Yanıt zorunlu mu? |
| `matrix_subtype` | varchar |  | Tablo türü (simple: Satırda tek seçim, multiple: Satırda çok seçim) |
| `scale_min` | integer |  | Ölçeğin en düşük değeri |
| `scale_max` | integer |  | Ölçeğin en yüksek değeri |
| `comments_allowed` | boolean |  | Yorum yazılabilir mi? |
| `validation_required` | boolean |  | Yanıt denetlensin mi? |
| `save_as_email` | boolean |  | Yanıt e-posta olarak kaydedilsin mi? |
| `question_placeholder` | jsonb |  | Yanıt kutusundaki örnek metin [çevrilebilir] |
| `random_questions_count` | integer |  | Bölümden rastgele seçilecek soru sayısı |
| `save_as_nickname` | boolean |  | Yanıt takma ad olarak kaydedilsin mi? |
| `scale_min_label` | jsonb |  | Ölçeğin en düşük değerinin adı [çevrilebilir] |
| `scale_max_label` | jsonb |  | Ölçeğin en yüksek değerinin adı [çevrilebilir] |
| `is_time_customized` | boolean |  | Süre ödülü soruya özel mi? |
| `comments_message` | jsonb |  | Yorum kutusunun başlığı [çevrilebilir] |
| `comment_count_as_answer` | boolean |  | Yorum yanıt sayılsın mı? |
| `validation_email` | boolean |  | Yanıt e-posta adresi mi olmalı? |
| `validation_length_min` | integer |  | En az karakter |
| `validation_length_max` | integer |  | En çok karakter |
| `validation_min_float_value` | double precision |  | En küçük sayı |
| `validation_max_float_value` | double precision |  | En büyük sayı |
| `validation_min_date` | date |  | En erken tarih |
| `validation_max_date` | date |  | En geç tarih |
| `validation_min_datetime` | timestamp |  | En erken zaman |
| `validation_max_datetime` | timestamp |  | En geç zaman |
| `validation_error_msg` | jsonb |  | Geçersiz yanıtta gösterilen mesaj [çevrilebilir] |
| `constr_error_msg` | jsonb |  | Yanıtlanmayan zorunlu soruda gösterilen mesaj [çevrilebilir] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `survey_id` | integer |  | Anket |
| `answer_score` | double precision |  | Puan |
| `is_time_limited` | boolean |  | Süre sınırlı mı? |
| `time_limit` | integer |  | Süre sınırı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `title`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `page_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |
| `survey_id` | [`survey_survey`](#survey_survey) | `survey_survey.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`survey_question_survey_question_answer_rel`](25-iliski-tablolari.md#survey_question_survey_question_answer_rel) (`survey_question_id`, `survey_question_answer_id` → [`survey_question_answer`](#survey_question_answer))

## survey_question_answer

Soruların seçenekleri

> Odoo modeli `survey.question.answer`, `survey` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `is_correct` | boolean |  | Doğru yanıt mı? |
| `matrix_question_id` | integer |  | Satırı olduğu tablo sorusu |
| `question_id` | integer |  | Soru |
| `value_image_filename` | varchar |  | Görsel dosyasının adı |
| `generate_lead` | boolean |  | Bu yanıt müşteri adayı oluştursun mu? [`survey_crm` modülü] |
| `value` | jsonb |  | Değer [çevrilebilir] |
| `answer_score` | double precision |  | Puan |
| `sequence` | integer |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `matrix_question_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |
| `question_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |

## survey_user_input

Anket katılımları

> Odoo modeli `survey.user_input`, `survey` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Katılan |
| `state` | varchar |  | Durum (new: Başlamadı, in_progress: Sürüyor, done: Tamamlandı) |
| `test_entry` | boolean |  | Deneme mi? |
| `scoring_percentage` | double precision |  | Puan (yüzde) |
| `scoring_total` | numeric |  | Toplam puan |
| `scoring_success` | boolean |  | Geçti mi? |
| `nickname` | varchar |  | Takma ad |
| `last_displayed_page_id` | integer |  | Son görülen soru veya sayfa |
| `invite_token` | varchar |  | Aynı davetle yapılan denemeleri bağlayan kimlik |
| `survey_first_submitted` | boolean |  | İlk gönderimi yapıldı mı? |
| `is_session_answer` | boolean |  | Canlı oturumda mı yanıtlandı? |
| `lead_id` | integer |  | Oluşan müşteri adayı [`survey_crm` modülü] |
| `slide_id` | integer |  | Bağlı kurs içeriği [`website_slides_survey` modülü] |
| `slide_partner_id` | integer |  | Kurs içeriği katılım kaydı [`website_slides_survey` modülü] |
| `survey_id` | integer |  | Anket |
| `start_datetime` | timestamp |  | Başlangıç zamanı |
| `end_datetime` | timestamp |  | Bitiş zamanı |
| `deadline` | timestamp |  | Son tarih |
| `lang_id` | integer |  | Dil |
| `email` | varchar |  | E-posta adresi |
| `applicant_id` | integer |  | Aday [`hr_recruitment_survey` modülü] |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `survey_id`, `access_token`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `last_displayed_page_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |
| `lead_id` | [`crm_lead`](06-crm.md#crm_lead) | `crm_lead.id` alanına eşit |
| `slide_id` | [`slide_slide`](28-e-ogrenme.md#slide_slide) | `slide_slide.id` alanına eşit |
| `slide_partner_id` | [`slide_slide_partner`](28-e-ogrenme.md#slide_slide_partner) | `slide_slide_partner.id` alanına eşit |
| `survey_id` | [`survey_survey`](#survey_survey) | `survey_survey.id` alanına eşit |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `applicant_id` | [`hr_applicant`](16-ise-alim-yetkinlik.md#hr_applicant) | `hr_applicant.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`survey_question_survey_user_input_rel`](25-iliski-tablolari.md#survey_question_survey_user_input_rel) (`survey_user_input_id`, `survey_question_id` → [`survey_question`](#survey_question))

## survey_user_input_line

Anket yanıtları

> Odoo modeli `survey.user_input.line`, `survey` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_input_id` | integer |  | Katılım |
| `skipped` | boolean |  | Atlandı mı? |
| `answer_type` | varchar |  | Yanıt türü. Değerler: `text_box`, `char_box`, `numerical_box`, `scale`, `date`, `datetime`, `suggestion` |
| `value_char_box` | varchar |  | Kısa metin yanıt |
| `value_numerical_box` | double precision |  | Sayısal yanıt |
| `value_scale` | integer |  | Ölçek yanıtı |
| `value_date` | date |  | Tarih yanıtı |
| `value_datetime` | timestamp |  | Tarih ve saat yanıtı |
| `suggested_answer_id` | integer |  | Seçilen yanıt |
| `matrix_row_id` | integer |  | Tablo satırı |
| `answer_is_correct` | boolean |  | Doğru mu? |
| `question_sequence` | integer |  | Sorunun sırası |
| `survey_id` | integer |  | Anket |
| `question_id` | integer |  | Soru |
| `value_text_box` | text |  | Serbest metin yanıt |
| `answer_score` | double precision |  | Puan |

**Boş olamaz:** `user_input_id`, `question_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_input_id` | [`survey_user_input`](#survey_user_input) | `survey_user_input.id` alanına eşit |
| `suggested_answer_id` | [`survey_question_answer`](#survey_question_answer) | `survey_question_answer.id` alanına eşit |
| `matrix_row_id` | [`survey_question_answer`](#survey_question_answer) | `survey_question_answer.id` alanına eşit |
| `survey_id` | [`survey_survey`](#survey_survey) | `survey_survey.id` alanına eşit |
| `question_id` | [`survey_question`](#survey_question) | `survey_question.id` alanına eşit |

## mailing_mailing

Toplu e-posta ve SMS gönderimleri

> Odoo modeli `mailing.mailing`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `state` | varchar |  | Durum (draft: Taslak, in_queue: Sırada, sending: Gönderiliyor, done: Gönderildi) |
| `user_id` | integer |  | Sorumlu |
| `subject` | varchar |  | Konu |
| `mailing_type` | varchar |  | Tür (mail: E-posta, sms: SMS) |
| `schedule_type` | varchar |  | Gönderim (now: Hemen, scheduled: Planlı) |
| `sent_date` | timestamp |  | Gönderildiği zaman |
| `calendar_date` | timestamp |  | Takvimde gösterilen zaman |
| `preview` | varchar |  | Önizleme metni |
| `use_exclusion_list` | boolean |  | Engelli adresler atlansın mı? |
| `ab_testing_enabled` | boolean |  | A/B denemesi mi? |
| `ab_testing_pc` | integer |  | A/B denemesinin yüzdesi |
| `body_plaintext` | text |  | SMS metni [`mass_mailing_sms` modülü] |
| `body_arch` | text |  | Düzenleyicideki içerik |
| `keep_archives` | boolean |  | Gönderilen e-postalar saklansın mı? |
| `reply_to_mode` | varchar |  | Yanıtlar (update: İlgili kayda, new: Belirtilen adrese) |
| `ab_testing_version_name` | varchar |  | A/B denemesindeki sürüm adı |
| `kpi_mail_required` | boolean |  | Sonuç özeti e-postası gönderilsin mi? |
| `card_lang` | varchar |  | Paylaşım kartının dili [`marketing_card` modülü] |
| `card_campaign_id` | integer |  | Paylaşım kartı kampanyası [`marketing_card` modülü] |
| `sms_force_send` | boolean |  | SMS kuyruğa girmeden gönderilsin mi? [`mass_mailing_sms` modülü] |
| `sms_allow_unsubscribe` | boolean |  | Listeden çıkma bağlantısı eklensin mi? [`mass_mailing_sms` modülü] |
| `lang` | varchar |  | Dil |
| `email_from` | varchar |  | Gönderen e-posta adresi |
| `is_template` | boolean |  | Şablon mu? |
| `schedule_date` | timestamp |  | Planlanan zaman |
| `body_html` | text |  | HTML içerik |
| `reply_to` | varchar |  | Yanıt adresi |
| `mailing_model_id` | integer |  | Alıcıların alındığı model |
| `mailing_domain` | varchar |  | Alıcıları seçen süzgeç |
| `mail_server_id` | integer |  | Giden e-posta sunucusu |
| `sms_template_id` | integer |  | SMS şablonu [`mass_mailing_sms` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `state`, `subject`, `mailing_type`, `schedule_type`, `mailing_model_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `card_campaign_id` | [`card_campaign`](#card_campaign) | `card_campaign.id` alanına eşit |
| `mailing_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |
| `mail_server_id` | [`ir_mail_server`](24-sistem.md#ir_mail_server) | `ir_mail_server.id` alanına eşit |
| `sms_template_id` | [`sms_template`](21-mesajlasma.md#sms_template) | `sms_template.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |
| `medium_id` | [`utm_medium`](06-crm.md#utm_medium) | `utm_medium.id` alanına eşit |
| `source_id` | [`utm_source`](06-crm.md#utm_source) | `utm_source.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mail_mass_mailing_list_rel`](25-iliski-tablolari.md#mail_mass_mailing_list_rel) (`mailing_mailing_id`, `mailing_list_id` → [`mailing_list`](#mailing_list)); [`mass_mailing_ir_attachments_rel`](25-iliski-tablolari.md#mass_mailing_ir_attachments_rel) (`mass_mailing_id`, `attachment_id` → [`ir_attachment`](24-sistem.md#ir_attachment)); [`mail_mass_mailing_filter_rel`](25-iliski-tablolari.md#mail_mass_mailing_filter_rel) (`mailing_mailing_id`, `mailing_filter_id` → [`mailing_filter`](#mailing_filter))

## mailing_contact

Bülten kişileri

> Odoo modeli `mailing.contact`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `partner_id` | integer |  | Kişi veya şirket (cari kart) |
| `first_name` | varchar |  | Ad |
| `last_name` | varchar |  | Soyad |
| `last_opened_datetime` | timestamp |  | Son açma zamanı |
| `last_clicked_datetime` | timestamp |  | Son tıklama zamanı |
| `last_replied_datetime` | timestamp |  | Son yanıtlama zamanı |
| `phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon [`mass_mailing_sms` modülü] |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi |
| `company_name` | varchar |  | Şirket adı |
| `email` | varchar |  | E-posta adresi |
| `country_id` | integer |  | Ülke |
| `mobile` | varchar |  | Cep telefonu [`mass_mailing_sms` modülü] |
| `properties` | jsonb |  | Kullanıcının tanımladığı ek alanların değerleri |
| `message_bounce` | integer |  | Geri dönen e-posta sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`mailing_contact_res_partner_category_rel`](25-iliski-tablolari.md#mailing_contact_res_partner_category_rel) (`mailing_contact_id`, `res_partner_category_id` → [`res_partner_category`](01-kisi-sirket-kullanici.md#res_partner_category))

## mailing_list

Bülten listeleri

> Odoo modeli `mailing.list`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `is_public` | boolean |  | Tercih sayfasında gösterilsin mi? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** [`mail_mass_mailing_list_rel`](25-iliski-tablolari.md#mail_mass_mailing_list_rel) (`mailing_list_id`, `mailing_mailing_id` → [`mailing_mailing`](#mailing_mailing))

## mailing_subscription

Bülten listesi üyelikleri

> Odoo modeli `mailing.subscription`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `contact_id` | integer |  | Kişi |
| `list_id` | integer |  | Liste |
| `opt_out` | boolean |  | Listeden çıktı mı? |
| `opt_out_datetime` | timestamp |  | Çıkış zamanı |
| `opt_out_reason_id` | integer |  | Listeden çıkma nedeni |

**Boş olamaz:** `contact_id`, `list_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `contact_id` | [`mailing_contact`](#mailing_contact) | `mailing_contact.id` alanına eşit |
| `list_id` | [`mailing_list`](#mailing_list) | `mailing_list.id` alanına eşit |
| `opt_out_reason_id` | [`mailing_subscription_optout`](#mailing_subscription_optout) | `mailing_subscription_optout.id` alanına eşit |

## mailing_subscription_optout

Listeden çıkma nedenleri

> Odoo modeli `mailing.subscription.optout`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_feedback` | boolean |  | Açıklama istensin mi? |
| `sequence` | integer |  | Sıra |

## mailing_trace

Gönderim sonuçları (açma, tıklama, hata)

> Odoo modeli `mailing.trace`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `trace_type` | varchar |  | Tür (mail: E-posta, sms: SMS) |
| `model` | varchar |  | Alıcının modeli |
| `res_id` | integer |  | Alıcının numarası |
| `trace_status` | varchar |  | Durum (outgoing: Sırada, process: İşleniyor, pending: Gönderildi, sent: Teslim edildi, open: Açıldı, reply: Yanıtlandı, bounce: Geri döndü, error: Hata, cancel: İptal) |
| `sent_datetime` | timestamp |  | Gönderilme zamanı |
| `open_datetime` | timestamp |  | Açılma zamanı |
| `reply_datetime` | timestamp |  | Yanıtlanma zamanı |
| `links_click_datetime` | timestamp |  | Tıklanma zamanı |
| `is_test_trace` | boolean |  | Deneme gönderimi mi? |
| `mail_mail_id_int` | integer |  | E-postanın numarası; e-posta silinse de kalır |
| `sms_code` | varchar |  | SMS bağlantısındaki kısa kod [`mass_mailing_sms` modülü] |
| `mail_mail_id` | integer |  | Giden e-posta kaydı |
| `email` | varchar |  | E-posta adresi |
| `mass_mailing_id` | integer |  | Toplu gönderim |
| `failure_type` | varchar |  | Hatanın türü |
| `failure_reason` | text |  | Hatanın açıklaması |
| `sms_id_int` | integer |  | SMS kaydının numarası; SMS silinse de kalır [`mass_mailing_sms` modülü] |
| `sms_number` | varchar |  | SMS gönderilen numara [`mass_mailing_sms` modülü] |
| `message_id` | varchar |  | Mesaj |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |

**Boş olamaz:** `trace_type`, `model`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mail_mail_id` | [`mail_mail`](21-mesajlasma.md#mail_mail) | `mail_mail.id` alanına eşit |
| `mass_mailing_id` | [`mailing_mailing`](#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](06-crm.md#utm_campaign) | `utm_campaign.id` alanına eşit |

## mailing_filter

Kayıtlı alıcı süzgeçleri

> Odoo modeli `mailing.filter`, `mass_mailing` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `mailing_domain` | varchar |  | Alıcıları seçen süzgeç |
| `mailing_model_id` | integer |  | Alıcıların alındığı model |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `mailing_domain`, `mailing_model_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mailing_model_id` | [`ir_model`](24-sistem.md#ir_model) | `ir_model.id` alanına eşit |

## card_campaign

Sosyal medyada paylaşılan kart kampanyaları

> Odoo modeli `card.campaign`, `marketing_card` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Kampanya adı |
| `user_id` | integer |  | Sorumlu |
| `card_template_id` | integer |  | Kart tasarımı |
| `res_model` | varchar |  | Kartların üretildiği model |
| `link_tracker_id` | integer |  | İzlenen bağlantı |
| `post_suggestion` | text |  | Önerilen paylaşım metni |
| `preview_record_ref` | varchar |  | Önizlemede kullanılan kayıt |
| `target_url` | varchar |  | Kartın açtığı adres |
| `reward_message` | jsonb |  | Paylaşana gösterilen teşekkür [çevrilebilir] |
| `reward_target_url` | varchar |  | Paylaşana verilen bağlantı |
| `request_title` | jsonb |  | İstek başlığı [çevrilebilir] |
| `request_description` | jsonb |  | İstek metni [çevrilebilir] |
| `content_button` | varchar |  | Düğme yazısı |
| `content_header` | jsonb |  | Başlık [çevrilebilir] |
| `content_header_dyn` | boolean |  | Başlık kayıttan mı alınsın? |
| `content_header_path` | varchar |  | Başlığın alındığı alan |
| `content_header_color` | varchar |  | Başlık rengi |
| `content_sub_header` | jsonb |  | Alt başlık [çevrilebilir] |
| `content_sub_header_dyn` | boolean |  | Alt başlık kayıttan mı alınsın? |
| `content_sub_header_path` | varchar |  | Alt başlığın alındığı alan |
| `content_section` | jsonb |  | Bölüm metni [çevrilebilir] |
| `content_section_dyn` | boolean |  | Bölüm metni kayıttan mı alınsın? |
| `content_section_path` | varchar |  | Bölüm metninin alındığı alan |
| `content_image1_path` | varchar |  | Birinci görselin alındığı alan |
| `content_image2_path` | varchar |  | İkinci görselin alındığı alan |
| `lang` | varchar |  | Dil |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `card_template_id`, `res_model`, `preview_record_ref`

**Açıklanmayan diğer sütunlar:** `image_preview`, `content_sub_header_color`, `content_sub_section1`, `content_sub_section1_dyn`, `content_sub_section1_path`, `content_sub_section2`, `content_sub_section2_dyn`, `content_sub_section2_path`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `card_template_id` | [`card_template`](#card_template) | `card_template.id` alanına eşit |
| `link_tracker_id` | [`link_tracker`](06-crm.md#link_tracker) | `link_tracker.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`card_campaign_card_campaign_tag_rel`](25-iliski-tablolari.md#card_campaign_card_campaign_tag_rel) (`card_campaign_id`, `card_campaign_tag_id` → [`card_campaign_tag`](#card_campaign_tag))

## card_card

Kişilere özel üretilen kartlar

> Odoo modeli `card.card`, `marketing_card` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `campaign_id` | integer |  | Kampanya |
| `res_id` | integer |  | Kartın ait olduğu kaydın numarası |
| `requires_sync` | boolean |  | Görsel yeniden üretilmeli mi? |
| `share_status` | varchar |  | Durum (shared: Paylaşıldı, visited: Bakıldı) |
| `lang` | varchar |  | Dil |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `campaign_id`, `res_id`, `lang`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `campaign_id` | [`card_campaign`](#card_campaign) | `card_campaign.id` alanına eşit |

## card_template

Kart tasarımları

> Odoo modeli `card.template`, `marketing_card` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `body` | text |  | HTML içerik |
| `primary_color` | varchar |  | Birinci renk |
| `secondary_color` | varchar |  | İkinci renk |
| `primary_text_color` | varchar |  | Birinci yazı rengi |
| `secondary_text_color` | varchar |  | İkinci yazı rengi |

**Boş olamaz:** `name`, `primary_color`, `secondary_color`, `primary_text_color`, `secondary_text_color`

## card_campaign_tag

Kart kampanyası etiketleri

> Odoo modeli `card.campaign.tag`, `marketing_card` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`
