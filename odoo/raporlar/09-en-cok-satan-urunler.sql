-- En çok satan ürünler: iadeler düşülmüş miktar ve tutar
-- Miktar, fatura satırının biriminden ürünün ana birimine çevrilir. Çevrim 19.0 ve sonrası içindir;
-- 18.0'da uom_uom.factor ters anlamlıdır, orada l.quantity * b.factor / a.factor yazın.
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
)
SELECT u.default_code AS stok_kodu, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       ROUND(SUM(CASE WHEN m.move_type = 'out_refund' THEN -1 ELSE 1 END
                 * l.quantity * COALESCE(a.factor / b.factor, 1)), 3) AS net_miktar,
       COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS birim,
       SUM(-l.balance) AS net_tutar
FROM p
JOIN account_move m ON m.company_id = p.sirket AND m.invoice_date BETWEEN p.ilk_gun AND p.son_gun
JOIN account_move_line l ON l.move_id = m.id AND l.display_type = 'product'
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
LEFT JOIN uom_uom a ON a.id = l.product_uom_id
WHERE m.state = 'posted'
  AND m.move_type IN ('out_invoice', 'out_receipt', 'out_refund')
GROUP BY u.id, u.default_code, t.name, b.name
ORDER BY net_tutar DESC, stok_kodu
LIMIT 50;
