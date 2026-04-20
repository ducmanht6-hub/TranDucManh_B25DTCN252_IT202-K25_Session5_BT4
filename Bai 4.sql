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

