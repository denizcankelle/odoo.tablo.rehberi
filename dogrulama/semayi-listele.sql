-- Veritabanındaki tabloların sütunlarını listeler (yalnızca okuma).
-- Yalnızca tablo adı, sütun adı, tip ve uzunluk okur; belge, müşteri veya çalışan kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin. psql ile:
--   psql -d VERITABANI -At -c "SELECT 1"                      (bağlantıyı dener)
--   psql -d VERITABANI --csv -f semayi-listele.sql > sema.csv
SELECT c.table_name AS tablo, c.column_name AS alan,
       CASE c.data_type
           WHEN 'character varying' THEN 'varchar'
           WHEN 'timestamp without time zone' THEN 'timestamp'
           ELSE c.data_type
       END AS tip,
       c.character_maximum_length AS uzunluk,
       CASE WHEN c.is_nullable = 'NO' THEN 'X' END AS zorunlu,
       c.ordinal_position AS sira
FROM information_schema.columns c
JOIN information_schema.tables t ON t.table_schema = c.table_schema AND t.table_name = c.table_name
WHERE c.table_schema = current_schema()
  AND t.table_type = 'BASE TABLE'
ORDER BY c.table_name, c.ordinal_position;
