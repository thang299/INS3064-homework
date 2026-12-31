<?php
// Buổi 2 · READ (Đọc mảng)
// Yêu cầu: lưu danh sách trong mảng, dùng foreach in từng dòng vào <ul><li>,
// có bọc htmlspecialchars(). Thử đổi 1 tên trong mảng rồi tải lại trang.

$suKien = ['Workshop PHP cơ bản', 'Ngày hội câu lạc bộ'];
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sự kiện</title>
</head>
<body>
    <h1>Danh sách sự kiện</h1>
    <p>Tổng số sự kiện: <?php echo count($suKien); ?></p>
    <ul>
        <?php foreach ($suKien as $ten): ?>
            <li><?php echo htmlspecialchars($ten, ENT_QUOTES, 'UTF-8'); ?></li>
        <?php endforeach; ?>
    </ul>
    <nav>
        <a href="index.php">Trang chủ</a> |
        <a href="create.php">Thêm sự kiện</a>
    </nav>
</body>
</html>
