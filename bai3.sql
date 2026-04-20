-- Giải pháp 1: Sử dụng liên tiếp các toán tử = và OR
SELECT order_id, status, reason
FROM Orders
WHERE reason = 'KHACH_HUY' 
   OR reason = 'QUAN_DONG_CUA' 
   OR reason = 'KHONG_CO_TAI_XE' 
   OR reason = 'BOM_HANG';
   -- Giải pháp 2: Sử dụng toán tử tập hợp IN (...)
SELECT order_id, status, reason
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
-- 2. Bảng so sánh chi tiết
-- Giải pháp 1: Sử dụng OR
-- Cực kỳ tệ. Code sẽ dài dằng dặc, dễ sai sót khi copy-paste.
-- Engine phải quét từng điều kiện một. 
-- Giải pháp 2: Sử dụng IN
-- Rất tốt. Chỉ cần thêm phần tử vào trong dấu ngoặc đơn.
-- Tối ưu hơn. SQL thường biến IN thành một danh sách đã sắp xếp hoặc bảng băm (Hash) để tìm kiếm cực nhanh.
-- Kết luận: Giải pháp 2 (IN) thắng tuyệt đối về mọi mặt.