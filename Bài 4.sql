-- 1. Hướng tiếp cận 1 (Bad Practice – Lọc trễ bằng HAVING)
SELECT hotel_id,
       COUNT(*) AS total_orders,
       AVG(total_price) AS avg_revenue
FROM bookings
GROUP BY hotel_id
HAVING SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
   AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;


-- 2. Hướng tiếp cận 2 (Clean Code – Lọc sớm bằng WHERE)
SELECT hotel_id,
       COUNT(*) AS total_orders,
       AVG(total_price) AS avg_revenue
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;


-- 3. Bảng so sánh hiệu năng
-- | Tiêu chí | Hướng 1 (HAVING) | Hướng 2 (WHERE) |
-- |    ---   |        ---       |       ---       |
-- | Dữ liệu gom nhóm | Tất cả đơn hàng | Chỉ đơn thành công |
-- | RAM & CPU | Cao (phải tính trên dữ liệu dư thừa) | Thấp (lọc trước khi nhóm) |
-- | Tốc độ | Chậm | Nhanh |
-- | Code readability | Khó hiểu, dễ sai | Rõ ràng, clean |

-- 4. Câu lệnh SQL hoàn chỉnh (Tối ưu – Cách 2)
SELECT hotel_id
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;
