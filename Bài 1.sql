-- 1. Phân tích lỗi thường gặp
-- Fresher hay nhầm lẫn giữa WHERE và HAVING:
-- WHERE lọc dữ liệu trước khi nhóm (GROUP BY).
-- HAVING lọc dữ liệu sau khi đã nhóm và tính toán tổng hợp (SUM, COUNT, …). 
-- Vì vậy, nếu muốn lọc theo tổng doanh thu (SUM(revenue)), ta không thể đặt trong WHERE, mà phải đặt trong HAVING.

-- 2. Câu lệnh SQL đúng
SELECT city, SUM(revenue) AS total_revenue
FROM sales
GROUP BY city
HAVING SUM(revenue) > 0;
