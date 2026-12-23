-- Timesheets: time spent and cost by project and employee
-- The time is in the line's own unit (usually hours). The unit is a separate column so that different units are not mixed.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
)
SELECT COALESCE(j.name ->> 'tr_TR', j.name ->> 'en_US') AS project, c.name AS employee,
       SUM(l.unit_amount) AS time_spent, COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS unit,
       COUNT(DISTINCT l.task_id) AS task_count, SUM(-l.amount) AS cost
FROM p
JOIN account_analytic_line l ON l.company_id = p.company AND l.date BETWEEN p.first_day AND p.last_day
JOIN project_project j ON j.id = l.project_id
LEFT JOIN hr_employee c ON c.id = l.employee_id
LEFT JOIN uom_uom b ON b.id = l.product_uom_id
GROUP BY j.id, j.name, c.id, c.name, b.name
ORDER BY project, time_spent DESC, employee;
