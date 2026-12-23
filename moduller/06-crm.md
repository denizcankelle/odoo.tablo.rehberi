# CRM ve Kampanya Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`crm_lead`](#crm_lead) | Müşteri adayları ve satış fırsatları | 58 |
| [`crm_stage`](#crm_stage) | Fırsat aşamaları | 6 |
| [`crm_lost_reason`](#crm_lost_reason) | Fırsatı kaybetme nedenleri | 2 |
| [`crm_recurring_plan`](#crm_recurring_plan) | Tekrarlı gelir planları | 4 |
| [`crm_lead_scoring_frequency`](#crm_lead_scoring_frequency) | Olasılık tahmininde kullanılan kazanma ve kaybetme sayıları | 5 |
| [`crm_lead_scoring_frequency_field`](#crm_lead_scoring_frequency_field) | Olasılık tahmininde kullanılan alanlar | 2 |
| [`utm_campaign`](#utm_campaign) | Pazarlama kampanyaları (UTM) | 7 |
| [`utm_medium`](#utm_medium) | Pazarlama kanalları (UTM): e-posta, banner gibi | 2 |
| [`utm_source`](#utm_source) | Pazarlama kaynakları (UTM): arama motoru, bülten gibi | 1 |
| [`utm_stage`](#utm_stage) | Kampanya aşamaları | 2 |
| [`utm_tag`](#utm_tag) | Kampanya etiketleri | 2 |
| [`link_tracker`](#link_tracker) | İzlenen kısa bağlantılar | 9 |
| [`link_tracker_code`](#link_tracker_code) | Kısa bağlantı kodları | 2 |
| [`link_tracker_click`](#link_tracker_click) | Kısa bağlantı tıklamaları | 6 |

## crm_lead

Müşteri adayları ve satış fırsatları

> Odoo modeli `crm.lead`, `crm` modülüyle gelir.

> Kaybedilen fırsatlar arşivlenir (`active = false`) ve olasılıkları 0 olur; raporda görmek için `active` koşulu koymayın.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Fırsatın adı |
| `partner_id` | integer |  | Müşteri; aday aşamasında boş olabilir |
| `type` | varchar |  | Tür (lead: Müşteri adayı, opportunity: Fırsat) |
| `user_id` | integer |  | Satış temsilcisi |
| `partner_name` | varchar |  | Şirket adı (metin) |
| `contact_name` | varchar |  | İlgili kişinin adı (metin) |
| `priority` | varchar |  | Öncelik (0-3 yıldız) |
| `referred` | varchar |  | Yönlendiren |
| `expected_revenue` | numeric |  | Beklenen gelir |
| `prorated_revenue` | numeric |  | Olasılıkla çarpılmış beklenen gelir |
| `recurring_revenue` | numeric |  | Beklenen tekrarlı gelir |
| `recurring_plan` | integer |  | Tekrarlı gelir planı |
| `recurring_revenue_monthly` | numeric |  | Aylık beklenen tekrarlı gelir |
| `recurring_revenue_monthly_prorated` | numeric |  | Olasılıkla çarpılmış aylık tekrarlı gelir |
| `recurring_revenue_prorated` | numeric |  | Olasılıkla çarpılmış tekrarlı gelir |
| `date_deadline` | date |  | Beklenen kapanış tarihi |
| `date_automation_last` | timestamp |  | Son otomatik işlem zamanı |
| `day_open` | double precision |  | Atanana kadar geçen gün |
| `day_close` | double precision |  | Kapanana kadar geçen gün |
| `date_conversion` | timestamp |  | Fırsata çevrildiği zaman |
| `date_closed` | timestamp |  | Kazanıldığı veya kaybedildiği zaman |
| `email_domain_criterion` | varchar |  | Benzer kayıt aramada kullanılan e-posta alan adı |
| `phone_state` | varchar |  | Telefon geçerli mi? (correct: Geçerli, incorrect: Geçersiz) |
| `email_state` | varchar |  | E-posta geçerli mi? (correct: Geçerli, incorrect: Geçersiz) |
| `automated_probability` | double precision |  | Sistemin hesapladığı olasılık |
| `won_status` | varchar |  | Sonuç (won: Kazanıldı, lost: Kaybedildi, pending: Sürüyor) |
| `lost_reason_id` | integer |  | Kaybetme nedeni |
| `lead_properties` | jsonb |  | Ek alanların değerleri |
| `event_lead_rule_id` | integer |  | Adayı oluşturan etkinlik kuralı [`event_crm` modülü] |
| `phone_sanitized` | varchar |  | Uluslararası biçime çevrilmiş telefon |
| `email_normalized` | varchar |  | Karşılaştırma için sadeleştirilmiş e-posta adresi |
| `team_id` | integer |  | Satış ekibi |
| `description` | text |  | Açıklama |
| `stage_id` | integer |  | Aşama |
| `date_open` | timestamp |  | Sorumluya atandığı zaman |
| `date_last_stage_update` | timestamp |  | Aşamanın son değiştiği zaman |
| `function` | varchar |  | Görevi |
| `email_from` | varchar |  | Gönderen e-posta adresi |
| `phone` | varchar |  | Telefon |
| `website` | varchar |  | Web sitesi adresi |
| `lang_id` | integer |  | Dil |
| `street` | varchar |  | Adres |
| `street2` | varchar |  | Adres 2 |
| `zip` | varchar |  | Posta kodu |
| `city` | varchar |  | Şehir veya ilçe |
| `state_id` | integer |  | İl |
| `country_id` | integer |  | Ülke |
| `probability` | double precision |  | Kazanma olasılığı (yüzde) |
| `event_id` | integer |  | Etkinlik [`event_crm` modülü] |
| `duration_tracking` | jsonb |  | Her aşamada geçen süre |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `utm_reference` | varchar |  | Pazarlama kaynağı olan kayıt (model,numara) |
| `message_bounce` | integer |  | Geri dönen e-posta sayısı |
| `company_id` | integer |  | Şirket |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `recurring_plan` | [`crm_recurring_plan`](#crm_recurring_plan) | `crm_recurring_plan.id` alanına eşit |
| `lost_reason_id` | [`crm_lost_reason`](#crm_lost_reason) | `crm_lost_reason.id` alanına eşit |
| `event_lead_rule_id` | [`event_lead_rule`](22-etkinlik.md#event_lead_rule) | `event_lead_rule.id` alanına eşit |
| `team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |
| `stage_id` | [`crm_stage`](#crm_stage) | `crm_stage.id` alanına eşit |
| `lang_id` | [`res_lang`](01-kisi-sirket-kullanici.md#res_lang) | `res_lang.id` alanına eşit |
| `state_id` | [`res_country_state`](01-kisi-sirket-kullanici.md#res_country_state) | `res_country_state.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `event_id` | [`event_event`](22-etkinlik.md#event_event) | `event_event.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](#utm_source) | `utm_source.id` alanına eşit |
| `medium_id` | [`utm_medium`](#utm_medium) | `utm_medium.id` alanına eşit |
| `company_id` | [`res_company`](01-kisi-sirket-kullanici.md#res_company) | `res_company.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`crm_tag_rel`](25-iliski-tablolari.md#crm_tag_rel) (`lead_id`, `tag_id` → [`crm_tag`](05-satis.md#crm_tag)); `crm_lead_event_registration_rel` (`crm_lead_id`, `event_registration_id` → [`event_registration`](22-etkinlik.md#event_registration)); `crm_lead_website_visitor_rel` (`crm_lead_id`, `website_visitor_id` → [`website_visitor`](18-web-magaza.md#website_visitor))

## crm_stage

Fırsat aşamaları

> Odoo modeli `crm.stage`, `crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_won` | boolean |  | Kazanıldı aşaması mı? |
| `rotting_threshold_days` | integer |  | Kaydın bekliyor sayılması için gereken gün |
| `requirements` | text |  | Gereklilikler |
| `fold` | boolean |  | Kanban ekranında kapalı mı gösterilir? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

**Çoktan çoğa ilişki tabloları:** `crm_stage_crm_team_rel` (`crm_stage_id`, `crm_team_id` → [`crm_team`](05-satis.md#crm_team))

## crm_lost_reason

Fırsatı kaybetme nedenleri

> Odoo modeli `crm.lost.reason`, `crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

## crm_recurring_plan

Tekrarlı gelir planları

> Odoo modeli `crm.recurring.plan`, `crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `number_of_months` | integer |  | Ay sayısı |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `number_of_months`

## crm_lead_scoring_frequency

Olasılık tahmininde kullanılan kazanma ve kaybetme sayıları

> Odoo modeli `crm.lead.scoring.frequency`, `crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `variable` | varchar |  | Alan adı |
| `value` | varchar |  | Alanın değeri |
| `won_count` | numeric |  | Kazanılan sayısı |
| `lost_count` | numeric |  | Kaybedilen sayısı |
| `team_id` | integer |  | Satış ekibi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `team_id` | [`crm_team`](05-satis.md#crm_team) | `crm_team.id` alanına eşit |

## crm_lead_scoring_frequency_field

Olasılık tahmininde kullanılan alanlar

> Odoo modeli `crm.lead.scoring.frequency.field`, `crm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `field_id` | integer |  | Alan tanımı |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `field_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `field_id` | [`ir_model_fields`](24-sistem.md#ir_model_fields) | `ir_model_fields.id` alanına eşit |

## utm_campaign

Pazarlama kampanyaları (UTM)

> Odoo modeli `utm.campaign`, `utm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Teknik ad |
| `user_id` | integer |  | Kullanıcı (sorumlu) |
| `title` | jsonb |  | Kampanya adı [çevrilebilir] |
| `is_auto_campaign` | boolean |  | Kendiliğinden mi oluştu? |
| `stage_id` | integer |  | Aşama |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `user_id`, `title`, `stage_id`

**Açıklanmayan diğer sütunlar:** `ab_testing_completed`, `ab_testing_winner_mailing_id`, `ab_testing_schedule_datetime`, `ab_testing_winner_selection`, `ab_testing_sms_winner_selection`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `stage_id` | [`utm_stage`](#utm_stage) | `utm_stage.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** `utm_tag_rel` (`tag_id`, `campaign_id` → [`utm_tag`](#utm_tag))

## utm_medium

Pazarlama kanalları (UTM): e-posta, banner gibi

> Odoo modeli `utm.medium`, `utm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

## utm_source

Pazarlama kaynakları (UTM): arama motoru, bülten gibi

> Odoo modeli `utm.source`, `utm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |

**Boş olamaz:** `name`

## utm_stage

Kampanya aşamaları

> Odoo modeli `utm.stage`, `utm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## utm_tag

Kampanya etiketleri

> Odoo modeli `utm.tag`, `utm` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

## link_tracker

İzlenen kısa bağlantılar

> Odoo modeli `link.tracker`, `link_tracker` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `count` | integer |  | Tıklanma sayısı |
| `label` | varchar |  | Düğme etiketi |
| `url` | varchar |  | Web adresi |
| `title` | varchar |  | Başlık |
| `mass_mailing_id` | integer |  | Toplu gönderim [`mass_mailing` modülü] |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |
| `source_id` | integer |  | Pazarlama kaynağı (UTM) |
| `medium_id` | integer |  | Pazarlama kanalı (UTM) |
| `utm_reference` | varchar |  | Pazarlama kaynağı olan kayıt (model,numara) |

**Boş olamaz:** `url`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | `utm_campaign.id` alanına eşit |
| `source_id` | [`utm_source`](#utm_source) | `utm_source.id` alanına eşit |
| `medium_id` | [`utm_medium`](#utm_medium) | `utm_medium.id` alanına eşit |

## link_tracker_code

Kısa bağlantı kodları

> Odoo modeli `link.tracker.code`, `link_tracker` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `code` | varchar |  | Kod |
| `link_id` | integer |  | İzlenen bağlantı |

**Boş olamaz:** `code`, `link_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `link_id` | [`link_tracker`](#link_tracker) | `link_tracker.id` alanına eşit |

## link_tracker_click

Kısa bağlantı tıklamaları

> Odoo modeli `link.tracker.click`, `link_tracker` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `link_id` | integer |  | İzlenen bağlantı |
| `ip` | varchar |  | IP adresi |
| `country_id` | integer |  | Ülke |
| `mailing_trace_id` | integer |  | Gönderim izi [`mass_mailing` modülü] |
| `mass_mailing_id` | integer |  | Toplu gönderim [`mass_mailing` modülü] |
| `campaign_id` | integer |  | Pazarlama kampanyası (UTM) |

**Boş olamaz:** `link_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `link_id` | [`link_tracker`](#link_tracker) | `link_tracker.id` alanına eşit |
| `country_id` | [`res_country`](01-kisi-sirket-kullanici.md#res_country) | `res_country.id` alanına eşit |
| `mailing_trace_id` | [`mailing_trace`](23-anket-bulten.md#mailing_trace) | `mailing_trace.id` alanına eşit |
| `mass_mailing_id` | [`mailing_mailing`](23-anket-bulten.md#mailing_mailing) | `mailing_mailing.id` alanına eşit |
| `campaign_id` | [`utm_campaign`](#utm_campaign) | `utm_campaign.id` alanına eşit |
