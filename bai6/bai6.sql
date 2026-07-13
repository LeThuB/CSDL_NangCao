create database ptdt;
use ptdt;
create table customes(
customer_id int auto_increment primary key,
customer_name varchar(50) not null
);
rename table customes to customers;
create table orders(
order_id int auto_increment primary key,
order_data date not null,
customer_id int,
foreign key ( customer_id) references customers(customer_id)
);

create table order_items(
order_id int not null,
customer_id int not null,
product_name varchar(100) not null,
quantity int not null,
price decimal(10,2) not null,
primary key( order_id, product_name),
foreign key (order_id) references orders(order_id),
foreign key( customer_id) references customers( customer_id)
);

INSERT INTO customers(customer_name)
VALUES
('Nguyễn Văn An'),
('Trần Thị Bình'),
('Lê Hoàng Nam'),
('Phạm Minh Anh');
select * from customers;
alter table orders

rename column order_data to order_date;
INSERT INTO orders(order_date, customer_id)
VALUES
('2026-01-05', 1),
('2026-01-10', 1),
('2026-01-12', 2),
('2026-01-15', 3),
('2026-01-20', 4);
select * from orders;

INSERT INTO order_items(order_id, customer_id, product_name, quantity, price)
VALUES
(1, 1, 'Laptop Dell', 1, 15000000),
(1, 1,'Chuột Logitech', 2, 500000),
(1, 1,'Bàn phím cơ', 1, 1200000),
(2, 1, 'Điện thoại Samsung', 1, 12000000),
(2, 1,'Tai nghe Bluetooth', 1, 800000),

(3, 2, 'Laptop Asus', 1, 18000000),
(3, 2, 'USB 64GB', 2, 200000),
(4, 3, 'Màn hình LG', 1, 5000000),
(5, 4, 'iPhone 15', 1, 22000000),
(5, 4, 'Ốp lưng', 1, 300000);

select * from order_items;

select c.customer_name, o.order_id from customers as c
inner join orders as o
on c.customer_id = o.customer_id;

select c.customer_name, o.order_id, 
sum(oi.quantity * oi.price) as TongTien
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on oi.order_id = o.order_id
group by o.order_id, c.customer_name;

-- tổng doanh thu của mỗi khách hàng
select c.customer_name, c.customer_id ,
sum(oi.quantity * oi.price) as TongTien
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on o.order_id = oi.order_id
group by customer_id, customer_name;

-- Chỉ hiển thị:
-- các khách hàng có tổng doanh thu lớn hơn 20.000.000
select c.customer_name, c.customer_id ,
sum(oi.quantity * oi.price) as TongTien
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on o.order_id = oi.order_id
group by customer_id, customer_name
having sum(oi.quantity * oi.price) > 20000000;

-- khách hàng có doanh thu cao nhất
select c.customer_name, c.customer_id ,
sum(oi.quantity * oi.price) as TongTien
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on o.order_id = oi.order_id
group by c.customer_id, c.customer_name
having 
sum(oi.quantity * oi.price) = ( 
select Max(TongTien) from (
select sum(oi.quantity * oi.price) as TongTien
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
inner join order_items as oi
on o.order_id = oi.order_id
group by c.customer_id) as Bang
);