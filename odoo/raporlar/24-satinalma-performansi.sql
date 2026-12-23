-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Onaylı siparişler. Teslim, sipariş satırına bağlı gerçekleşen girişlerdir; purchase_stock modülü gerekir.
WITH P AS (
    SELECT 1 AS SIRKET, DATE '2026-01-01' AS BAS, CURRENT_DATE AS BIT
), SIPARIS AS (
    SELECT s.partner_id AS SATICI, l.id AS ID, CAST(l.date_planned AS date) AS VADE, l.product_qty AS MIKTAR
    FROM P
    JOIN purchase_order s ON s.company_id = P.SIRKET AND s.state = 'purchase'
    JOIN purchase_order_line l ON l.order_id = s.id AND l.product_id IS NOT NULL
    WHERE CAST(l.date_planned AS date) BETWEEN P.BAS AND P.BIT AND l.product_qty > 0
), GIRIS AS (
    SELECT m.purchase_line_id AS ID, CAST(m.date AS date) AS TARIH, m.quantity AS MIKTAR
    FROM stock_move m
    JOIN stock_location g ON g.id = m.location_dest_id AND g.usage = 'internal'
    WHERE m.state = 'done' AND m.purchase_line_id IS NOT NULL
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_NO, c.name AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * (o.SON - o.VADE) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
JOIN res_partner c ON c.id = o.SATICI
GROUP BY o.SATICI, c.name
ORDER BY ZAMANINDA_YUZDE, SATICI_NO;
