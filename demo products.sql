create schema products;
use products;

create table products(
p_id int primary key,
p_name varchar(50),
category varchar(50),
unit_price decimal(10,2));

insert into products(p_id,p_name,category,unit_price)
values
(101,'LAPTOP','ELECTRONICS',500.00),
(102,'SMARTPHONE','ELECTRONICS',300.00),
(103,'HEADPHONES','ELECTRONICS',30.00),
(104,'KEYBOARD','ELECTRONICS',20.00),
(105,'MOUSE','ELECTRONICS',15.00);

select*from products;
select p_name,unit_price from products;
select*from products where category='ELECTRONICS';
select p_id,p_name,unit_price from products where unit_price>100;
select avg(unit_price) as avg_unit_price from products;
select p_name,max(unit_price) as max_price from products group by p_name limit 1;
select p_name,unit_price from products order by unit_price desc;
select p_name,category from products order by category asc;


select p_name,max(unit_price) as max_price from products group by p_name limit 2 offset 2;
select p_name,unit_price from products order by unit_price desc limit 3 offset 1;
