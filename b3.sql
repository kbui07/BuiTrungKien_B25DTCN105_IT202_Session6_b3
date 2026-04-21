-- input: user_id, booking_id, status
-- output: danh sach user_id vi pham dieu kien gian lan
-- logic: gom nhom theo user_id: group by
-- 		  dem tong so don: count
-- 		  dem so don cancelled: dung case when

create database ah;
use ah;

create table users (
    user_id int primary key,
    user_name varchar(100)
);

create table bookings (
    booking_id int primary key auto_increment,
    user_id int,
    status varchar(20),
    created_at date,
    foreign key (user_id) references users(user_id)
);

insert into users (user_id, user_name) values
(1, 'user a'),
(2, 'user b'),
(3, 'user c');

insert into bookings (user_id, status, created_at) values
(1, 'completed', '2024-01-01'),
(1, 'completed', '2024-01-02'),
(1, 'cancelled', '2024-01-03'),
(1, 'cancelled', '2024-01-04'),
(1, 'cancelled', '2024-01-05'),
(1, 'cancelled', '2024-01-06'),
(1, 'cancelled', '2024-01-07'),
(1, 'cancelled', '2024-01-08'),
(1, 'completed', '2024-01-09'),
(1, 'completed', '2024-01-10'),
(1, 'completed', '2024-01-11'),
(2, 'completed', '2024-01-01'),
(2, 'cancelled', '2024-01-02'),
(2, 'completed', '2024-01-03'),
(3, 'completed', '2024-01-01'),
(3, 'completed', '2024-01-02'),
(3, 'completed', '2024-01-03'),
(3, 'completed', '2024-01-04'),
(3, 'completed', '2024-01-05'),
(3, 'completed', '2024-01-06'),
(3, 'completed', '2024-01-07'),
(3, 'cancelled', '2024-01-08'),
(3, 'completed', '2024-01-09'),
(3, 'completed', '2024-01-10');

select user_id, count(*) as total_bookings, sum(case 
													when status = 'cancelled' then 1 
													else 0 
													end) cancelled_bookings
from bookings
group by user_id
having total_bookings >= 10 and cancelled_bookings > 5;