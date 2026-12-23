# Blog and Forum

[← Home](../README.md) · [Türkçe](../../moduller/27-blog-forum.md) · 10 tables

| Table | Description |
|---|---|
| [`blog_blog`](#blog_blog) | Blogs |
| [`blog_post`](#blog_post) | Blog posts |
| [`blog_tag`](#blog_tag) | Blog tags |
| [`blog_tag_category`](#blog_tag_category) | Blog tag categories |
| [`forum_forum`](#forum_forum) | Forums |
| [`forum_post`](#forum_post) | Forum questions and answers |
| [`forum_post_comment`](#forum_post_comment) | Comments on forum posts |
| [`forum_post_reason`](#forum_post_reason) | Reasons for closing forum posts |
| [`forum_post_vote`](#forum_post_vote) | Forum votes |
| [`forum_tag`](#forum_tag) | Forum tags |

## blog_blog

Blogs

> Odoo model `blog.blog`, added by the `website_blog` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Blog name [translatable] |
| `subtitle` | jsonb |  | Subtitle [translatable] |
| `content` | jsonb |  | Content of the blog page [translatable] |
| `cover_properties` | text |  | Cover image settings |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## blog_post

Blog posts

> Odoo model `blog.post`, added by the `website_blog` module.

> Views of the post are counted in `visits`; comments are in `mail_message` with `model = 'blog.post'`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Post title [translatable] |
| `subtitle` | jsonb |  | Subtitle [translatable] |
| `author_id` | integer |  | Author |
| `author_name` | varchar |  | Author's name |
| `blog_id` | integer |  | Blog |
| `content` | jsonb |  | HTML content of the post [translatable] |
| `teaser_manual` | jsonb |  | Summary written manually [translatable] |
| `visits` | integer |  | Number of views |
| `recommended_next_post_id` | integer |  | Post recommended at the end |
| `cover_properties` | text |  | Cover image settings |
| `header_visible` | boolean |  | Show the page header? |
| `footer_visible` | boolean |  | Show the page footer? |
| `breadcrumb_visible` | boolean |  | Show the breadcrumb? |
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
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `author_id` | [`res_partner`](01-kisi-sirket-kullanici.md#res_partner) | Equals res_partner.id |
| `blog_id` | [`blog_blog`](#blog_blog) | Equals blog_blog.id |
| `recommended_next_post_id` | [`blog_post`](#blog_post) | Equals blog_post.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## blog_tag

Blog tags

> Odoo model `blog.tag`, added by the `website_blog` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |
| `category_id` | integer |  | Tag category |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `category_id` | [`blog_tag_category`](#blog_tag_category) | Equals blog_tag_category.id |

## blog_tag_category

Blog tag categories

> Odoo model `blog.tag.category`, added by the `website_blog` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Name [translatable] |

## forum_forum

Forums

> Odoo model `forum.forum`, added by the `website_forum` module.

> Fields starting with `karma_` give the points needed for an action; fields starting with `karma_gen_` give the points gained or lost by it.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Forum name [translatable] |
| `mode` | varchar |  | Type (questions: Questions and answers, discussions: Discussions) |
| `privacy` | varchar |  | Who can see it? (public: Everyone, connected: Logged-in users, private: Selected group) |
| `authorized_group_id` | integer |  | Group that can see the private forum |
| `faq` | jsonb |  | Guidelines page [translatable] |
| `welcome_message` | jsonb |  | Welcome text [translatable] |
| `default_order` | varchar |  | Default sorting (create_date desc: Newest, last_activity_date desc: Last updated, vote_count desc: Most votes, relevancy desc: Relevance, child_count desc: Most answered) |
| `relevancy_post_vote` | double precision |  | Effect of votes on relevance |
| `relevancy_time_decay` | double precision |  | Effect of time on relevance |
| `allow_share` | boolean |  | Suggest sharing? |
| `karma_gen_question_new` | integer |  | Points for asking a question |
| `karma_gen_question_upvote` | integer |  | Points for a question that gets an upvote |
| `karma_gen_question_downvote` | integer |  | Points for a question that gets a downvote |
| `karma_gen_answer_upvote` | integer |  | Points for an answer that gets an upvote |
| `karma_gen_answer_downvote` | integer |  | Points for an answer that gets a downvote |
| `karma_gen_answer_accept` | integer |  | Points for accepting an answer |
| `karma_gen_answer_accepted` | integer |  | Points for having an answer accepted |
| `karma_gen_answer_flagged` | integer |  | Points for an answer flagged as offensive |
| `karma_ask` | integer |  | Points needed to ask a question |
| `karma_answer` | integer |  | Points needed to answer |
| `karma_edit_own` | integer |  | Points needed to edit your own posts |
| `karma_edit_all` | integer |  | Points needed to edit all posts |
| `karma_edit_retag` | integer |  | Points needed to change tags |
| `karma_close_own` | integer |  | Points needed to close your own posts |
| `karma_close_all` | integer |  | Points needed to close all posts |
| `karma_unlink_own` | integer |  | Points needed to delete your own posts |
| `karma_unlink_all` | integer |  | Points needed to delete all posts |
| `karma_tag_create` | integer |  | Points needed to create tags |
| `karma_upvote` | integer |  | Points needed to upvote |
| `karma_downvote` | integer |  | Points needed to downvote |
| `karma_answer_accept_own` | integer |  | Points needed to accept an answer to your own question |
| `karma_answer_accept_all` | integer |  | Points needed to accept an answer to any question |
| `karma_comment_own` | integer |  | Points needed to comment on your own posts |
| `karma_comment_all` | integer |  | Points needed to comment on all posts |
| `karma_comment_convert_own` | integer |  | Points needed to convert your own comments to answers |
| `karma_comment_convert_all` | integer |  | Points needed to convert all comments to answers |
| `karma_comment_unlink_own` | integer |  | Points needed to delete your own comments |
| `karma_comment_unlink_all` | integer |  | Points needed to delete all comments |
| `karma_flag` | integer |  | Points needed to flag a post as offensive |
| `karma_dofollow` | integer |  | Points needed for your links to be followed by search engines |
| `karma_editor` | integer |  | Points needed to add images and links |
| `karma_user_bio` | integer |  | Points needed for your biography to be shown |
| `karma_post` | integer |  | Points needed to post without approval |
| `karma_moderate` | integer |  | Points needed to moderate posts |
| `slide_channel_id` | integer |  | Linked course [`website_slides_forum` module] |
| `description` | jsonb |  | Description [translatable] |
| `website_id` | integer |  | Website where it applies; empty means all |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `sequence` | integer |  | Sequence |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `authorized_group_id` | [`res_groups`](01-kisi-sirket-kullanici.md#res_groups) | Equals res_groups.id |
| `slide_channel_id` | [`slide_channel`](28-e-ogrenme.md#slide_channel) | Equals slide_channel.id |
| `website_id` | [`website`](18-web-magaza.md#website) | Equals website.id |

## forum_post

Forum questions and answers

> Odoo model `forum.post`, added by the `website_forum` module.

> If `parent_id` is empty it is a question; if set, it is an answer to that question. The person who asked or answered is in `create_uid`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Title (can be empty on answers) |
| `state` | varchar |  | Status (active: Active, pending: Pending approval, close: Closed, offensive: Offensive, flagged: Flagged) |
| `forum_id` | integer |  | Forum |
| `parent_id` | integer |  | Question being answered |
| `content` | text |  | HTML content |
| `plain_content` | text |  | Plain text content |
| `views` | integer |  | Number of views |
| `write_date_content` | timestamp |  | Time the content last changed |
| `last_activity_date` | timestamp |  | Time of the last activity |
| `relevancy` | double precision |  | Relevance score |
| `vote_count` | integer |  | Total votes |
| `favourite_count` | integer |  | Number of users who added it to their favorites |
| `is_correct` | boolean |  | Was it chosen as the correct answer? |
| `self_reply` | boolean |  | Did they answer their own question? |
| `child_count` | integer |  | Number of answers |
| `has_validated_answer` | boolean |  | Does it have an accepted answer? |
| `flag_user_id` | integer |  | Flagged as offensive by |
| `moderator_id` | integer |  | Reviewed by |
| `closed_reason_id` | integer |  | Closing reason |
| `closed_uid` | integer |  | Closed by |
| `closed_date` | timestamp |  | Closing time |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `active` | boolean |  | Is the record active? false means archived and hidden from screens |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_id` | [`forum_forum`](#forum_forum) | Equals forum_forum.id |
| `parent_id` | [`forum_post`](#forum_post) | Equals forum_post.id |
| `flag_user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `moderator_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `closed_reason_id` | [`forum_post_reason`](#forum_post_reason) | Equals forum_post_reason.id |
| `closed_uid` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## forum_post_comment

Comments on forum posts

> Odoo model `forum.post.comment`, added by the `website_forum` module.

> New in 20.0; in earlier versions comments were only in `mail_message`.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `body` | text |  | Comment |
| `post_id` | integer |  | Post commented on |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `post_id` | [`forum_post`](#forum_post) | Equals forum_post.id |

## forum_post_reason

Reasons for closing forum posts

> Odoo model `forum.post.reason`, added by the `website_forum` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | jsonb |  | Reason [translatable] |
| `reason_type` | varchar |  | Type (basic: Basic, offensive: Offensive content) |

## forum_post_vote

Forum votes

> Odoo model `forum.post.vote`, added by the `website_forum` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `user_id` | integer |  | Voter |
| `post_id` | integer |  | Post voted on |
| `vote` | varchar |  | Vote (1: Up, -1: Down, 0: Withdrawn) |
| `forum_id` | integer |  | Forum |
| `recipient_id` | integer |  | Owner of the post |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `user_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |
| `post_id` | [`forum_post`](#forum_post) | Equals forum_post.id |
| `forum_id` | [`forum_forum`](#forum_forum) | Equals forum_forum.id |
| `recipient_id` | [`res_users`](01-kisi-sirket-kullanici.md#res_users) | Equals res_users.id |

## forum_tag

Forum tags

> Odoo model `forum.tag`, added by the `website_forum` module.

**Primary key:** `id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | varchar |  | Name |
| `forum_id` | integer |  | Forum |
| `posts_count` | integer |  | Number of posts |
| `is_seo_optimized` | boolean |  | Is the search engine information filled in? |
| `website_meta_title` | jsonb |  | Search engine title [translatable] |
| `website_meta_description` | jsonb |  | Search engine description [translatable] |
| `website_meta_keywords` | jsonb |  | Search engine keywords [translatable] |
| `website_meta_og_img` | varchar |  | Image for social media sharing |
| `seo_name` | jsonb |  | Name in the page address (URL) [translatable] |
| `color` | integer |  | Number of the color used on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `forum_id` | [`forum_forum`](#forum_forum) | Equals forum_forum.id |
