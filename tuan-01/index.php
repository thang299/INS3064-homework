<?php
// Buổi 1 · PHP cơ bản
// Yêu cầu: ít nhất 3 biến + 1 hằng số (define), in ra trang bằng echo.

define('TEN_MON', 'INS3064 · Multimedia Design and Web Development');

$tenDuAn = 'Student Club & Event Management Platform';
$tenSinhVien = 'Thang'; // TODO: thay bằng họ tên đầy đủ khi nộp
$namHoc = 2026;
$soCauLacBoMau = 3;
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo htmlspecialchars($tenDuAn, ENT_QUOTES, 'UTF-8'); ?></title>
</head>
<body>
    <h1><?php echo htmlspecialchars($tenDuAn, ENT_QUOTES, 'UTF-8'); ?></h1>
    <?php
    echo '<p>Môn học: ' . htmlspecialchars(TEN_MON, ENT_QUOTES, 'UTF-8') . '</p>';
    echo '<p>Sinh viên: ' . htmlspecialchars($tenSinhVien, ENT_QUOTES, 'UTF-8') . '</p>';
    echo '<p>Năm học: ' . $namHoc . '</p>';
    echo '<p>Số câu lạc bộ mẫu dự kiến: ' . $soCauLacBoMau . '</p>';
    echo '<p>Trang này được chạy qua máy chủ PHP (localhost), không mở trực tiếp file.</p>';
    ?>
    <nav>
        <a href="read.php">Buổi 2 · Đọc danh sách từ mảng</a> |
        <a href="create.php">Buổi 3 · Thêm mục vào mảng</a>
    </nav>
</body>
</html>
