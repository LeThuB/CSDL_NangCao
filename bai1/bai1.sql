create database sinhvien1;
use sinhvien1;
create table students(
student_id int auto_increment primary key,
full_name varchar (100) not null,
birth_year int not null,
gender varchar (5) not null,
score float
);
insert into students ( full_name, birth_year, gender, score)
values
('Nguyễn Văn An', 2005, 'Nam', 8.5),
('Trần Thị Bình', 2004, 'Nữ', 7.89),
('Lê Minh Anh', 2003, 'Nam', 9.2),
('Phạm Thu Hà', 2005, 'Nữ', 8.01),
('Hoàng Gia Bảo', 2002, 'Nam', 6.95),
('Đỗ Ngọc Mai', 2004, 'Nữ', 9.5),
('Vũ Thành Đạt', 2003, 'Nam', 7.3),
('Bùi Khánh Linh', 2005, 'Nữ', 8.8),
('Nguyễn Đức Mạnh', 2004, 'Nam', 6.5),
('Trần Hoài Nam', 2003, 'Nam', 9.0);
select student_id, upper(full_name) as HoTen
from students;

select full_name, 
year(curdate())-birth_year as Tuoi
from students;

select*from students;
select full_name,
round(score,1) as DiemTrungBinh
from students;
SELECT score
FROM students
WHERE full_name = 'Hoàng Gia Bảo';

update students
set score = 6.95
where student_id = 5;

select round(score,1)
from students
where full_name = 'Hoàng Gia Bảo';
--  tai sao 6.95 lai lam tron la 6.9

select 
count(*) as TongSinhVien,
max(score) as DiemCaoNhat,
min(score) as DiemThapNhat
from students;