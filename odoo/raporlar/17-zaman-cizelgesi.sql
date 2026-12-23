-- Zaman çizelgesi: proje ve çalışan bazında harcanan süre ve maliyet
-- Süre, satırın kendi birimindedir (çoğunlukla saat). Farklı birimler karışmasın diye birim ayrı sütundur.
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
)
SELECT COALESCE(j.name ->> 'tr_TR', j.name ->> 'en_US') AS proje, c.name AS calisan,
       SUM(l.unit_amount) AS sure, COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS birim,
       COUNT(DISTINCT l.task_id) AS gorev_sayisi, SUM(-l.amount) AS maliyet
FROM p
JOIN account_analytic_line l ON l.company_id = p.sirket AND l.date BETWEEN p.ilk_gun AND p.son_gun
JOIN project_project j ON j.id = l.project_id
LEFT JOIN hr_employee c ON c.id = l.employee_id
LEFT JOIN uom_uom b ON b.id = l.product_uom_id
GROUP BY j.id, j.name, c.id, c.name, b.name
ORDER BY proje, sure DESC, calisan;
