-- 1
SELECT * FROM Studio
WHERE studio_status = 'Available'
AND hourly_price > 20;

-- 2
SELECT creator_name, creator_phone
FROM Creator
WHERE creator_platform = 'Tiktok';

-- 3
SELECT studio_id, studio_name, hourly_price
FROM Studio
ORDER BY hourly_price DESC;

-- 4
SELECT * FROM Payment
WHERE payment_method = 'Credit Card'
LIMIT 3;

-- 5
SELECT creator_id, creator_name
FROM Creator
LIMIT 2 OFFSET 2;