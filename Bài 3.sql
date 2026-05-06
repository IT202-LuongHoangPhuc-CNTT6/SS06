-- 1. Phân tích lỗi
-- Nếu viết SELECT hotel_id, hotel_name, MIN(price) FROM rooms GROUP BY hotel_id; thì MySQL sẽ báo lỗi ONLY_FULL_GROUP_BY.
-- Nguyên nhân: hotel_name không nằm trong GROUP BY và cũng không phải hàm tổng hợp. Trong chế độ strict, MySQL không cho phép lấy cột ngoài nhóm như vậy.

-- 2. Cách giải quyết
-- Cách 1: Dùng JOIN với subquery
SELECT h.hotel_id, h.hotel_name, r.lowest_price
FROM hotels h
JOIN (
    SELECT hotel_id, MIN(price) AS lowest_price
    FROM rooms
    GROUP BY hotel_id
) r ON h.hotel_id = r.hotel_id;


-- Cách 2: Dùng ANY_VALUE()
SELECT hotel_id, ANY_VALUE(hotel_name) AS hotel_name, MIN(price) AS lowest_price
FROM rooms
GROUP BY hotel_id;
