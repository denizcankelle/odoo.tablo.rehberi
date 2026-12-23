# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

Kodlar Odoo 20.0 Community kaynak kodundan alındı. Ek modüller yeni kod ekleyebilir; kendi veritabanınızdakileri görmek için [en alttaki sorguyu](#bir-kodun-anlamını-veritabanından-bulmak) kullanın.

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi, kişi | [`res_partner`](../moduller/01-kisi-sirket-kullanici.md#res_partner) |
| Satış ve alış faturası, iade, muhasebe fişi | [`account_move`](../moduller/02-muhasebe.md#account_move), satırları [`account_move_line`](../moduller/02-muhasebe.md#account_move_line) |
| Cari bakiye, açık kalem, vade | [`account_move_line`](../moduller/02-muhasebe.md#account_move_line) |
| Hangi ödeme hangi faturayı kapattı? | [`account_partial_reconcile`](../moduller/02-muhasebe.md#account_partial_reconcile) |
| Ödeme ve tahsilat | [`account_payment`](../moduller/02-muhasebe.md#account_payment) |
| Banka ve kasa hareketi | [`account_bank_statement_line`](../moduller/02-muhasebe.md#account_bank_statement_line) |
| Hesap planı, yevmiye | [`account_account`](../moduller/02-muhasebe.md#account_account), [`account_journal`](../moduller/02-muhasebe.md#account_journal) |
| Vergi | [`account_tax`](../moduller/02-muhasebe.md#account_tax) |
| Satış teklifi ve siparişi | [`sale_order`](../moduller/05-satis.md#sale_order), [`sale_order_line`](../moduller/05-satis.md#sale_order_line) |
| Satınalma siparişi | [`purchase_order`](../moduller/07-satinalma.md#purchase_order), [`purchase_order_line`](../moduller/07-satinalma.md#purchase_order_line) |
| Satış fırsatı | [`crm_lead`](../moduller/06-crm.md#crm_lead) |
| Ürün kartı | [`product_template`](../moduller/08-urun.md#product_template), varyant [`product_product`](../moduller/08-urun.md#product_product) |
| Fiyat listesi, tedarikçi fiyatı | [`product_pricelist_item`](../moduller/08-urun.md#product_pricelist_item), [`product_supplierinfo`](../moduller/08-urun.md#product_supplierinfo) |
| Eldeki stok | [`stock_quant`](../moduller/09-stok.md#stock_quant) |
| Stok hareketi, lot izleme | [`stock_move`](../moduller/09-stok.md#stock_move), [`stock_move_line`](../moduller/09-stok.md#stock_move_line) |
| İrsaliye (transfer) | [`stock_picking`](../moduller/09-stok.md#stock_picking) |
| Depo ve konum | [`stock_warehouse`](../moduller/09-stok.md#stock_warehouse), [`stock_location`](../moduller/09-stok.md#stock_location) |
| Lot ve seri numarası | [`stock_lot`](../moduller/09-stok.md#stock_lot) |
| Reçete | [`mrp_bom`](../moduller/10-uretim.md#mrp_bom), [`mrp_bom_line`](../moduller/10-uretim.md#mrp_bom_line) |
| Üretim emri, iş emri | [`mrp_production`](../moduller/10-uretim.md#mrp_production), [`mrp_workorder`](../moduller/10-uretim.md#mrp_workorder) |
| Kasa satışı | [`pos_order`](../moduller/17-satis-noktasi.md#pos_order), [`pos_order_line`](../moduller/17-satis-noktasi.md#pos_order_line), [`pos_payment`](../moduller/17-satis-noktasi.md#pos_payment) |
| Çalışan | [`hr_employee`](../moduller/14-calisan.md#hr_employee), [`hr_version`](../moduller/14-calisan.md#hr_version) |
| İzin | [`hr_leave`](../moduller/15-izin-yoklama.md#hr_leave), [`hr_leave_allocation`](../moduller/15-izin-yoklama.md#hr_leave_allocation) |
| Yoklama | [`hr_attendance`](../moduller/15-izin-yoklama.md#hr_attendance) |
| Masraf | [`hr_expense`](../moduller/14-calisan.md#hr_expense) |
| Proje, görev, zaman çizelgesi | [`project_project`](../moduller/13-proje.md#project_project), [`project_task`](../moduller/13-proje.md#project_task), [`account_analytic_line`](../moduller/03-analitik.md#account_analytic_line) |
| Bakım, onarım, araç | [`maintenance_request`](../moduller/11-onarim-bakim.md#maintenance_request), [`repair_order`](../moduller/11-onarim-bakim.md#repair_order), [`fleet_vehicle`](../moduller/12-filo.md#fleet_vehicle) |
| Döviz kuru | [`res_currency_rate`](../moduller/01-kisi-sirket-kullanici.md#res_currency_rate) |
| Dosya ekleri | [`ir_attachment`](../moduller/24-sistem.md#ir_attachment) |
| Kim neyi değiştirdi? | [`mail_tracking_value`](../moduller/21-mesajlasma.md#mail_tracking_value), [`mail_message`](../moduller/21-mesajlasma.md#mail_message) |
| Kullanıcı ve yetki | [`res_users`](../moduller/01-kisi-sirket-kullanici.md#res_users), [`res_groups`](../moduller/01-kisi-sirket-kullanici.md#res_groups), [`res_groups_users_rel`](../moduller/25-iliski-tablolari.md#res_groups_users_rel) |
| Şirket | [`res_company`](../moduller/01-kisi-sirket-kullanici.md#res_company) |

## Temel kavramlar

### Model adı ve tablo adı

Odoo'da programcı tabloyla değil modelle çalışır. Tablo adı, model adındaki noktaların alt çizgiye çevrilmiş hâlidir: `sale.order` modeli `sale_order` tablosudur. Aynı kural sütunlar için gerekmez, alan adı sütun adıyla aynıdır.

Bu kurala uymayan birkaç tablo vardır:

| Model | Tablo |
|---|---|
| `ir.actions.act_window` | [`ir_act_window`](../moduller/24-sistem.md#ir_act_window) |
| `ir.actions.server` | [`ir_act_server`](../moduller/24-sistem.md#ir_act_server) |
| `ir.actions.report` | [`ir_act_report_xml`](../moduller/24-sistem.md#ir_act_report_xml) |
| `ir.actions.actions` | [`ir_actions`](../moduller/24-sistem.md#ir_actions) |

### Her alan sütun değildir

Odoo ekranında gördüğünüz alanların bir bölümü veritabanında yoktur:

- **Hesaplanan alanlar** saklanmıyorsa tabloda bulunmaz. Örnek: ürünün eldeki miktarı (`qty_available`), carinin toplam alacağı (`credit`).
- **One2many alanlar** karşı tablodaki sütundan okunur. Siparişin satırları (`order_line`), `sale_order_line.order_id` ile bulunur.
- **Many2many alanlar** ayrı bir ilişki tablosundadır. Fatura satırının vergileri (`tax_ids`) [`account_move_line_account_tax_rel`](../moduller/25-iliski-tablolari.md#account_move_line_account_tax_rel) tablosundadır.
- **Dosya ve görsel alanları** [`ir_attachment`](../moduller/24-sistem.md#ir_attachment) tablosuna yazılır.
- Kullanıcının adı ve e-postası gibi alanlar bağlı kayıttan gelir: `res_users.partner_id` → `res_partner`.

### Birden çok şirket

Bütün şirketler aynı veritabanında ve aynı tablolardadır; satırları `company_id` ayırır. Odoo bunu ekranda kendi süzer, SQL süzmez. Kartlarda `company_id` boş olabilir: kayıt bütün şirketlerde ortaktır. Şubeler de birer şirkettir, `res_company.parent_id` ana şirketi gösterir.

### Şirkete göre değişen alanlar

Birim maliyet, carinin alacak hesabı, ödeme koşulu gibi alanların değeri her şirkette farklı olabilir. 18.0'dan beri bunlar aynı sütunda `jsonb` olarak durur; anahtar şirketin numarasıdır:

```sql
SELECT default_code, (standard_price ->> '1')::numeric AS birim_maliyet
FROM product_product;
```

Şirketin anahtarı yoksa geçerli değer [`ir_default`](../moduller/24-sistem.md#ir_default) tablosundaki varsayılandır; o da yoksa alan boştur. 17.0 ve öncesinde bu değerler `ir_property` tablosundaydı.

### Çevrilebilir alanlar

Ürün adı, hesap adı gibi çevrilebilir alanlar da `jsonb` sütundur (16.0'dan beri). Anahtar dil kodudur: `{"en_US": "Table", "tr_TR": "Masa"}`. `en_US` her zaman vardır, Türkçe çeviri olmayabilir:

```sql
SELECT COALESCE(name ->> 'tr_TR', name ->> 'en_US') AS urun
FROM product_template;
```

Bir alanın hangi türden olduğu modül sayfalarında açıklamanın sonunda `[çevrilebilir]` veya `[şirkete göre]` diye yazar.

### Arşivlenen kayıtlar

Odoo kayıtları çoğunlukla silmez, `active = false` yapar. Ekranlar bunları gizler, SQL gizlemez. Güncel kart listesinde `WHERE active` yazın. Geçmiş belgelerin raporunda yazmayın; arşivlenmiş ürünün eski satışı kaybolur.

### Saatler UTC

`timestamp` sütunlar UTC'dir ve saat dilimi bilgisi taşımaz. Türkiye saati için iki kez çevirin:

```sql
SELECT name, date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS siparis_zamani
FROM sale_order;
```

`date` türündeki sütunlar (fatura tarihi, vade gibi) yerel gündür, çevrilmez.

### Ürün şablonu ve varyant

`product_template` ürünün kartıdır: ad, kategori, satış fiyatı, birim. `product_product` stokta duran ve satılan varyanttır: kırmızı M beden gibi. Varyantı olmayan üründe de bir `product_product` satırı vardır. Sipariş, stok ve fatura satırlarındaki `product_id` her zaman `product_product.id` değeridir, şablonun numarası değildir.

### Stok bakiyesi

Eldeki stok [`stock_quant`](../moduller/09-stok.md#stock_quant) tablosundadır; ürün kartında bakiye sütunu yoktur. Yalnızca `usage = 'internal'` konumları toplayın.

```sql
SELECT q.product_id, SUM(q.quantity) AS eldeki
FROM stock_quant q
JOIN stock_location k ON k.id = q.location_id
WHERE k.usage = 'internal'
GROUP BY q.product_id;
```

### Rapor modelleri ve görünümler

Odoo'nun analiz ekranlarındaki her model bir tablo değildir:

- `sale.report`, `purchase.report` ve `account.invoice.report` modellerinin veritabanında karşılığı yoktur; Odoo sorguyu her açılışta kendi kurar. `SELECT * FROM sale_report` hata verir.
- `report_stock_quantity` (gün bazında stok), `report_pos_order` (kasa satışları), `hr_employee_public` ve `hr_leave_report_calendar` birer PostgreSQL görünümüdür (view). Okunabilir, ama kendi verileri yoktur; bu rehberde tablo olarak sayılmadılar.
- Sihirbazların tabloları (`account_payment_register` gibi) geçicidir, satırları kısa sürede silinir; bunlar da alınmadı.

### Community ve Enterprise

Bu rehber açık kaynaklı Community sürümünü anlatır. Enterprise lisanslı modüllerin (mali rapor ekranları, bordro, kalite, belge yönetimi, abonelik, kiralama, planlama gibi) tabloları kaynak kodu herkese açık olmadığı için burada yoktur. Veritabanınızda bu rehberde olmayan bir tablo görürseniz Enterprise'dan, ek bir modülden veya bir Odoo eklentisinden gelmiş olabilir.

## Kod listeleri

### `account_move.move_type`: belge türü

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| `out_invoice` | Satış faturası | `in_invoice` | Alış faturası |
| `out_refund` | Satış iadesi | `in_refund` | Alış iadesi |
| `out_receipt` | Satış makbuzu | `in_receipt` | Alış makbuzu |
| `entry` | Muhasebe fişi | | |

### `account_move.state`: belge durumu

| Kod | Anlamı |
|---|---|
| `draft` | Taslak |
| `posted` | Kaydedildi (kesinleşti) |
| `cancel` | İptal |

### `account_move.payment_state`: ödeme durumu

| Kod | Anlamı |
|---|---|
| `not_paid` | Ödenmedi |
| `in_payment` | Ödeme girildi, banka hareketiyle henüz eşleşmedi |
| `paid` | Ödendi |
| `partial` | Kısmen ödendi |
| `reversed` | İade veya ters kayıtla kapandı |
| `blocked` | Ödemesi durduruldu |
| `invoicing_legacy` | Eski sürümden kalan kayıt |

### `account_account.account_type`: hesap türü

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| `asset_receivable` | Ticari alacaklar (alıcılar) | `equity` | Özkaynak |
| `asset_cash` | Banka ve kasa | `equity_unaffected` | Dönem kârı |
| `asset_current` | Dönen varlıklar | `equity_retained` | Geçmiş yıl kârları |
| `asset_non_current` | Duran varlıklar | `income` | Gelir |
| `asset_prepayments` | Peşin ödenenler | `income_other` | Diğer gelir |
| `asset_fixed` | Maddi duran varlıklar | `expense` | Gider |
| `liability_payable` | Ticari borçlar (satıcılar) | `expense_other` | Diğer gider |
| `liability_credit_card` | Kredi kartı | `expense_depreciation` | Amortisman |
| `liability_current` | Kısa vadeli yükümlülükler | `expense_direct_cost` | Satışların maliyeti |
| `liability_non_current` | Uzun vadeli yükümlülükler | `off_balance` | Nazım hesaplar |

`equity_retained` ve `expense_other` 18.0'da yoktu.

### `account_move_line.display_type`: satır türü

| Kod | Anlamı |
|---|---|
| `product` | Ürün veya hizmet satırı |
| `tax` | Vergi satırı |
| `payment_term` | Cari satırı; her taksit için ayrı |
| `cogs` | Satılan malın maliyeti |
| `rounding` | Yuvarlama |
| `discount` | Ayrı hesaba yazılan iskonto |
| `epd` | Erken ödeme iskontosu |
| `line_section`, `line_subsection`, `line_note` | Bölüm, alt bölüm ve not; tutarı yoktur |

### `sale_order.state`: satış siparişi durumu

| Kod | Anlamı |
|---|---|
| `draft` | Teklif |
| `sent` | Müşteriye gönderilmiş teklif |
| `sale` | Onaylı sipariş |
| `cancel` | İptal |

### `purchase_order.state`: satınalma siparişi durumu

| Kod | Anlamı |
|---|---|
| `draft` | Teklif isteği |
| `sent` | Tedarikçiye gönderilmiş teklif isteği |
| `to approve` | Onay bekliyor (kodda alt çizgi değil boşluk vardır) |
| `purchase` | Onaylı sipariş |
| `cancel` | İptal |

18.0'da ayrıca `done` (kilitli) vardı.

### `stock_move.state`: stok hareketi durumu

| Kod | Anlamı |
|---|---|
| `draft` | Yeni |
| `waiting` | Önceki hareketin bitmesini bekliyor |
| `confirmed` | Stok bekliyor |
| `partially_available` | Bir bölümü rezerve edildi |
| `assigned` | Tamamı rezerve edildi, hazır |
| `done` | Gerçekleşti |
| `cancel` | İptal |

`stock_picking.state` aynı kodları kullanır, `partially_available` hariç.

### `stock_location.usage`: konum türü

| Kod | Anlamı |
|---|---|
| `internal` | Depo içi; eldeki stok buradadır |
| `view` | Üst başlık, stok tutmaz |
| `customer` | Müşteri |
| `supplier` | Tedarikçi |
| `inventory` | Sayım farkı ve fire |
| `production` | Üretim |
| `transit` | Yolda (depolar veya şirketler arası) |

Bir hareketin anlamını iki ucundaki konumlar verir:

| Çıkış → giriş | Anlamı |
|---|---|
| `supplier` → `internal` | Satın alınan malın girişi |
| `internal` → `customer` | Müşteriye sevkiyat |
| `customer` → `internal` | Müşteriden iade |
| `internal` → `supplier` | Tedarikçiye iade |
| `internal` → `internal` | Depo içi transfer |
| `internal` → `production` | Üretimde tüketim |
| `production` → `internal` | Üretimden giriş |
| `inventory` ↔ `internal` | Sayım fazlası veya noksanı |

### `mrp_production.state`: üretim emri durumu

| Kod | Anlamı |
|---|---|
| `draft` | Taslak |
| `confirmed` | Onaylandı, başlamadı |
| `progress` | Üretimde |
| `to_close` | Üretim bitti, emir kapatılmadı |
| `done` | Tamamlandı |
| `cancel` | İptal |

### `hr_leave.state`: izin durumu

| Kod | Anlamı |
|---|---|
| `confirm` | Onay bekliyor |
| `validate1` | İlk onay verildi, ikinci onay bekliyor |
| `validate` | Onaylandı |
| `refuse` | Reddedildi |
| `cancel` | İptal |

### `pos_order.state`: kasa siparişi durumu

| Kod | Anlamı |
|---|---|
| `draft` | Yeni |
| `paid` | Ödendi, oturum açık |
| `done` | Oturum kapandı, muhasebeleşti |
| `cancel` | İptal |

## Bir kodun anlamını veritabanından bulmak

Seçmeli alanların kodları [`ir_model_fields_selection`](../moduller/24-sistem.md#ir_model_fields_selection) tablosundadır. Kurduğunuz modüllerin eklediği kodlar da burada görünür:

```sql
SELECT s.value AS kod, COALESCE(s.name ->> 'tr_TR', s.name ->> 'en_US') AS anlami
FROM ir_model_fields_selection s
JOIN ir_model_fields f ON f.id = s.field_id
WHERE f.model = 'account.move' AND f.name = 'payment_state'
ORDER BY s.sequence;
```

Bir modelin alanlarını ve türlerini listelemek için:

```sql
SELECT name, ttype, relation, store, relation_table
FROM ir_model_fields
WHERE model = 'sale.order'
ORDER BY name;
```
