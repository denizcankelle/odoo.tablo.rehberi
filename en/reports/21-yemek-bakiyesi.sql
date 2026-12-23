-- Lunch orders: amounts deposited, spent and remaining per employee
-- Orders waiting in the cart (new) and cancelled orders are not deducted.
WITH movement AS (
    SELECT user_id, amount AS deposited, 0 AS spent
    FROM lunch_cashmove
    UNION ALL
    SELECT user_id, 0, price
    FROM lunch_order
    WHERE state IN ('ordered', 'sent', 'confirmed') AND active
)
SELECT r.name AS user_name, SUM(h.deposited) AS deposited, SUM(h.spent) AS spent,
       SUM(h.deposited - h.spent) AS balance
FROM movement h
JOIN res_users u ON u.id = h.user_id
JOIN res_partner r ON r.id = u.partner_id
GROUP BY u.id, r.name
ORDER BY balance, user_name;
