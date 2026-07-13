create database qlbh;
use qlbh;
create table customers(
customer_id int auto_increment primary key,
customer_name varchar(100) not null
);
create table orders(
order_id int auto_increment primary key,
order_date date not null,
customer_id int,
foreign key(customer_id) references customers(customer_id)
);
create table orders_items(
order_id int,
customer_id int,
product_name varchar(100) not null,
price decimal (10,2) not null,
foreign key ( order_id) references orders( order_id),
foreign key ( customer_id) references customers( customer_id)
);
alter table orders_items
add quantity int not null check(quantity >= 0);
INSERT INTO Customers (customer_name)
VALUES
('Nguyễn Văn An'),
('Trần Thị Bình'),
('Lê Văn Cường');

insert into orders( order_date, customer_id)
values
('2026-07-01', 1),
('2026-07-02', 2),
('2026-07-03', 1),
('2026-07-04', 3);



 
