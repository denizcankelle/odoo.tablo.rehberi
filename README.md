[English](en/README.md)

# Odoo Tablo Rehberi

Odoo Community veritabanının (PostgreSQL) tabloları için modüllere ayrılmış Türkçe başvuru kaynağı. 856 tablo ve 7.111 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada. Odoo 20.0'a göre hazırlandı, 18.0 ve 19.0 farkları ayrı sayfadadır.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Odoo'nun resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve kurulu modüllere göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/odoo.tablo.rehberi/)** (telefonda da çalışır)

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Kişi, Şirket ve Kullanıcı](moduller/01-kisi-sirket-kullanici.md) | 26 |
| [Muhasebe ve Fatura](moduller/02-muhasebe.md) | 36 |
| [Analitik Muhasebe](moduller/03-analitik.md) | 6 |
| [Çevrim İçi Ödeme](moduller/04-cevrimici-odeme.md) | 5 |
| [Satış](moduller/05-satis.md) | 12 |
| [CRM ve Kampanya](moduller/06-crm.md) | 21 |
| [Satınalma](moduller/07-satinalma.md) | 5 |
| [Ürün, Fiyat ve Birim](moduller/08-urun.md) | 21 |
| [Stok ve Teslimat](moduller/09-stok.md) | 27 |
| [Üretim](moduller/10-uretim.md) | 14 |
| [Onarım ve Bakım](moduller/11-onarim-bakim.md) | 8 |
| [Filo](moduller/12-filo.md) | 11 |
| [Proje ve Görev](moduller/13-proje.md) | 12 |
| [Çalışan ve Çalışma Takvimi](moduller/14-calisan.md) | 18 |
| [İzin ve Yoklama](moduller/15-izin-yoklama.md) | 10 |
| [İşe Alım ve Yetkinlik](moduller/16-ise-alim-yetkinlik.md) | 16 |
| [Satış Noktası (POS)](moduller/17-satis-noktasi.md) | 20 |
| [Web Sitesi ve Mağaza](moduller/18-web-magaza.md) | 19 |
| [Kupon ve Sadakat](moduller/19-sadakat.md) | 6 |
| [Takvim](moduller/20-takvim.md) | 8 |
| [Mesajlaşma, E-posta ve SMS](moduller/21-mesajlasma.md) | 55 |
| [Etkinlik](moduller/22-etkinlik.md) | 34 |
| [Anket ve Toplu Gönderim](moduller/23-anket-bulten.md) | 16 |
| [Sistem ve Yetki](moduller/24-sistem.md) | 69 |
| [Çoktan Çoğa İlişki Tabloları](moduller/25-iliski-tablolari.md) | 328 |
| [Türkiye e-Belge (18.0 ve 19.0)](moduller/26-turkiye-e-belge.md) | 4 |
| [Blog ve Forum](moduller/27-blog-forum.md) | 10 |
| [E-Öğrenme](moduller/28-e-ogrenme.md) | 11 |
| [Canlı Destek](moduller/29-canli-destek.md) | 8 |
| [Oyunlaştırma](moduller/30-oyunlastirma.md) | 8 |
| [Yemek Siparişi](moduller/31-yemek.md) | 8 |
| [Hesap Tablosu Panoları](moduller/32-pano.md) | 4 |

