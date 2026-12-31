<?php
// Buổi 3 · CREATE (Thêm vào mảng)
// Yêu cầu: form HTML method="post", có <label>, <input name="ten">, nút Thêm.
// Nhận dữ liệu bằng trim($_POST['ten'] ?? ''); chỉ thêm khi không rỗng.
// Thử 3 ca: tên hợp lệ, gửi trống/toàn dấu cách, nhập <b>Test</b>.

$suKien = ['Workshop PHP cơ bản', 'Ngày hội câu lạc bộ'];
$thongBao = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $moi = trim($_POST['ten'] ?? '');
    if ($moi !== '') {
        $suKien[] = $moi;
        $thongBao = 'Đã thêm sự kiện mới vào mảng.';
    } else {
        $thongBao = 'Tên sự kiện không được để trống.';
    }
}
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm sự kiện</title>
</head>
<body>
    <h1>Thêm sự kiện</h1>

    <?php if ($thongBao !== ''): ?>
        <p><?php echo htmlspecialchars($thongBao, ENT_QUOTES, 'UTF-8'); ?></p>
    <?php endif; ?>

    <form method="post" action="">
        <label for="ten">Tên sự kiện</label>
        <input type="text" id="ten" name="ten">
        <button type="submit">Thêm</button>
    </form>

    <p>Tổng số sự kiện: <?php echo count($suKien); ?></p>
    <ul>
        <?php foreach ($suKien as $ten): ?>
            <li><?php echo htmlspecialchars($ten, ENT_QUOTES, 'UTF-8'); ?></li>
        <?php endforeach; ?>
    </ul>

    <p><em>Lưu ý:</em> dữ liệu mới chỉ nằm trong mảng của lần chạy này.
    Tải lại trang bằng GET hoặc gửi form lần tiếp theo thì mục vừa thêm sẽ biến mất,
    vì mảng được khởi tạo lại từ đầu và chưa lưu vào cơ sở dữ liệu.</p>

    <nav>
        <a href="index.php">Trang chủ</a> |
        <a href="read.php">Danh sách sự kiện</a>
    </nav>
</body>
</html>
