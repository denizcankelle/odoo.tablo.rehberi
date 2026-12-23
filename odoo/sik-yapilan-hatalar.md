# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. Taslak ve iptal belgeleri toplamak

Taslak faturalar da `account_move` tablosundadır. Muhasebe raporlarında `state = 'posted'`, satırdan gidiyorsanız `parent_state = 'posted'` koşulunu yazın.

## 2. Şirketi süzmemek

Aynı veritabanındaki bütün şirketlerin kayıtları birliktedir. Belge tablolarında `company_id` koşulu koyun. Ortak kartlarda `company_id` boş olabileceği için `company_id = 1 OR company_id IS NULL` yazın.

## 3. `product_id` ile ürün şablonuna bağlanmak

Satırlardaki `product_id`, `product_product.id` değeridir. Doğrudan `product_template.id` ile birleştirirseniz hata almazsınız ama yanlış ürünün adı gelir.

```sql
SELECT l.id, u.default_code, t.name ->> 'en_US' AS urun
FROM sale_order_line l
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id;
```

## 4. `jsonb` alanı düz metin sanmak

`WHERE name = 'Masa'` çevrilebilir alanda çalışmaz. Dili seçin: `name ->> 'tr_TR'`. Türkçesi olmayan kayıtlar için `COALESCE(name ->> 'tr_TR', name ->> 'en_US')` yazın. Şirkete bağlı alanlarda anahtar şirketin numarasıdır: `standard_price ->> '1'`.

## 5. Saatleri çevirmemek

`timestamp` sütunlar UTC'dir. Türkiye'de gece 00.00 ile 03.00 arasındaki işlemler çevrilmezse önceki güne yazılır. Günlük ve aylık raporlarda gruplamadan önce çevirin:

```sql
SELECT CAST(date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS gun, COUNT(*)
FROM sale_order
GROUP BY 1;
```

Tek bir `AT TIME ZONE 'Europe/Istanbul'` ters yöne çevirir.

## 6. Bölüm ve not satırlarını saymak

`sale_order_line` ve `purchase_order_line` tablolarında bölüm başlıkları ve notlar da satırdır. `display_type IS NULL` koşulunu ekleyin. `account_move_line` farklıdır: orada ürün satırının değeri `product` olur, boş olan satırlar ise elle girilen fiş satırlarıdır.

## 7. Fatura satırlarının hepsini toplamak

`account_move_line` satırlarının toplamı her belgede sıfırdır; ürün, vergi ve cari satırları birliktedir. Ciro için `display_type = 'product'`, cari için hesap türü `asset_receivable` veya `liability_payable` olan satırları alın.

## 8. İşareti karıştırmak

`balance` borçta artı, alacakta eksidir; satış geliri bu yüzden eksi görünür. `amount_total` ve `amount_residual` işaretsizdir, iade faturasında da artıdır. İadeleri düşmek için `amount_total_signed` kullanın: satış iadesinde eksi gelir. Alış faturasında da eksidir.

## 9. Para birimlerini toplamak

`account_move.amount_total` ve `sale_order.amount_total` belgenin para birimindedir. Şirket para birimi için faturada `amount_total_signed`, satırda `balance` kullanın. Siparişte `currency_rate` alanına bölün: `amount_total / currency_rate`.

## 10. Kuru ters okumak

`res_currency_rate.rate`, bir birim şirket parasının dövizdeki karşılığıdır. TL çalışan şirkette dolar kuru 40 ise `rate` 0,025'tir. Kur her gün girilmemiş olabilir; tarihten önceki son satırı alın:

```sql
SELECT 1 / k.rate AS kur
FROM res_currency_rate k
JOIN res_currency c ON c.id = k.currency_id
WHERE c.name = 'USD' AND k.name <= DATE '2026-06-30' AND (k.company_id = 1 OR k.company_id IS NULL)
ORDER BY k.name DESC, k.company_id NULLS LAST
LIMIT 1;
```

