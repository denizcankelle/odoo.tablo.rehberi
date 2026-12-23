-- Time off balance: days granted, used and remaining
-- For 20.0: time off types are in hr_work_entry_type. In 18.0 and 19.0 use hr_leave_type instead of that table
-- and holiday_status_id instead of work_entry_type_id.
-- Only approved allocations and approved time off are included. Expired allocations are not counted; the report does not work out
-- which allocation the time off taken before expiry was deducted from (carried over, expired).
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT CURRENT_DATE AS as_of
), allocation AS (
    SELECT h.employee_id, h.work_entry_type_id, SUM(h.number_of_days) AS days, MIN(h.date_from) AS first_date
    FROM p
    JOIN hr_leave_allocation h ON h.state = 'validate' AND h.date_from <= p.as_of
                              AND (h.date_to IS NULL OR h.date_to >= p.as_of)
    GROUP BY h.employee_id, h.work_entry_type_id
), time_off AS (
    SELECT i.employee_id, i.work_entry_type_id, SUM(i.number_of_days) AS days
    FROM hr_leave i
    JOIN allocation h ON h.employee_id = i.employee_id AND h.work_entry_type_id = i.work_entry_type_id
    WHERE i.state = 'validate' AND i.request_date_from >= h.first_date
    GROUP BY i.employee_id, i.work_entry_type_id
)
SELECT c.name AS employee, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS time_off_type,
       h.days AS granted, COALESCE(i.days, 0) AS used, h.days - COALESCE(i.days, 0) AS remaining
FROM allocation h
JOIN hr_employee c ON c.id = h.employee_id AND c.active
JOIN hr_work_entry_type t ON t.id = h.work_entry_type_id AND t.requires_allocation
LEFT JOIN time_off i ON i.employee_id = h.employee_id AND i.work_entry_type_id = h.work_entry_type_id
ORDER BY employee, time_off_type;
