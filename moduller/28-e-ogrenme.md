# E-Öğrenme Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`slide_channel`](#slide_channel) | Kurslar (e-öğrenme) | 50 |
| [`slide_channel_partner`](#slide_channel_partner) | Kurs katılımcıları | 9 |
| [`slide_slide`](#slide_slide) | Kurs içerikleri: video, belge, makale, sınav | 42 |
| [`slide_slide_partner`](#slide_slide_partner) | Katılımcıların içerik bazında ilerlemesi | 7 |
| [`slide_question`](#slide_question) | Kurs sınavı soruları | 3 |
| [`slide_answer`](#slide_answer) | Kurs sınavı yanıt seçenekleri | 5 |
| [`slide_slide_resource`](#slide_slide_resource) | İçeriğe eklenen dosya ve bağlantılar | 6 |
| [`slide_embed`](#slide_embed) | İçeriğin başka sitelerde görüntülenme sayıları | 3 |
| [`slide_tag`](#slide_tag) | Kurs içeriği etiketleri | 1 |
| [`slide_channel_tag`](#slide_channel_tag) | Kurs etiketleri | 5 |
| [`slide_channel_tag_group`](#slide_channel_tag_group) | Kurs etiketi grupları | 5 |

## slide_channel

Kurslar (e-öğrenme)

> Odoo modeli `slide.channel`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Kurs adı [çevrilebilir] |
| `product_id` | integer |  | Ücretli kursun ürünü [`website_sale_slides` modülü] |
| `user_id` | integer |  | Sorumlu |
| `channel_type` | varchar |  | Tür (training: Eğitim, documentation: Belge kitaplığı) |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `description_short` | jsonb |  | Kısa açıklama [çevrilebilir] |
| `description_html` | jsonb |  | Ayrıntılı açıklama [çevrilebilir] |
| `enroll` | varchar |  | Katılım (public: Herkes, invite: Davetle, payment: Ücretli) |
| `enroll_msg` | jsonb |  | Katılım bilgisi [çevrilebilir] |
| `visibility` | varchar |  | Kimler görür? (public: Herkes, connected: Giriş yapanlar, members: Katılımcılar, link: Bağlantısı olanlar) |
| `slide_last_update` | date |  | Son güncelleme tarihi |
| `promote_strategy` | varchar |  | Öne çıkan içerik (latest: En yeni, most_voted: En çok oy, most_viewed: En çok izlenen, specific: Elle seçilen, none: Yok) |
| `promoted_slide_id` | integer |  | Öne çıkarılan içerik |
| `nbr_document` | integer |  | Belge sayısı |
| `nbr_video` | integer |  | Video sayısı |
| `nbr_infographic` | integer |  | Görsel sayısı |
| `nbr_article` | integer |  | Makale sayısı |
| `nbr_quiz` | integer |  | Sınav sayısı |
| `nbr_certification` | integer |  | Sertifika sayısı [`website_slides_survey` modülü] |
| `total_slides` | integer |  | İçerik sayısı |
| `total_views` | integer |  | Görüntülenme sayısı |
| `total_votes` | integer |  | Oy sayısı |
| `total_time` | numeric |  | Toplam süre (saat) |
| `allow_comment` | boolean |  | Değerlendirme yapılabilsin mi? |
| `publish_template_id` | integer |  | Yeni içerik e-posta şablonu |
| `share_channel_template_id` | integer |  | Kurs paylaşma e-posta şablonu |
| `share_slide_template_id` | integer |  | İçerik paylaşma e-posta şablonu |
| `completed_template_id` | integer |  | Kurs bitirme e-posta şablonu |
| `karma_gen_channel_rank` | integer |  | Kursu değerlendirene verilen puan |
| `karma_gen_channel_finish` | integer |  | Kursu bitirene verilen puan |
| `karma_review` | integer |  | Değerlendirme yazmak için gereken puan |
| `karma_slide_comment` | integer |  | Yorum yazmak için gereken puan |
| `karma_slide_vote` | integer |  | Oy vermek için gereken puan |
| `forum_id` | integer |  | Kursun forumu [`website_slides_forum` modülü] |
| `cover_properties` | text |  | Kapak görseli ayarları |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `rating_last_value` | double precision |  | Son alınan puan |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `name`, `channel_type`, `enroll`, `visibility`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | `product_product.id` alanına eşit |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `promoted_slide_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |
| `publish_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `share_channel_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `share_slide_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `completed_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | `mail_template.id` alanına eşit |
| `forum_id` | [`forum_forum`](27-blog-forum.md#forum_forum) | `forum_forum.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`slide_channel_tag_rel`](25-iliski-tablolari.md#slide_channel_tag_rel) (`channel_id`, `tag_id` → [`slide_channel_tag`](#slide_channel_tag)); [`res_groups_slide_channel_rel`](25-iliski-tablolari.md#res_groups_slide_channel_rel) (`slide_channel_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`rel_upload_groups`](25-iliski-tablolari.md#rel_upload_groups) (`channel_id`, `group_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`slide_channel_prerequisite_slide_channel_rel`](25-iliski-tablolari.md#slide_channel_prerequisite_slide_channel_rel) (`channel_id`, `prerequisite_channel_id` → [`slide_channel`](#slide_channel))

## slide_channel_partner

Kurs katılımcıları

> Odoo modeli `slide.channel.partner`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Katılımcı |
| `channel_id` | integer |  | Kurs |
| `member_status` | varchar |  | Durum (invited: Davet edildi, joined: Başlamadı, ongoing: Sürüyor, completed: Bitirdi) |
| `completion` | integer |  | Tamamlanma yüzdesi |
| `completion_date` | timestamp |  | Bitirme zamanı |
| `completed_slides_count` | integer |  | Biten içerik sayısı |
| `last_invitation_date` | timestamp |  | Son davet zamanı |
| `survey_certification_success` | boolean |  | Sertifika aldı mı? [`website_slides_survey` modülü] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `partner_id`, `channel_id`, `member_status`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `channel_id` | [`slide_channel`](#slide_channel) | `slide_channel.id` alanına eşit |

## slide_slide

Kurs içerikleri: video, belge, makale, sınav

> Odoo modeli `slide.slide`, `website_slides` modülüyle gelir.

> `is_category = true` olan satırlar içerik değil, bölüm başlığıdır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | İçerik başlığı [çevrilebilir] |
| `user_id` | integer |  | Ekleyen |
| `channel_id` | integer |  | Kurs |
| `category_id` | integer |  | Bağlı olduğu bölüm |
| `is_category` | boolean |  | Bölüm başlığı mı? |
| `slide_category` | varchar |  | İçerik türü (infographic: Görsel, article: Makale, document: Belge, video: Video, quiz: Sınav, certification: Sertifika) |
| `slide_type` | varchar |  | Ayrıntılı tür (dosya biçimi veya video kaynağı). Değerler: `image`, `article`, `quiz`, `pdf`, `sheet`, `doc`, `slides`, `youtube_video`, `google_drive_video`, `vimeo_video`, `certification` |
| `source_type` | varchar |  | Kaynak (local_file: Yüklenen dosya, external: Google Drive) |
| `url` | varchar |  | Dış adres |
| `is_preview` | boolean |  | Katılmayanlar da görebilir mi? |
| `completion_time` | numeric |  | Süre (saat) |
| `survey_id` | integer |  | Sertifika anketi [`website_slides_survey` modülü] |
| `slide_resource_downloadable` | boolean |  | İndirilebilir mi? |
| `html_content` | jsonb |  | Makalenin içeriği [çevrilebilir] |
| `quiz_first_attempt_reward` | integer |  | Sınavı ilk denemede geçene puan |
| `quiz_second_attempt_reward` | integer |  | İkinci denemede geçene puan |
| `quiz_third_attempt_reward` | integer |  | Üçüncü denemede geçene puan |
| `quiz_fourth_attempt_reward` | integer |  | Sonraki denemelerde geçene puan |
| `likes` | integer |  | Beğeni sayısı |
| `dislikes` | integer |  | Beğenmeme sayısı |
| `slide_views` | integer |  | Katılımcıların görüntüleme sayısı |
| `public_views` | integer |  | Katılımcı olmayanların görüntüleme sayısı |
| `total_views` | integer |  | Toplam görüntüleme |
| `nbr_document` | integer |  | Bölümdeki belge sayısı |
| `nbr_video` | integer |  | Bölümdeki video sayısı |
| `nbr_infographic` | integer |  | Bölümdeki görsel sayısı |
| `nbr_article` | integer |  | Bölümdeki makale sayısı |
| `nbr_quiz` | integer |  | Bölümdeki sınav sayısı |
| `nbr_certification` | integer |  | Bölümdeki sertifika sayısı [`website_slides_survey` modülü] |
| `total_slides` | integer |  | Bölümdeki içerik sayısı |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `channel_id`, `slide_category`, `source_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `channel_id` | [`slide_channel`](#slide_channel) | `slide_channel.id` alanına eşit |
| `category_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | `survey_survey.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`rel_slide_tag`](25-iliski-tablolari.md#rel_slide_tag) (`slide_id`, `tag_id` → [`slide_tag`](#slide_tag))

## slide_slide_partner

Katılımcıların içerik bazında ilerlemesi

> Odoo modeli `slide.slide.partner`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `partner_id` | integer |  | Katılımcı |
| `slide_id` | integer |  | İçerik |
| `channel_id` | integer |  | Kurs |
| `vote` | integer |  | Oy (1: Beğendi, -1: Beğenmedi, 0: Oy yok) |
| `completed` | boolean |  | Tamamladı mı? |
| `quiz_attempts_count` | integer |  | Sınav deneme sayısı |
| `survey_scoring_success` | boolean |  | Sertifika sınavını geçti mi? [`website_slides_survey` modülü] |

**Boş olamaz:** `partner_id`, `slide_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `slide_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |
| `channel_id` | [`slide_channel`](#slide_channel) | `slide_channel.id` alanına eşit |

## slide_question

Kurs sınavı soruları

> Odoo modeli `slide.question`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `question` | jsonb |  | Soru [çevrilebilir] |
| `slide_id` | integer |  | İçerik |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `question`, `slide_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |

## slide_answer

Kurs sınavı yanıt seçenekleri

> Odoo modeli `slide.answer`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `text_value` | jsonb |  | Yanıt [çevrilebilir] |
| `is_correct` | boolean |  | Doğru mu? |
| `question_id` | integer |  | Soru |
| `comment` | jsonb |  | Seçilince gösterilen açıklama [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `text_value`, `question_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `question_id` | [`slide_question`](#slide_question) | `slide_question.id` alanına eşit |

## slide_slide_resource

İçeriğe eklenen dosya ve bağlantılar

> Odoo modeli `slide.slide.resource`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `slide_id` | integer |  | İçerik |
| `resource_type` | varchar |  | Tür (file: Dosya, url: Bağlantı) |
| `file_name` | varchar |  | Dosya adı |
| `link` | varchar |  | Bağlantı |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `slide_id`, `resource_type`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |

## slide_embed

İçeriğin başka sitelerde görüntülenme sayıları

> Odoo modeli `slide.embed`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `slide_id` | integer |  | İçerik |
| `count_views` | integer |  | Görüntülenme sayısı |
| `url` | varchar |  | İçeriği gösteren site |

**Boş olamaz:** `slide_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | `slide_slide.id` alanına eşit |

## slide_tag

Kurs içeriği etiketleri

> Odoo modeli `slide.tag`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |

**Boş olamaz:** `name`

## slide_channel_tag

Kurs etiketleri

> Odoo modeli `slide.channel.tag`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `group_id` | integer |  | Etiket grubu |
| `group_sequence` | integer |  | Grubun sırası |
| `sequence` | integer |  | Sıra |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `group_id`, `sequence`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `group_id` | [`slide_channel_tag_group`](#slide_channel_tag_group) | `slide_channel_tag_group.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`slide_channel_tag_rel`](25-iliski-tablolari.md#slide_channel_tag_rel) (`tag_id`, `channel_id` → [`slide_channel`](#slide_channel))

## slide_channel_tag_group

Kurs etiketi grupları

> Odoo modeli `slide.channel.tag.group`, `website_slides` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `is_published` | boolean |  | Web sitesinde yayımlandı mı? |
| `publish_on` | timestamp |  | Yayımlanması planlanan zaman |
| `published_date` | timestamp |  | Yayımlandığı zaman |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `sequence`
