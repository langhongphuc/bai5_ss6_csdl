-- Bài 5
-- Bẫy dữ liệu logic (NOT IN vs NULL): Vì database không hiểu được giá trị NULL
-- nên database sẽ không trả về giá trị
-- Thiết kế giải pháp an toàn: dùng LEFT JOIN + IS NULL
-- Code hoàn chỉnh:
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b
ON r.room_id = b.room_id
WHERE b.room_id IS NULL;