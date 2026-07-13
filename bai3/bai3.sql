create database tvl;
use tvl;
create table products(
product_id int auto_increment primary key,
product_name varchar (100) not null,
category varchar(50) not null,
price decimal(10,2) not null
);

insert into products( product_name, category, price)
values
('iPhone 15 Pro', 'Điện thoại', 28990000),
('Samsung Galaxy S24', 'Điện thoại', 22990000),
('Laptop Dell Inspiron 15', 'Laptop', 18990000),
('MacBook Air M3', 'Laptop', 29990000),
('Tai nghe AirPods Pro 2', 'Phụ kiện', 5990000),
('Chuột Logitech MX Master 3S', 'Phụ kiện', 2490000),
('Bàn phím Logitech K380', 'Phụ kiện', 890000),
('Tủ lạnh LG Inverter 635L', 'Đồ gia dụng', 22500000),
('Máy giặt Samsung AI 12kg', 'Đồ gia dụng', 17990000),
('Lò vi sóng Panasonic', 'Đồ gia dụng', 3290000),
('Nồi cơm điện Sharp', 'Đồ gia dụng', 1590000),
('Máy hút bụi Xiaomi', 'Đồ gia dụng', 4290000),
('Smart TV Sony 55 inch', 'Điện tử', 18990000),
('Loa JBL Charge 5', 'Điện tử', 3990000),
('Màn hình Dell 27 inch', 'Điện tử', 7490000);

select * from products;

select * from products
where price > (  select avg(price) from products );

select * from products
where category in( 
select category 
from products
where price > 20000000);

select product_name, category from products
where price in (
select max(price) from products
group by category);

SELECT product_name, category, price
FROM products p
WHERE price = (
    SELECT MAX(price)
    FROM products
    WHERE category = p.category
);