328 tablo, Odoo'daki çoktan çoğa alanların ilişki tablosudur; bunlar yalnızca iki numara tutar.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/odoo.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar, kod listeleri ve Enterprise konuları](odoo/tablolar.md)
- [Hazır raporlar](odoo/raporlar/README.md): yaşlandırma, cari bakiye, mizan, stok, açık siparişler, aylık satış, üretim, kasa, izin, son kullanma, fason stok, zaman çizelgesi, e-posta sonuçları, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü
- Nasıl yapılır? [Odoo stok miktarı hangi tabloda?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/odoo-stok-miktari.html)
- [Sürüm farkları: 18.0, 19.0 ve 20.0](odoo/surum-farklari.md)
- [Türkiye'ye özel bilgiler](odoo/turkiye.md): e-Fatura ve e-İrsaliye sütunları, vergi dairesi, tevkifat
- [Tablo ilişki şeması](odoo/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/odoo.html))
- [Sık yapılan hatalar](odoo/sik-yapilan-hatalar.md): varyant, UTC saat, jsonb alanlar, işaretler, kur
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Model ve tablo adı:** Odoo modeli `sale.order`, tablosu `sale_order` olur. Farklı olanlar tabloda belirtilir.
- **Sistem alanları:** Tablolarda ayrıca `id` (birincil anahtar), `create_uid` (kaydı açan kullanıcı), `create_date` (açılma zamanı), `write_uid` (son değiştiren) ve `write_date` (son değişiklik zamanı) vardır. Bunlar her tabloda tekrar yazılmadı. İlişki tablolarında bulunmazlar.
- **Köşeli parantez:** `[çevrilebilir]` sütun `jsonb` olarak dillere göre, `[şirkete göre]` sütun `jsonb` olarak şirketlere göre değer tutar. `[... modülü]` yazıyorsa sütun yalnızca o modül kuruluysa bulunur. Nasıl okunacağı [hızlı başlangıç sayfasındadır](odoo/tablolar.md#çevrilebilir-alanlar).
- **Yalnızca gerçek sütunlar:** Odoo ekranında görünüp veritabanında saklanmayan hesaplama alanları burada yoktur. Dosya ve görsel alanları `ir_attachment` tablosundadır.
- **Açıklanmayan sütunlar:** Görünümle ilgili 21 sütunun yalnızca adı yazıldı.
- **Alınmayanlar:** Community uygulamalarının hepsi buradadır. Yalnızca şunlar yok: başka ülkelere özel yerelleştirme modülleri, yabancı ödeme kuruluşlarının ve ödeme cihazlarının eklediği sütunlar (iyzico hariç), Peppol ayar sütunları, site temalarının şablon tabloları, deneme ve örnek veri tabloları, geçici sihirbaz tabloları.
- **Tip:** PostgreSQL tipidir. Ondalık sayılar çoğunlukla `numeric`, sınırsız hassasiyetlidir; Odoo yuvarlamayı kendi yapar.
- **Enterprise:** Enterprise modüllerinin tabloları burada yoktur, kaynak kodları herkese açık değildir.
- **Eklentiler ve kendi alanlarınız:** Odoo Studio ve elle eklenen alanlar `x_` ile başlar.
- Örnek sorgular PostgreSQL içindir ve yalnızca okuma yapar.

## Nasıl hazırlandı?

Odoo'nun Python model dosyaları çalıştırılmadan çözümlendi; modüllerin birbirine eklediği alanlar Odoo'nun kendi kurallarına göre birleştirildi. Tablo adı, sütun adı, tip, zorunluluk, kod değeri ve ilişkilerin tamamı bu kaynaktan gelir. Alan adları ayrıca Odoo'nun çeviri şablonlarındaki alan listesiyle karşılaştırıldı: yüzde 98,4'ü orada da bulundu, kalanların çoğu kaynakta çeviriye kapatılmış alanlardır. Kurulu bir Odoo veritabanıyla karşılaştırma yapılmadı; bunun için [doğrulama aracını](dogrulama/README.md) kullanabilirsiniz.

Hazır raporlar uydurma veriyle PostgreSQL 16 ve DuckDB üzerinde çalıştırıldı, sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [odoo/odoo](https://github.com/odoo/odoo), Community sürümü, 20.0, 19.0 ve 18.0 dalları, GNU LGPL v3: tablo ve sütun adları, tipler, kodlar, ilişkiler

Yalnızca bu olgular alındı. Türkçe açıklamalar ve sorgular bu rehber için yazıldı; kaynaktan kod, yardım metni veya açıklama kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/odoo.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Odoo dokümanından veya kaynak kodundan metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Odoo, Odoo S.A.'nın markasıdır. Bu proje Odoo S.A. ile bağlantılı değildir.
