# Sơ đồ quan hệ (ERD) — Tuần 2

Ba bảng, hai mối quan hệ 1–N:

```mermaid
erDiagram
    CLUBS ||--o{ EVENTS : "1 câu lạc bộ có nhiều sự kiện"
    EVENTS ||--o{ EVENT_REGISTRATIONS : "1 sự kiện có nhiều đăng ký"

    CLUBS {
        int id PK
        varchar name
        varchar description
        date founded_date
        enum status
        datetime created_at
    }
    EVENTS {
        int id PK
        int club_id FK
        varchar title
        varchar location
        datetime start_at
        int capacity
        decimal ticket_price
        enum status
    }
    EVENT_REGISTRATIONS {
        int id PK
        int event_id FK
        varchar student_name
        varchar student_code
        varchar email
        datetime registered_at
        enum status
    }
```

Giải thích ngắn khi quay video:
- `clubs` 1–N `events`: một câu lạc bộ tổ chức nhiều sự kiện; khóa ngoại `events.club_id` trỏ về `clubs.id`.
- `events` 1–N `event_registrations`: một sự kiện có nhiều sinh viên đăng ký; khóa ngoại `event_registrations.event_id` trỏ về `events.id`.
- Ràng buộc `UNIQUE(event_id, student_code)` chống một sinh viên đăng ký trùng cùng một sự kiện.
- `UPDATE`/`DELETE` luôn phải có `WHERE` để chỉ tác động đúng dòng cần sửa/xóa, tránh sửa hoặc xóa toàn bộ bảng.
