# Hesap Tablosu Panoları Modülü

[← Ana sayfa](../README.md) · 4 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`spreadsheet_dashboard`](#spreadsheet_dashboard) | Hesap tablosu panoları | 5 |
| [`spreadsheet_dashboard_group`](#spreadsheet_dashboard_group) | Pano bölümleri | 2 |
| [`spreadsheet_dashboard_share`](#spreadsheet_dashboard_share) | Panonun bağlantıyla paylaşılan kopyaları | 4 |
| [`spreadsheet_dashboard_favorite_filters`](#spreadsheet_dashboard_favorite_filters) | Panolarda kaydedilen süzgeçler | 5 |

## spreadsheet_dashboard

Hesap tablosu panoları

> Odoo modeli `spreadsheet.dashboard`, `spreadsheet_dashboard` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Pano adı [çevrilebilir] |
| `dashboard_group_id` | integer |  | Pano bölümü |
| `sample_dashboard_file_path` | varchar |  | Örnek panonun dosyası |
| `is_published` | boolean |  | Panolar ekranında görünsün mü? |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`, `dashboard_group_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dashboard_group_id` | [`spreadsheet_dashboard_group`](#spreadsheet_dashboard_group) | `spreadsheet_dashboard_group.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_company_spreadsheet_dashboard_rel`](25-iliski-tablolari.md#res_company_spreadsheet_dashboard_rel) (`spreadsheet_dashboard_id`, `res_company_id` → [`res_company`](01-kisi-sirket-kullanici.md#res_company)); [`res_groups_spreadsheet_dashboard_rel`](25-iliski-tablolari.md#res_groups_spreadsheet_dashboard_rel) (`spreadsheet_dashboard_id`, `res_groups_id` → [`res_groups`](01-kisi-sirket-kullanici.md#res_groups)); [`res_users_spreadsheet_dashboard_rel`](25-iliski-tablolari.md#res_users_spreadsheet_dashboard_rel) (`spreadsheet_dashboard_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users)); [`ir_model_spreadsheet_dashboard_rel`](25-iliski-tablolari.md#ir_model_spreadsheet_dashboard_rel) (`spreadsheet_dashboard_id`, `ir_model_id` → [`ir_model`](24-sistem.md#ir_model)); [`spreadsheet_dashboard_allowed_users_rel`](25-iliski-tablolari.md#spreadsheet_dashboard_allowed_users_rel) (`spreadsheet_dashboard_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))

## spreadsheet_dashboard_group

Pano bölümleri

> Odoo modeli `spreadsheet.dashboard.group`, `spreadsheet_dashboard` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | jsonb |  | Ad [çevrilebilir] |
| `sequence` | integer |  | Sıra |

**Boş olamaz:** `name`

## spreadsheet_dashboard_share

Panonun bağlantıyla paylaşılan kopyaları

> Odoo modeli `spreadsheet.dashboard.share`, `spreadsheet_dashboard` modülüyle gelir.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `dashboard_id` | integer |  | Pano |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |
| `access_token` | varchar |  | Dışarıdan bağlantıyla erişimde kullanılan güvenlik anahtarı |

**Boş olamaz:** `name`, `dashboard_id`, `access_token`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dashboard_id` | [`spreadsheet_dashboard`](#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |

## spreadsheet_dashboard_favorite_filters

Panolarda kaydedilen süzgeçler

> Odoo modeli `spreadsheet.dashboard.favorite.filters`, `spreadsheet_dashboard` modülüyle gelir.

> 20.0'da geldi, 18.0 ve 19.0'da yoktur.

**Birincil anahtar:** `id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | varchar |  | Ad |
| `dashboard_id` | integer |  | Pano |
| `global_filters` | jsonb |  | Süzgeç değerleri |
| `is_default` | boolean |  | Varsayılan mı? |
| `active` | boolean |  | Kayıt etkin mi? false ise arşivlenmiştir, ekranlarda görünmez |

**Boş olamaz:** `name`, `dashboard_id`

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dashboard_id` | [`spreadsheet_dashboard`](#spreadsheet_dashboard) | `spreadsheet_dashboard.id` alanına eşit |

**Çoktan çoğa ilişki tabloları:** [`res_users_spreadsheet_dashboard_favorite_filters_rel`](25-iliski-tablolari.md#res_users_spreadsheet_dashboard_favorite_filters_rel) (`spreadsheet_dashboard_favorite_filters_id`, `res_users_id` → [`res_users`](01-kisi-sirket-kullanici.md#res_users))
