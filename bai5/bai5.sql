create database qldt;
use qldt;
create table scores(
student_id int not null,
subjects varchar(100) not null,
score decimal(10,2)
);

INSERT INTO scores(student_id, subjects, score)
VALUES
(1,'Cơ sở dữ liệu', 8.5),
(1,'Lập trình Java', 7.8),
(1,'Toán cao cấp', 9.0),
(2,'Mạng máy tính', 8.25),
(2,'Hệ điều hành', 7.5),
(3,'Lập trình Python', 9.2),
(3,'Cấu trúc dữ liệu', 8.89),
(3,'Kỹ thuật phần mềm', 7.9);

select * from scores;
select student_id, 
avg(score) as DiemTB
from scores
group by student_id;

-- Chỉ hiển thị các sinh viên có:
-- điểm trung bình ≥ 7.0
select student_id,
round(avg(score),1) as DiemTB
from scores
group by student_id
having round(avg(score),1) >8.0;

select student_id,
avg(score) as DiemTB
from scores
group by student_id
having avg(score) > All(
select avg(score)
from scores 
group by student_id);

select avg(score) from scores;
select student_id,
avg(score) as DTB
from scores
group by student_id
having avg(score) > (
select 
avg(score) from scores);