-- INS3064 · Tuần 2 · Buổi 4 + Buổi 6
-- Tạo CSDL 3 bảng có khóa chính, khóa ngoại (1-N), dữ liệu mẫu tối thiểu 5 dòng/bảng.
-- Chạy trong phpMyAdmin (MySQL/MariaDB) hoặc import file này.

CREATE DATABASE IF NOT EXISTS ins3064_club_event
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ins3064_club_event;

DROP TABLE IF EXISTS event_registrations;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS clubs;

-- Bảng 1: câu lạc bộ
CREATE TABLE clubs (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description VARCHAR(500) NULL,
    founded_date DATE NULL,
    status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- Bảng 2: sự kiện, mỗi sự kiện thuộc về 1 câu lạc bộ (clubs 1-N events)
CREATE TABLE events (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    club_id INT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    location VARCHAR(200) NULL,
    start_at DATETIME NOT NULL,
    capacity INT UNSIGNED NOT NULL DEFAULT 50,
    ticket_price DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    status ENUM('draft', 'open', 'closed', 'cancelled') NOT NULL DEFAULT 'open',
    CONSTRAINT chk_events_capacity CHECK (capacity > 0),
    CONSTRAINT chk_events_ticket_price CHECK (ticket_price >= 0),
    CONSTRAINT fk_events_club
        FOREIGN KEY (club_id) REFERENCES clubs (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE = InnoDB;

-- Bảng 3: đăng ký sự kiện, mỗi đăng ký thuộc về 1 sự kiện (events 1-N event_registrations)
CREATE TABLE event_registrations (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    event_id INT UNSIGNED NOT NULL,
    student_name VARCHAR(150) NOT NULL,
    student_code VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL,
    registered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('registered', 'cancelled', 'attended') NOT NULL DEFAULT 'registered',
    UNIQUE KEY uq_registration_event_student (event_id, student_code),
    CONSTRAINT fk_registrations_event
        FOREIGN KEY (event_id) REFERENCES events (id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE = InnoDB;

-- Dữ liệu mẫu: clubs (5 dòng)
INSERT INTO clubs (id, name, description, founded_date, status) VALUES
(1, 'CLB Lập trình', 'Cộng đồng sinh viên yêu thích lập trình web', '2024-09-01', 'active'),
(2, 'CLB Truyền thông', 'Thiết kế, quay dựng và truyền thông sự kiện', '2023-10-15', 'active'),
(3, 'CLB Âm nhạc', 'Biểu diễn và giao lưu âm nhạc', '2022-09-20', 'active'),
(4, 'CLB Thể thao', 'Bóng đá, cầu lông và chạy bộ', '2024-01-10', 'active'),
(5, 'CLB Tình nguyện', 'Hoạt động cộng đồng và thiện nguyện', '2021-11-05', 'inactive');

-- Dữ liệu mẫu: events (6 dòng)
INSERT INTO events (id, club_id, title, location, start_at, capacity, ticket_price, status) VALUES
(1, 1, 'Workshop PHP cơ bản', 'Phòng 104-HT1', '2027-01-05 08:00:00', 60, 0.00, 'open'),
(2, 1, 'Hackathon nội bộ', 'Phòng 105-HT1', '2027-01-12 08:00:00', 40, 50000.00, 'open'),
(3, 2, 'Workshop quay dựng video', 'Studio truyền thông', '2027-01-06 13:00:00', 30, 0.00, 'open'),
(4, 3, 'Đêm nhạc acoustic', 'Hội trường lớn', '2027-01-15 19:00:00', 200, 30000.00, 'open'),
(5, 4, 'Giải cầu lông sinh viên', 'Nhà thi đấu', '2027-01-10 07:30:00', 64, 20000.00, 'open'),
(6, 1, 'Seminar MySQL và khóa ngoại', 'Phòng 104-HT1', '2027-01-08 08:00:00', 60, 0.00, 'closed');

-- Dữ liệu mẫu: event_registrations (6 dòng)
INSERT INTO event_registrations (id, event_id, student_name, student_code, email, status) VALUES
(1, 1, 'Nguyen Van A', 'SV001', 'a@example.edu.vn', 'registered'),
(2, 1, 'Tran Thi B', 'SV002', 'b@example.edu.vn', 'registered'),
(3, 1, 'Le Van C', 'SV003', 'c@example.edu.vn', 'attended'),
(4, 2, 'Pham Thi D', 'SV004', 'd@example.edu.vn', 'registered'),
(5, 3, 'Hoang Van E', 'SV005', 'e@example.edu.vn', 'registered'),
(6, 4, 'Vu Thi F', 'SV006', 'f@example.edu.vn', 'cancelled');
