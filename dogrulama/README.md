# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo, sütun ve tipleri kendi Odoo veritabanınızla karşılaştırabilirsiniz.

1. [semayi-listele.sql](semayi-listele.sql) sorgusunu veritabanına bağlı bir araçta (psql, pgAdmin, DBeaver) çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin. psql kullanıyorsanız:

```
psql -d VERITABANI --csv -f dogrulama/semayi-listele.sql > sema.csv
```

3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan sütunları ve farklı tipleri `fark-raporu.md` dosyasına yazar. Modülü kurulu olmadığı için eksik olanları ayrı gösterir. Adları doğrular, açıklamaların doğruluğunu göstermez.

18.0 veya 19.0 kullanıyorsanız farkların bir bölümü [sürüm farkıdır](../odoo/surum-farklari.md).

## Veritabanına bağlanamıyorsanız

- **Odoo ekranından:** geliştirici modunu açın, Ayarlar > Teknik > Veritabanı Yapısı > Alanlar bölümünde modelin alanlarını, türlerini ve saklanıp saklanmadıklarını görün.
- **Odoo Online'da:** veritabanının yedeğini indirip kendi bilgisayarınızdaki PostgreSQL'de açın.

> Sorgu kayıt içeriği okumaz ama şirketinize özel (`x_` ile başlayan) alan adları çıktıda görünebilir. CSV'yi herkese açık paylaşmadan önce gözden geçirin.
