-- INS3064 · Tuần 2 · Buổi 5 · 5 câu lệnh SQL cốt lõi
-- Chạy từng câu trong phpMyAdmin sau khi đã import schema_seed.sql.
USE ins3064_club_event;

-- 1) SELECT có ORDER BY: danh sách sự kiện theo thời gian bắt đầu tăng dần
SELECT id, title, location, start_at, capacity, status
FROM events
ORDER BY start_at ASC;

-- 2) SELECT có lọc WHERE / LIKE: sự kiện đang mở, tên chứa chữ "Workshop"
SELECT id, club_id, title, start_at, capacity
FROM events
WHERE status = 'open' AND title LIKE '%Workshop%';

-- 3) INSERT INTO: thêm một đăng ký sự kiện mới
INSERT INTO event_registrations (event_id, student_name, student_code, email, status)
VALUES (1, 'Do Van G', 'SV007', 'g@example.edu.vn', 'registered');

-- 4) UPDATE ... WHERE id = ...: đổi phòng cho sự kiện id = 1
-- Luôn có WHERE để chỉ sửa đúng một dòng cần sửa.
UPDATE events
SET location = 'Phòng 105-HT1'
WHERE id = 1;

-- 5) DELETE ... WHERE id = ...: xóa đăng ký đã hủy có id = 6
-- Luôn có WHERE để không xóa toàn bộ bảng.
DELETE FROM event_registrations
WHERE id = 6;

-- Bổ sung theo buổi 5: lọc NULL phải dùng IS NULL.
-- Viết "WHERE location = NULL" sẽ không trả về dòng nào, vì NULL nghĩa là
-- chưa biết giá trị, không bằng bất cứ thứ gì, kể cả chính nó.
SELECT id, title, location FROM events WHERE location IS NULL;
SELECT id, title, location FROM events WHERE location = NULL;

-- Kiểm tra lại sau khi chạy 5 câu trên
SELECT id, title, location, start_at, status FROM events ORDER BY id;
SELECT id, event_id, student_name, student_code, status
FROM event_registrations ORDER BY id;
