-- 1. Phân tích kiến trúc
-- nếu viết SELECT hotel_id, room_name, MIN(price) ... GROUP BY hotel_id, thì sẽ báo lỗi
-- Lý do: room_name không nằm trong GROUP BY và cũng không phải là hàm tổng hợp. Điều này vi phạm quy tắc toán học của phép gom nhóm: mỗi cột trong SELECT phải hoặc được nhóm (GROUP BY), hoặc được tính toán bằng hàm tổng hợp (MIN, MAX, SUM, …).

-- 2. Câu truy vấn đúng
SELECT hotel_id, MIN(price) AS lowest_price
FROM rooms
GROUP BY hotel_id;
