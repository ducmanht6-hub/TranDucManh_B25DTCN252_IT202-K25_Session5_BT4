-- 1. Giải pháp 1 — Dùng nhiều = + OR
SELECT order_id, customer_id, status, cancel_reason
FROM Orders
WHERE cancel_reason = 'KHACH_HUY'
   OR cancel_reason = 'QUAN_DONG_CUA'
   OR cancel_reason = 'KHONG_CO_TAI_XE'
   OR cancel_reason = 'BOM_HANG';
-- 2. Giải pháp 2 — Dùng IN (...)
SELECT order_id, customer_id, status, cancel_reason
FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);
-- 3. Bảng so sánh
-- Tiêu chí	OR nhiều điều kiện	IN (...)
-- Mức độ code sạch	Dài dòng, lặp lại	Ngắn gọn, dễ đọc
-- Khả năng mở rộng	Rất tệ (20 điều kiện = 20 dòng OR)	Tốt (chỉ thêm phần tử vào list)
-- Hiệu năng SQL Engine	Thường được optimizer chuyển thành dạng tương đương IN, nhưng parser phải xử lý dài hơn	Tối ưu hơn về mặt cú pháp, dễ được engine tối ưu trực tiếp

-- Kết luận:

-- Với ít điều kiện: cả hai gần như tương đương
-- Với thực tế production: IN là lựa chọn tốt hơn
-- 4. Xử lý “bẫy” mảng rỗng (QUAN TRỌNG)

-- Nếu backend truyền xuống:

-- []

-- và bạn build SQL kiểu:

-- WHERE cancel_reason IN ()

-- Syntax Error ngay lập tức (SQL không cho phép IN () rỗng)

-- Cách chặn ở Backend

-- Option 1 — Trả về rỗng luôn (recommended)

-- if reasons is empty:
--     return [] -- không gọi DB

-- Option 2 — Ép query luôn sai (safe fallback)

-- if reasons is empty:
--     add condition "1 = 0"

-- đảm bảo query hợp lệ nhưng không trả dữ liệu

-- Option 3 — Default business rule (nếu có)

-- if reasons is empty:
--     reasons = ['KHACH_HUY', 'QUAN_DONG_CUA', ...]
-- 5. Câu SQL tối ưu
-- Giả sử backend đã validate xong:
SELECT order_id, customer_id, status, cancel_reason
FROM Orders
-- WHERE cancel_reason IN (:reasons);

-- Trong đó:
-- :reasons là parameter dạng array/list (bind parameter)
-- Tránh SQL injection
-- Dễ scale khi số lượng lý do tăng
-- 6. Kết luận ngắn gọn
-- OR → dùng được nhưng không scalable
-- IN → clean + dễ maintain + chuẩn production
-- Quan trọng nhất: đừng bao giờ để IN () lọt xuống DB