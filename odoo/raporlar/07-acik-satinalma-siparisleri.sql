-- Gelmemiş satınalma siparişi satırları ve gecikme
-- Miktarlar satırın kendi ölçü birimindedir. Kalan tutar vergi hariç ve siparişin para birimindedir.
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
)
SELECT s.name AS siparis_no, r.name AS tedarikci, u.default_code AS stok_kodu,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       CAST(l.date_planned AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS beklenen_tarih,
       GREATEST(p.tarih - CAST(l.date_planned AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date), 0) AS gecikme_gun,
       l.product_qty AS siparis_miktari, l.qty_received AS gelen_miktar,
       l.product_qty - l.qty_received AS kalan_miktar,
       ROUND(CAST(l.price_subtotal * (l.product_qty - l.qty_received) / l.product_qty AS numeric), 2) AS kalan_tutar,
       c.name AS para_birimi
FROM p
JOIN purchase_order s ON s.company_id = p.sirket AND s.state = 'purchase'
JOIN purchase_order_line l ON l.order_id = s.id AND l.display_type IS NULL
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id AND t.type <> 'service'
JOIN res_partner r ON r.id = s.partner_id
JOIN res_currency c ON c.id = s.currency_id
WHERE l.product_qty > l.qty_received
ORDER BY beklenen_tarih, siparis_no, l.id;
