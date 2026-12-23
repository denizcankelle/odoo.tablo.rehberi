-- Teslim edilmemiş satış siparişi satırları
-- Hizmetler, bölüm ve not satırları alınmaz. Miktarlar satırın kendi ölçü birimindedir.
-- Kalan tutar vergi hariç ve siparişin para birimindedir. Tarihler UTC saklanır, İstanbul saatine çevrilir.
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
)
SELECT s.name AS siparis_no,
       CAST(s.date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS siparis_tarihi,
       CAST(s.commitment_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS soz_verilen_tarih,
       r.name AS musteri, u.default_code AS stok_kodu,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       l.product_uom_qty AS siparis_miktari, l.qty_delivered AS teslim_edilen,
       l.product_uom_qty - l.qty_delivered AS kalan_miktar,
       ROUND((l.product_uom_qty - l.qty_delivered) * l.price_reduce_taxexcl, 2) AS kalan_tutar,
       c.name AS para_birimi,
       CASE WHEN s.commitment_date < p.tarih THEN 'Gecikti' ELSE '' END AS durum
FROM p
JOIN sale_order s ON s.company_id = p.sirket AND s.state = 'sale'
JOIN sale_order_line l ON l.order_id = s.id AND l.display_type IS NULL
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id AND t.type <> 'service'
JOIN res_partner r ON r.id = s.partner_id
JOIN res_currency c ON c.id = s.currency_id
WHERE l.product_uom_qty > l.qty_delivered
ORDER BY s.commitment_date NULLS LAST, s.name, l.sequence, l.id;
