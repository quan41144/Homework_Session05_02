-- Create database Homework_session05_01
create database Homework_session05_01;
-- Create table products
create table products(
	product_id serial primary key,
	product_name varchar(50) not null,
	category varchar(50)
);
-- Create table orders
create table orders(
	order_id int primary key,
	product_id int references products(product_id),
	quantity int,
	total_price numeric(10,2)
);

select * from products;
select * from orders;

-- insert data
insert into products(product_name, category) values
('Laptop Dell', 'Electronics'),
('IPhone 15', 'Electronics'),
('Bàn học gỗ', 'Furniture'),
('Ghế xoay', 'Furniture');

insert into orders(order_id, product_id, quantity, total_price) values
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

-- list query homework_session05_01
select sum(o.total_price) as total_sales, sum(o.quantity) as total_quantity, p.category
from products p join orders o on p.product_id = o.product_id
group by p.category
having sum(total_price) > 2000
order by total_sales desc;

-- list query homework_session05_02
-- the largest total_price
select p.product_name, sum(o.total_price) as total_revenue
from products p join orders o on p.product_id = o.product_id
group by p.product_id, p.product_name
having sum(o.total_price) = (
	select max(revenue)
	from ( 
		select sum(total_price) as revenue
		from orders
		group by product_id
	)
);
-- sum total_revenue of categories
select p.category, sum(o.total_price) as total_sales
from products p
join orders o on p.product_id = o.product_id
group by p.category;
-- intersect
select p.category
from products p join orders o on p.product_id = o.product_id
group by p.product_id, p.category
having sum(o.total_price) = (
	select max(revenue)
	from (
		select max(total_price) as revenue
		from orders
		group by product_id
	)
)
intersect

select p.category
from products p join orders o on p.product_id = o.product_id
group by p.category
having sum(o.total_price) > 3000;