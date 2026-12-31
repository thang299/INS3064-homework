# Kịch bản quay OBS dưới 2 phút

Thay [Họ tên] và [MSV] bằng họ tên đầy đủ và mã sinh viên thật trước khi quay.
Mở sẵn trình duyệt (localhost/phpMyAdmin) và VS Code trước khi bấm quay.

## Tuần 1 — tiêu đề video: INS3064_Tuan1_[HoTen]_[MSV]
- 00:00–00:15: "Em là [Họ tên], mã sinh viên [MSV]. Đây là bài tập tuần 1 môn INS3064: PHP cơ bản, đọc danh sách từ mảng và thêm mục vào mảng qua form."
- 00:15–01:05: Mở `index.php` trên localhost, chỉ thanh địa chỉ để chứng minh chạy qua server.
  Mở `read.php`, chỉ danh sách in từ mảng. Mở `create.php`, nhập một tên sự kiện mới
  (danh sách tăng từ 2 lên 3 dòng), rồi bấm Thêm khi ô trống để chứng minh không thêm dòng rỗng.
  Nói một câu: mục vừa thêm biến mất ở lần gửi tiếp theo vì mảng khởi tạo lại, chưa lưu vào CSDL.
- 01:05–01:45: Trong VS Code chỉ 3 chỗ: mảng `$suKien`, `name="ten"` nối với `$_POST['ten']`,
  và `htmlspecialchars()` chống in mã HTML thô ra trang.
- 01:45–01:55: "Tuần 1 em đã chạy được PHP trên localhost, đọc mảng bằng foreach và thêm mục qua form POST có kiểm tra rỗng." Dừng trước 02:00.

## Tuần 2 — tiêu đề video: INS3064_Tuan2_[HoTen]_[MSV]
- 00:00–00:15: "Em là [Họ tên], mã sinh viên [MSV]. Đây là bài tập tuần 2: tạo MySQL, SQL cơ bản và liên kết bảng bằng khóa ngoại."
- 00:15–01:05: Mở phpMyAdmin, cho thấy CSDL `ins3064_club_event` có 3 bảng kèm dữ liệu mẫu.
  Chạy trực tiếp câu SELECT có WHERE/LIKE, rồi chạy INSERT hoặc UPDATE và cho thấy kết quả thay đổi.
- 01:05–01:45: Mở tab Structure/Designer hoặc file `erd.md`, giải thích quan hệ 1–N:
  một câu lạc bộ có nhiều sự kiện, một sự kiện có nhiều đăng ký.
  Nói rõ vì sao UPDATE/DELETE luôn phải có WHERE: để chỉ sửa/xóa đúng dòng, tránh tác động toàn bộ bảng.
- 01:45–01:55: "Tuần 2 em đã tạo được CSDL 3 bảng có khóa ngoại, dữ liệu mẫu và chạy đủ 5 câu lệnh SQL cốt lõi." Dừng trước 02:00.
