# INS3064 · Bài tập cá nhân theo tuần

Sinh viên: Thang (GitHub: thang299)
<!-- TODO: bổ sung họ tên đầy đủ và mã sinh viên trước khi nộp chính thức -->

Môn học: INS3064 · Multimedia Design and Web Development
Đề tài dự án: Student Club & Event Management Platform

## Cấu trúc
- `tuan-01/` — PHP cơ bản, READ từ mảng, CREATE thêm vào mảng (Buổi 1–3)
  - `index.php`, `read.php`, `create.php`
- `tuan-02/` — MySQL, SQL cơ bản, liên kết bảng bằng khóa ngoại (Buổi 4–6)
  - `schema_seed.sql`, `queries_week2.sql`, `erd.md`
- `tuan-03/` — JOIN, chốt giữa kỳ, debug (Buổi 7–9)
- `tuan-04/` — PHP + MySQL (PDO), CRUD hoàn chỉnh (Buổi 10–12)
- `tuan-05/` — Đăng nhập Session, an toàn cơ bản, tương tác JS/AJAX (Buổi 13–15)
- `obs-scripts.md` — kịch bản quay video OBS dưới 2 phút cho từng tuần

## Video OBS
Mỗi tuần đúng 01 video OBS dưới 2 phút, tiêu đề `INS3064_TuanX_HoTen_MSV`,
tải lên YouTube Unlisted hoặc Google Drive mở quyền xem. Không đẩy file .mp4 lên Git.

- Tuần 1: <!-- dán link video tại đây -->
- Tuần 2: <!-- dán link video tại đây -->

## Cách chạy
- Tuần 1: copy `tuan-01/` vào `htdocs/` của XAMPP, mở `http://localhost/tuan-01/index.php`,
  hoặc chạy `php -S localhost:8000` trong thư mục `tuan-01/`.
- Tuần 2: bật Apache + MySQL trong XAMPP, mở phpMyAdmin, import `tuan-02/schema_seed.sql`,
  sau đó chạy từng câu trong `tuan-02/queries_week2.sql`.
