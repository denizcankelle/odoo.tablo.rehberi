# Blog ve Forum Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`blog_blog`](#blog_blog) | Bloglar | 13 |
| [`blog_post`](#blog_post) | Blog yazıları | 24 |
| [`blog_tag`](#blog_tag) | Blog etiketleri | 9 |
| [`blog_tag_category`](#blog_tag_category) | Blog etiketi kategorileri | 1 |
| [`forum_forum`](#forum_forum) | Forumlar | 55 |
| [`forum_post`](#forum_post) | Forum soruları ve yanıtları | 28 |
| [`forum_post_comment`](#forum_post_comment) | Forum yazılarına yapılan yorumlar | 2 |
| [`forum_post_reason`](#forum_post_reason) | Forum yazısı kapatma nedenleri | 2 |
| [`forum_post_vote`](#forum_post_vote) | Forum oyları | 5 |
| [`forum_tag`](#forum_tag) | Forum etiketleri | 10 |

## blog_blog

Bloglar

> Odoo modeli `blog.blog`, `website_blog` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Blog adı [çevrilebilir] |
| `subtitle` | jsonb |  | Alt başlık [çevrilebilir] |
| `content` | jsonb |  | Blog sayfasının içeriği [çevrilebilir] |
| `cover_properties` | text |  | Kapak görseli ayarları |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## blog_post

Blog yazıları

> Odoo modeli `blog.post`, `website_blog` modülüyle gelir.

> Yazının görüntülenmesi `visits` alanında sayılır; yorumlar `mail_message` tablosunda `model = 'blog.post'` ile durur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Yazının başlığı [çevrilebilir] |
| `subtitle` | jsonb |  | Alt başlık [çevrilebilir] |
| `author_id` | integer |  | Yazar |
| `author_name` | varchar |  | Yazarın adı |
| `blog_id` | integer |  | Blog |
| `content` | jsonb |  | Yazının HTML içeriği [çevrilebilir] |
| `teaser_manual` | jsonb |  | Elle yazılan özet [çevrilebilir] |
| `visits` | integer |  | Görüntülenme sayısı |
| `recommended_next_post_id` | integer |  | Sonunda önerilen yazı |
| `cover_properties` | text |  | Kapak görseli ayarları |
| `header_visible` | boolean |  | Sayfa başlığı gösterilsin mi? |
| `footer_visible` | boolean |  | Sayfa altlığı gösterilsin mi? |
| `breadcrumb_visible` | boolean |  | Gezinme yolu gösterilsin mi? |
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
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `blog_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | `res_partner.id` alanına eşit |
| `blog_id` | [`blog_blog`](#blog_blog) | `blog_blog.id` alanına eşit |
| `recommended_next_post_id` | [`blog_post`](#blog_post) | `blog_post.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`blog_post_blog_tag_rel`](25-iliski-tablolari.md#blog_post_blog_tag_rel) (`blog_post_id`, `blog_tag_id` → [`blog_tag`](#blog_tag))

## blog_tag

Blog etiketleri

> Odoo modeli `blog.tag`, `website_blog` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `category_id` | integer |  | Etiket kategorisi |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `category_id` | [`blog_tag_category`](#blog_tag_category) | `blog_tag_category.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`blog_post_blog_tag_rel`](25-iliski-tablolari.md#blog_post_blog_tag_rel) (`blog_tag_id`, `blog_post_id` → [`blog_post`](#blog_post))

## blog_tag_category

Blog etiketi kategorileri

> Odoo modeli `blog.tag.category`, `website_blog` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |

**Boş olamaz:** `name`

## forum_forum

Forumlar

> Odoo modeli `forum.forum`, `website_forum` modülüyle gelir.

> `karma_` ile başlayan alanlar o işlem için gereken puanı, `karma_gen_` ile başlayanlar o işlemin kazandırdığı veya kaybettirdiği puanı gösterir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Forum adı [çevrilebilir] |
| `mode` | varchar |  | Tür (questions: Soru ve yanıt, discussions: Tartışma) |
| `privacy` | varchar |  | Kimler görür? (public: Herkes, connected: Giriş yapanlar, private: Seçilen grup) |
| `authorized_group_id` | integer |  | Özel forumu görebilen grup |
| `faq` | jsonb |  | Kurallar sayfası [çevrilebilir] |
| `welcome_message` | jsonb |  | Karşılama metni [çevrilebilir] |
| `default_order` | varchar |  | Varsayılan sıralama (create_date desc: En yeni, last_activity_date desc: Son güncellenen, vote_count desc: En çok oy, relevancy desc: İlgililik, child_count desc: En çok yanıt) |
| `relevancy_post_vote` | double precision |  | İlgililik hesabında oyların etkisi |
| `relevancy_time_decay` | double precision |  | İlgililik hesabında zamanın etkisi |
| `allow_share` | boolean |  | Paylaşım önerilsin mi? |
| `karma_gen_question_new` | integer |  | Soru sormanın puanı |
| `karma_gen_question_upvote` | integer |  | Sorusu artı oy alana puan |
| `karma_gen_question_downvote` | integer |  | Sorusu eksi oy alana puan |
| `karma_gen_answer_upvote` | integer |  | Yanıtı artı oy alana puan |
| `karma_gen_answer_downvote` | integer |  | Yanıtı eksi oy alana puan |
| `karma_gen_answer_accept` | integer |  | Bir yanıtı kabul edene puan |
| `karma_gen_answer_accepted` | integer |  | Yanıtı kabul edilene puan |
| `karma_gen_answer_flagged` | integer |  | Yanıtı uygunsuz bulunana puan |
| `karma_ask` | integer |  | Soru sormak için gereken puan |
| `karma_answer` | integer |  | Yanıt yazmak için gereken puan |
| `karma_edit_own` | integer |  | Kendi yazısını düzenlemek için gereken puan |
| `karma_edit_all` | integer |  | Bütün yazıları düzenlemek için gereken puan |
| `karma_edit_retag` | integer |  | Etiket değiştirmek için gereken puan |
| `karma_close_own` | integer |  | Kendi yazısını kapatmak için gereken puan |
| `karma_close_all` | integer |  | Bütün yazıları kapatmak için gereken puan |
| `karma_unlink_own` | integer |  | Kendi yazısını silmek için gereken puan |
| `karma_unlink_all` | integer |  | Bütün yazıları silmek için gereken puan |
| `karma_tag_create` | integer |  | Etiket açmak için gereken puan |
| `karma_upvote` | integer |  | Artı oy vermek için gereken puan |
| `karma_downvote` | integer |  | Eksi oy vermek için gereken puan |
| `karma_answer_accept_own` | integer |  | Kendi sorusunda yanıt kabul etmek için gereken puan |
| `karma_answer_accept_all` | integer |  | Bütün sorularda yanıt kabul etmek için gereken puan |
| `karma_comment_own` | integer |  | Kendi yazısına yorum için gereken puan |
| `karma_comment_all` | integer |  | Bütün yazılara yorum için gereken puan |
| `karma_comment_convert_own` | integer |  | Kendi yorumunu yanıta çevirmek için gereken puan |
| `karma_comment_convert_all` | integer |  | Bütün yorumları yanıta çevirmek için gereken puan |
| `karma_comment_unlink_own` | integer |  | Kendi yorumunu silmek için gereken puan |
| `karma_comment_unlink_all` | integer |  | Bütün yorumları silmek için gereken puan |
| `karma_flag` | integer |  | Yazıyı uygunsuz bildirmek için gereken puan |
| `karma_dofollow` | integer |  | Bağlantılarının arama motorunca izlenmesi için gereken puan |
| `karma_editor` | integer |  | Görsel ve bağlantı eklemek için gereken puan |
| `karma_user_bio` | integer |  | Tanıtım yazısının görünmesi için gereken puan |
| `karma_post` | integer |  | Onaysız yazmak için gereken puan |
| `karma_moderate` | integer |  | Yazıları onaylamak için gereken puan |
| `slide_channel_id` | integer |  | Bağlı kurs [`website_slides_forum` modülü] |
| `description` | jsonb |  | Açıklama [çevrilebilir] |
| `website_id` | integer |  | Geçerli olduğu web sitesi; boşsa hepsi |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `mode`, `default_order`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `authorized_group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | `res_groups.id` alanına eşit |
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | `slide_channel.id` alanına eşit |
| `website_id` | [`website`](18-web-magaza.md#website) | `website.id` alanına eşit |

## forum_post

Forum soruları ve yanıtları

> Odoo modeli `forum.post`, `website_forum` modülüyle gelir.

> `parent_id` boşsa soru, doluysa o soruya verilen yanıttır. Soran veya yanıtlayan kişi `create_uid` alanındadır.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Başlık (yanıtlarda boş olabilir) |
| `state` | varchar |  | Durum (active: Yayında, pending: Onay bekliyor, close: Kapalı, offensive: Uygunsuz, flagged: Bildirildi) |
| `forum_id` | integer |  | Forum |
| `parent_id` | integer |  | Yanıtlanan soru |
| `content` | text |  | HTML içerik |
| `plain_content` | text |  | Düz metin içerik |
| `views` | integer |  | Görüntülenme sayısı |
| `write_date_content` | timestamp |  | İçeriğin son değiştiği zaman |
| `last_activity_date` | timestamp |  | Son etkinlik zamanı |
| `relevancy` | double precision |  | İlgililik puanı |
| `vote_count` | integer |  | Oy toplamı |
| `favourite_count` | integer |  | Sık kullanılanlara ekleyen sayısı |
| `is_correct` | boolean |  | Doğru yanıt seçildi mi? |
| `self_reply` | boolean |  | Kendi sorusuna mı yanıt verdi? |
| `child_count` | integer |  | Yanıt sayısı |
| `has_validated_answer` | boolean |  | Kabul edilen yanıtı var mı? |
| `flag_user_id` | integer |  | Uygunsuz bildiren |
| `moderator_id` | integer |  | İnceleyen |
| `closed_reason_id` | integer |  | Kapatma nedeni |
| `closed_uid` | integer |  | Kapatan |
| `closed_date` | timestamp |  | Kapatılma zamanı |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `forum_id`, `last_activity_date`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_id` | [`forum_forum`](#forum_forum) | `forum_forum.id` alanına eşit |
| `parent_id` | [`forum_post`](#forum_post) | `forum_post.id` alanına eşit |
| `flag_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `moderator_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `closed_reason_id` | [`forum_post_reason`](#forum_post_reason) | `forum_post_reason.id` alanına eşit |
| `closed_uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`forum_tag_rel`](25-iliski-tablolari.md#forum_tag_rel) (`forum_post_id`, `forum_tag_id` → [`forum_tag`](#forum_tag)); [`forum_post_res_users_rel`](25-iliski-tablolari.md#forum_post_res_users_rel) (`forum_post_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`forum_post_follower_rel`](25-iliski-tablolari.md#forum_post_follower_rel) (`forum_post_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))

## forum_post_comment

Forum yazılarına yapılan yorumlar

> Odoo modeli `forum.post.comment`, `website_forum` modülüyle gelir.

> 20.0'da geldi; önceki sürümlerde yorumlar yalnızca `mail_message` tablosundaydı.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `body` | text |  | Yorum |
| `post_id` | integer |  | Yorum yapılan yazı |

**Boş olamaz:** `post_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `post_id` | [`forum_post`](#forum_post) | `forum_post.id` alanına eşit |

## forum_post_reason

Forum yazısı kapatma nedenleri

> Odoo modeli `forum.post.reason`, `website_forum` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Neden [çevrilebilir] |
| `reason_type` | varchar |  | Tür (basic: Olağan, offensive: Uygunsuz içerik) |

**Boş olamaz:** `name`

## forum_post_vote

Forum oyları

> Odoo modeli `forum.post.vote`, `website_forum` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `user_id` | integer |  | Oy veren |
| `post_id` | integer |  | Oy verilen yazı |
| `vote` | varchar |  | Oy (1: Artı, -1: Eksi, 0: Geri alındı) |
| `forum_id` | integer |  | Forum |
| `recipient_id` | integer |  | Yazının sahibi |

**Boş olamaz:** `user_id`, `post_id`, `vote`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |
| `post_id` | [`forum_post`](#forum_post) | `forum_post.id` alanına eşit |
| `forum_id` | [`forum_forum`](#forum_forum) | `forum_forum.id` alanına eşit |
| `recipient_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | `res_users.id` alanına eşit |

## forum_tag

Forum etiketleri

> Odoo modeli `forum.tag`, `website_forum` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `forum_id` | integer |  | Forum |
| `posts_count` | integer |  | Yazı sayısı |
| `is_seo_optimized` | boolean |  | Arama motoru bilgileri dolu mu? |
| `website_meta_title` | jsonb |  | Arama motoru başlığı [çevrilebilir] |
| `website_meta_description` | jsonb |  | Arama motoru açıklaması [çevrilebilir] |
| `website_meta_keywords` | jsonb |  | Arama motoru anahtar kelimeleri [çevrilebilir] |
| `website_meta_og_img` | varchar |  | Sosyal medya paylaşım görseli |
| `seo_name` | jsonb |  | Adresteki (URL) ad [çevrilebilir] |
| `color` | integer |  | Ekranda kullanılan renk numarası |

**Boş olamaz:** `name`, `forum_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `forum_id` | [`forum_forum`](#forum_forum) | `forum_forum.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`forum_tag_rel`](25-iliski-tablolari.md#forum_tag_rel) (`forum_tag_id`, `forum_post_id` → [`forum_post`](#forum_post)); [`forum_tag_follower_rel`](25-iliski-tablolari.md#forum_tag_follower_rel) (`forum_tag_id`, `res_partner_id` → [`res_partner`](01-kisi-sirket-kullanici.md#res_partner))
