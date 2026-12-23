-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Onaylı siparişlerin satırlarından; sale_margin modülü gerekir. İade ve teslim edilmeyen miktar düşülmez. Miktar satırın birimindedir.
WITH P AS (
    SELECT 1 AS SIRKET, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT
), KARLILIK AS (
    SELECT l.product_id AS STOK, SUM(l.product_uom_qty) AS MIKTAR,
           ROUND(CAST(SUM(l.price_subtotal / COALESCE(NULLIF(s.currency_rate, 0), 1)) AS numeric), 2) AS SATIS,
           ROUND(CAST(SUM(l.purchase_price * l.product_uom_qty / COALESCE(NULLIF(s.currency_rate, 0), 1)) AS numeric), 2) AS MALIYET
    FROM P
    JOIN sale_order s ON s.company_id = P.SIRKET AND s.date_order >= P.BAS AND s.date_order < P.BIT + 1
    JOIN sale_order_line l ON l.order_id = s.id
    WHERE s.state = 'sale' AND l.display_type IS NULL AND l.is_downpayment IS NOT TRUE AND l.product_id IS NOT NULL
    GROUP BY l.product_id
)
SELECT u.default_code AS STOK_KODU, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
JOIN product_product u ON u.id = k.STOK
JOIN product_template t ON t.id = u.product_tmpl_id
ORDER BY KAR DESC, STOK_KODU;
