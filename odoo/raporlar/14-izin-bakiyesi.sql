-- İzin bakiyesi: verilen, kullanılan ve kalan gün
-- 20.0 içindir: izin türleri hr_work_entry_type tablosundadır. 18.0 ve 19.0'da bu tablo yerine hr_leave_type,
-- work_entry_type_id yerine holiday_status_id kullanılır.
-- Yalnızca onaylı haklar ve onaylı izinler alınır. Süresi geçmiş haklar sayılmaz; hakkın süresi dolmadan kullanılan
-- izinlerin hangi haktan düştüğü ayrıntısı (devreden, süresi dolan) hesaplanmaz.
WITH p AS (
    SELECT CURRENT_DATE AS tarih
), hak AS (
    SELECT h.employee_id, h.work_entry_type_id, SUM(h.number_of_days) AS gun, MIN(h.date_from) AS ilk
    FROM p
    JOIN hr_leave_allocation h ON h.state = 'validate' AND h.date_from <= p.tarih
                              AND (h.date_to IS NULL OR h.date_to >= p.tarih)
    GROUP BY h.employee_id, h.work_entry_type_id
), izin AS (
    SELECT i.employee_id, i.work_entry_type_id, SUM(i.number_of_days) AS gun
    FROM hr_leave i
    JOIN hak h ON h.employee_id = i.employee_id AND h.work_entry_type_id = i.work_entry_type_id
    WHERE i.state = 'validate' AND i.request_date_from >= h.ilk
    GROUP BY i.employee_id, i.work_entry_type_id
)
SELECT c.name AS calisan, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS izin_turu,
       h.gun AS verilen, COALESCE(i.gun, 0) AS kullanilan, h.gun - COALESCE(i.gun, 0) AS kalan
FROM hak h
JOIN hr_employee c ON c.id = h.employee_id AND c.active
JOIN hr_work_entry_type t ON t.id = h.work_entry_type_id AND t.requires_allocation
LEFT JOIN izin i ON i.employee_id = h.employee_id AND i.work_entry_type_id = h.work_entry_type_id
ORDER BY calisan, izin_turu;
