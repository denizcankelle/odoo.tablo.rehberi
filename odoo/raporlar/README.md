# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Ödenmemiş alış faturaları](02-acik-alis-faturalari.sql) | Tedarikçilere ödenecek faturalar, vade ve gecikme |
| [Cari bakiyeleri](03-cari-bakiye.sql) | Seçilen tarihte müşteri ve tedarikçi bakiyeleri |
| [Mizan](04-mizan.sql) | Hesap bazında devir, borç, alacak ve bakiye |
| [Stok durumu](05-stok-durumu.sql) | Depo ve konum bazında eldeki, rezerve, kullanılabilir miktar ve değer |
| [Açık satış siparişleri](06-acik-satis-siparisleri.sql) | Teslim edilmemiş sipariş miktarı ve tutarı |
| [Açık satınalma siparişleri](07-acik-satinalma-siparisleri.sql) | Gelmemiş sipariş miktarı ve gecikme |
| [Aylık satış](08-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](09-en-cok-satan-urunler.sql) | İadeler düşülmüş miktar ve tutar |
| [Hareketsiz stok](10-hareketsiz-stok.sql) | Uzun süredir çıkışı olmayan ürünler |
| [Üretim emirleri](11-uretim-emirleri.sql) | Açık üretim emirleri, tamamlanan miktar ve gecikme |
| [Fatura ve tahsilat eşleşmesi](12-fatura-tahsilat.sql) | Hangi ödeme veya iade hangi faturayı kapattı |
| [Kasa günlük tahsilat](13-kasa-gunluk.sql) | Satış noktası ve ödeme yöntemine göre günlük toplam |
| [İzin bakiyesi](14-izin-bakiyesi.sql) | Çalışanların verilen, kullanılan ve kalan izni |
| [Son kullanma tarihi](15-son-kullanma.sql) | Tarihi geçmiş veya yaklaşan lotlar ve bulundukları konum |
| [Fasoncudaki malzeme](16-fasoncu-stoku.sql) | Fason üretici konumlarında duran stok |
| [Zaman çizelgesi](17-zaman-cizelgesi.sql) | Proje ve çalışan bazında harcanan süre ve maliyet |
| [Toplu e-posta sonuçları](18-eposta-sonuclari.sql) | Ulaşan, açılan, tıklanan ve geri dönen e-postalar |
| [Kurs katılımı](19-kurs-katilimi.sql) | E-öğrenmede kurs bazında katılım ve bitirme durumu |
| [Canlı destek](20-canli-destek.sql) | Temsilci bazında görüşme, yanıt süresi ve memnuniyet |
| [Yemek bakiyesi](21-yemek-bakiyesi.sql) | Çalışanların yemek hesabında kalan tutar |
| [Ürün kârlılığı](22-urun-karliligi.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](23-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](24-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](25-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- Sorgular **PostgreSQL** ile yazıldı ve Odoo 20.0 sütun adlarını kullanır. 18.0 ve 19.0'da değişen adlar için [sürüm farklarına](../surum-farklari.md) bakın.
- Şirket numarasını ve tarihleri her sorgunun başındaki `p` bölümünden değiştirin. Şirket numaraları: `SELECT id, name FROM res_company`.
- Sorgular Odoo'nun yetki kurallarını uygulamaz; bağlanan kişi bütün kayıtları görür. Yalnızca okuma yetkisi olan bir PostgreSQL kullanıcısı kullanın.
- Odoo Online'da veritabanına doğrudan bağlanılamaz. Yedeğini alıp kendi bilgisayarınızda açabilirsiniz.
- Büyük veritabanlarında önce kısa bir tarih aralığıyla deneyin.
- Sorgular yalnızca okuma yapar.
- Sorgular gerçek bir Odoo veritabanında değil, 20.0 kaynak kodundan çıkarılan tablo yapısı ve uydurma veriyle PostgreSQL 16 ve DuckDB üzerinde sınandı. Sonuçları Odoo'nun kendi ekranlarıyla karşılaştırmadan kullanmayın: Muhasebe raporları, Stok raporu, Satış analizi, İzin özeti.