Kurlar kök şirkete yazılır; şubede çalışıyorsanız ana şirketin numarasını verin.

## 11. Stoku hareketlerden toplamak

Güncel stok için `stock_quant` yeterlidir. Hareketlerden hesaplayacaksanız (geçmiş tarih için) `state = 'done'` koşulunu koyun, konumların `usage` değerine bakın ve `quantity_product_uom` alanını kullanın; `quantity` hareketin kendi birimindedir. `quantity_product_uom` 20.0'da geldi, önceki sürümlerde birim çevrimini kendiniz yapmalısınız.

## 12. Arşivlenmiş kaydı unutmak

`active = false` olan kartlar ekranda görünmez ama eski belgelerde kullanılır. Belge raporunda kartın `active` alanına koşul koymayın; güncel liste isterken koyun. Kaybedilen fırsatlar da arşivlidir.

## 13. Hesap kodunu `code` sütununda aramak

18.0'dan beri `account_account` tablosunda `code` sütunu yoktur. Kod `code_store` içinde kök şirketin numarasıyla durur: `code_store ->> '1'`. Hesabın şirketleri de [`account_account_res_company_rel`](../moduller/25-iliski-tablolari.md#account_account_res_company_rel) tablosundadır, `company_id` sütunu yoktur.

## 14. Başlık tutarını satırla birleştirip toplamak

`sale_order.amount_total` sipariş toplamıdır. Satırlarla birleştirince satır sayısı kadar tekrarlanır. Toplamı satırın `price_subtotal` alanından alın.

## 15. Çoktan çoğa ilişkide satırların çoğalması

Vergi, etiket, kategori gibi ilişki tablolarıyla birleştirince satır, bağlı kayıt sayısı kadar çoğalır. Tutarları önce toplayın veya `string_agg` ile tek satıra indirin.

```sql
SELECT s.name, s.amount_total,
       (SELECT string_agg(e.name ->> 'en_US', ', ')
        FROM sale_order_tag_rel x JOIN crm_tag e ON e.id = x.tag_id
        WHERE x.order_id = s.id) AS etiketler
FROM sale_order s;
```

## 16. Numarayı benzersiz sanmak

Fatura numarası (`account_move.name`) taslakta boştur ve farklı şirketlerde aynı olabilir. Kayıtları her zaman `id` ile bağlayın.

## 17. Kurs bölümünü, forum yanıtını veya anket denemesini saymak

Aynı tabloda farklı türden satırlar durur:

- `slide_slide`: `is_category = true` olan satır kurs içeriği değil bölüm başlığıdır.
- `forum_post`: `parent_id` doluysa soru değil yanıttır.
- `survey_question`: `is_page = true` olan satır soru değil bölümdür.
- `survey_user_input`: `test_entry = true` olan satır denemedir.
- `mailing_trace`: `is_test_trace = true` olan satır deneme gönderimidir.
- `account_analytic_line`: `project_id` boşsa zaman çizelgesi değil muhasebe kaydıdır.

## 18. Tablolara doğrudan yazmak

`INSERT`, `UPDATE` ve `DELETE` ile Odoo tablolarını değiştirmeyin. Saklanan hesaplama alanları, stok bakiyesi ve muhasebe zinciri güncellenmez, veri bozulur. Kayıt atmak için içe aktarma ekranını, API'yi veya sunucu işlemlerini kullanın. Rapor için yalnızca okuma yetkisi olan ayrı bir PostgreSQL kullanıcısı açın.

## 19. Gizli bilgileri dışa aktarmak

`res_users`, `ir_mail_server`, `fetchmail_server`, `payment_provider`, `ir_config_parameter`, `res_users_settings`, `res_users_apikeys`, `res_company_ldap`, `iap_account` ve `certificate_key` tablolarında parola özeti, parola veya anahtar bulunur. Raporlarda `SELECT *` yerine gereken sütunları yazın.
