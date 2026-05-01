create database Cine_Magic;
use Cine_Magic;

create table movies(
	id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int not null,
    age_restriction int check(age_restriction >= 0 and age_restriction <= 18)
);

create table rooms(
	id int primary key auto_increment,
    name_room varchar(255) not null,
    max_seats int default 250,
    status_room int default 0 -- 0 là hoạt động, 1 là bảo trì
);
create table showtimes (
	id int primary key auto_increment,
    movie_id int,
    room_id int,
    show_time datetime not null,
    ticket_price decimal(15, 2) check(ticket_price >= 0),
    constraint fk_moive_showtime foreign key (movie_id)references movies(id),
    constraint fk_room_showtime foreign key (room_id) references rooms(id)
);

create table bookings(
	id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(255) not null,
    phone varchar(11) not null,
    booking_date datetime default current_timestamp,
    constraint fk_showtime_booking foreign key (showtime_id) references showtimes(id)
);
INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Lật Mặt 7: Một Điều Ước', 138, 13),
('Hành Tinh Khỉ: Vương Quốc Mới', 145, 13),
('Doraemon: Bản Giao Hưởng Đất Trời', 115, 0),
('Bóng Đè', 105, 18);

INSERT INTO rooms (name_room, max_seats, status_room) VALUES
('Phòng Chiếu 01', 200, 0),
('Phòng Chiếu 02', 150, 0),
('Phòng Chiếu 03', 100, 1); -- Đang bảo trì

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-02 18:30:00', 85000.00),
(2, 2, '2026-05-02 19:00:00', 90000.00),
(3, 1, '2026-05-03 09:00:00', 70000.00),
(4, 2, '2026-05-03 21:30:00', 95000.00),
(1, 2, '2026-05-03 14:00:00', 85000.00);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyễn Văn A', '0901234567'),
(1, 'Trần Thị B', '0907654321'),
(2, 'Lê Văn C', '0912333444'),
(2, 'Phạm Minh D', '0988777666'),
(3, 'Hoàng Anh E', '0933444555'),
(3, 'Đỗ Thanh F', '0944555666'),
(4, 'Vũ Quang G', '0955666777'),
(4, 'Bùi Tuyết H', '0966777888'),
(5, 'Đặng Văn I', '0977888999'),
(5, 'Trương Mỹ K', '0988999000');