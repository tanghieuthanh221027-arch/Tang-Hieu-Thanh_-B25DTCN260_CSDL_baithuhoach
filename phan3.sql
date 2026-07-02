-- 1
SELECT ls.session_id, c.creator_name, s.studio_name, ls.duration_hours, p.payment_amount
FROM LiveSession ls
JOIN Creator c ON ls.creator_id = c.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
JOIN Payment p ON ls.session_id = p.session_id;

-- 2
SELECT s.studio_id, s.studio_name, COUNT(ls.session_id) AS usage_count
FROM Studio s
LEFT JOIN LiveSession ls ON s.studio_id = ls.studio_id
GROUP BY s.studio_id, s.studio_name;

-- 3
SELECT payment_method, SUM(payment_amount) AS total_revenue
FROM Payment
GROUP BY payment_method;

-- 4
SELECT c.creator_id, c.creator_name, COUNT(ls.session_id) AS total_sessions
FROM Creator c
JOIN LiveSession ls ON c.creator_id = ls.creator_id
GROUP BY c.creator_id, c.creator_name
HAVING COUNT(ls.session_id) >= 2;

-- 5
SELECT * FROM Studio
WHERE hourly_price > (SELECT AVG(hourly_price) FROM Studio);

-- 6
SELECT DISTINCT c.creator_name, c.creator_email
FROM Creator c
JOIN LiveSession ls ON c.creator_id = ls.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
WHERE s.studio_name = 'Studio B';

-- 7
SELECT ls.session_id, c.creator_name, s.studio_name, p.payment_method, p.payment_amount
FROM LiveSession ls
JOIN Creator c ON ls.creator_id = c.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
JOIN Payment p ON ls.session_id = p.session_id;