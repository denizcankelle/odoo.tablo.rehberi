# eLearning

[← Home](../README.md) · [Türkçe](../../moduller/28-e-ogrenme.md) · 11 tables

| Table | Description |
|---|---|
| [`slide_channel`](#slide_channel) | Courses (eLearning) |
| [`slide_channel_partner`](#slide_channel_partner) | Course attendees |
| [`slide_slide`](#slide_slide) | Course contents: videos, documents, articles, quizzes |
| [`slide_slide_partner`](#slide_slide_partner) | Progress of attendees by content |
| [`slide_question`](#slide_question) | Course quiz questions |
| [`slide_answer`](#slide_answer) | Answer options of course quizzes |
| [`slide_slide_resource`](#slide_slide_resource) | Files and links added to the content |
| [`slide_embed`](#slide_embed) | Number of views of the content on other websites |
| [`slide_tag`](#slide_tag) | Course content tags |
| [`slide_channel_tag`](#slide_channel_tag) | Course tags |
| [`slide_channel_tag_group`](#slide_channel_tag_group) | Course tag groups |

## slide_channel

Courses (eLearning)

> Odoo model `slide.channel`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Course name [translatable] |
| `product_id` | integer |  | Product of the paid course [`website_sale_slides` module] |
| `user_id` | integer |  | Responsible |
| `channel_type` | varchar |  | Type (training: Training, documentation: Documentation library) |
| `description` | jsonb |  | Description [translatable] |
| `description_short` | jsonb |  | Short description [translatable] |
| `description_html` | jsonb |  | Detailed description [translatable] |
| `enroll` | varchar |  | Enrollment (public: Everyone, invite: By invitation, payment: Paid) |
| `enroll_msg` | jsonb |  | Enrollment information [translatable] |
| `visibility` | varchar |  | Who can see it? (public: Everyone, connected: Logged-in users, members: Attendees, link: Anyone with the link) |
| `slide_last_update` | date |  | Date of the last update |
| `promote_strategy` | varchar |  | Featured content (latest: Newest, most_voted: Most voted, most_viewed: Most viewed, specific: Chosen manually, none: None) |
| `promoted_slide_id` | integer |  | Content being featured |
| `nbr_document` | integer |  | Number of documents |
| `nbr_video` | integer |  | Number of videos |
| `nbr_infographic` | integer |  | Number of images |
| `nbr_article` | integer |  | Number of articles |
| `nbr_quiz` | integer |  | Number of quizzes |
| `nbr_certification` | integer |  | Number of certifications [`website_slides_survey` module] |
| `total_slides` | integer |  | Number of contents |
| `total_views` | integer |  | Number of views |
| `total_votes` | integer |  | Number of votes |
| `total_time` | numeric |  | Total duration (hours) |
| `allow_comment` | boolean |  | Allow reviews? |
| `publish_template_id` | integer |  | New content email template |
| `share_channel_template_id` | integer |  | Course sharing email template |
| `share_slide_template_id` | integer |  | Content sharing email template |
| `completed_template_id` | integer |  | Course completion email template |
| `karma_gen_channel_rank` | integer |  | Points given for reviewing the course |
| `karma_gen_channel_finish` | integer |  | Points given for finishing the course |
| `karma_review` | integer |  | Points needed to write a review |
| `karma_slide_comment` | integer |  | Points needed to write a comment |
| `karma_slide_vote` | integer |  | Points needed to vote |
| `forum_id` | integer |  | Forum of the course [`website_slides_forum` module] |
| `cover_properties` | text |  | Cover image settings |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `rating_last_value` | double precision |  | Last rating received |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |
| `access_token` | varchar |  | Security token used for access through an external link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `product_id` | [`product_product`](08-urun.md#product_product) | Equals product_product.id |
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `promoted_slide_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |
| `publish_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `share_channel_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `share_slide_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `completed_template_id` | [`mail_template`](21-mesajlasma.md#mail_template) | Equals mail_template.id |
| `forum_id` | [`forum_forum`](27-blog-forum.md#forum_forum) | Equals forum_forum.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## slide_channel_partner

Course attendees

> Odoo model `slide.channel.partner`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Attendee |
| `channel_id` | integer |  | Course |
| `member_status` | varchar |  | Status (invited: Invited, joined: Not started, ongoing: Ongoing, completed: Completed) |
| `completion` | integer |  | Completion percentage |
| `completion_date` | timestamp |  | Completion time |
| `completed_slides_count` | integer |  | Number of completed contents |
| `last_invitation_date` | timestamp |  | Time of the last invitation |
| `survey_certification_success` | boolean |  | Did they get certified? [`website_slides_survey` module] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `channel_id` | [`slide_channel`](#slide_channel) | Equals slide_channel.id |

## slide_slide

Course contents: videos, documents, articles, quizzes

> Odoo model `slide.slide`, added by the `website_slides` module.

> Rows with `is_category = true` are section headings, not contents.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Content title [translatable] |
| `user_id` | integer |  | Added by |
| `channel_id` | integer |  | Course |
| `category_id` | integer |  | Section it belongs to |
| `is_category` | boolean |  | Is it a section heading? |
| `slide_category` | varchar |  | Content type (infographic: Image, article: Article, document: Document, video: Video, quiz: Quiz, certification: Certification) |
| `slide_type` | varchar |  | Detailed type (file format or video source). Values: `image`, `article`, `quiz`, `pdf`, `sheet`, `doc`, `slides`, `youtube_video`, `google_drive_video`, `vimeo_video`, `certification` |
| `source_type` | varchar |  | Source (local_file: Uploaded file, external: Google Drive) |
| `url` | varchar |  | External address |
| `is_preview` | boolean |  | Can non-attendees see it too? |
| `completion_time` | numeric |  | Duration (hours) |
| `survey_id` | integer |  | Certification survey [`website_slides_survey` module] |
| `slide_resource_downloadable` | boolean |  | Can it be downloaded? |
| `html_content` | jsonb |  | Content of the article [translatable] |
| `quiz_first_attempt_reward` | integer |  | Points for passing the quiz on the first attempt |
| `quiz_second_attempt_reward` | integer |  | Points for passing on the second attempt |
| `quiz_third_attempt_reward` | integer |  | Points for passing on the third attempt |
| `quiz_fourth_attempt_reward` | integer |  | Points for passing on later attempts |
| `likes` | integer |  | Number of likes |
| `dislikes` | integer |  | Number of dislikes |
| `slide_views` | integer |  | Number of views by attendees |
| `public_views` | integer |  | Number of views by non-attendees |
| `total_views` | integer |  | Total views |
| `nbr_document` | integer |  | Number of documents in the section |
| `nbr_video` | integer |  | Number of videos in the section |
| `nbr_infographic` | integer |  | Number of images in the section |
| `nbr_article` | integer |  | Number of articles in the section |
| `nbr_quiz` | integer |  | Number of quizzes in the section |
| `nbr_certification` | integer |  | Number of certifications in the section [`website_slides_survey` module] |
| `total_slides` | integer |  | Number of contents in the section |
| `description` | jsonb |  | Description [translatable] |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `channel_id` | [`slide_channel`](#slide_channel) | Equals slide_channel.id |
| `category_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |
| `survey_id` | [`survey_survey`](23-anket-bulten.md#survey_survey) | Equals survey_survey.id |

## slide_slide_partner

Progress of attendees by content

> Odoo model `slide.slide.partner`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `partner_id` | integer |  | Attendee |
| `slide_id` | integer |  | Content |
| `channel_id` | integer |  | Course |
| `vote` | integer |  | Vote (1: Liked, -1: Disliked, 0: No vote) |
| `completed` | boolean |  | Completed? |
| `quiz_attempts_count` | integer |  | Number of quiz attempts |
| `survey_scoring_success` | boolean |  | Did they pass the certification exam? [`website_slides_survey` module] |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `partner_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `slide_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |
| `channel_id` | [`slide_channel`](#slide_channel) | Equals slide_channel.id |

## slide_question

Course quiz questions

> Odoo model `slide.question`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `question` | jsonb |  | Question [translatable] |
| `slide_id` | integer |  | Content |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |

## slide_answer

Answer options of course quizzes

> Odoo model `slide.answer`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `text_value` | jsonb |  | Answer [translatable] |
| `is_correct` | boolean |  | Is it correct? |
| `question_id` | integer |  | Question |
| `comment` | jsonb |  | Explanation shown when selected [translatable] |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `question_id` | [`slide_question`](#slide_question) | Equals slide_question.id |

## slide_slide_resource

Files and links added to the content

> Odoo model `slide.slide.resource`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `slide_id` | integer |  | Content |
| `resource_type` | varchar |  | Type (file: File, url: Link) |
| `file_name` | varchar |  | File name |
| `link` | varchar |  | Link |
| `sequence` | integer |  | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |

## slide_embed

Number of views of the content on other websites

> Odoo model `slide.embed`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `slide_id` | integer |  | Content |
| `count_views` | integer |  | Number of views |
| `url` | varchar |  | Website showing the content |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slide_id` | [`slide_slide`](#slide_slide) | Equals slide_slide.id |

## slide_tag

Course content tags

> Odoo model `slide.tag`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |

## slide_channel_tag

Course tags

> Odoo model `slide.channel.tag`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `group_id` | integer |  | Tag group |
| `group_sequence` | integer |  | Position of the group |
| `sequence` | integer |  | Sequence |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `group_id` | [`slide_channel_tag_group`](#slide_channel_tag_group) | Equals slide_channel_tag_group.id |

## slide_channel_tag_group

Course tag groups

> Odoo model `slide.channel.tag.group`, added by the `website_slides` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `is_published` | boolean |  | Published on the website? |
| `publish_on` | timestamp |  | Planned publication time |
| `published_date` | timestamp |  | Time of publication |
| `sequence` | integer |  | Sequence |
