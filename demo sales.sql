create schema sales;
use sales;

create table sales(
sale_id int primary key,
product_id int,
quantity_sold int,
sale_date date,
total_price decimal(10, 2));

insert into sales(sale_id, product_id, quantity_sold, sale_date, total_price)
VALUES
(1, 101, 5,'2024-01-01', 2500.00),
(2, 102, 3,'2024-01-02', 900.00),
(3, 103, 2,'2024-01-02', 60.00),
(4, 104, 4,'2024-01-03', 80.00),
(5, 105, 6,'2024-01-03', 90.00);

select*from sales;
select sale_id,sale_date from sales;
select*from sales where total_price>100.00;
select sale_id,total_price from sales where sale_date='2024-01-03';
select sum(total_price) as Total_Revenue from Sales;
select sum(quantity_sold) as total_quantity from sales;
select sale_id,product_id,total_price from sales where quantity_sold>4;
select avg(total_price) as avg_total_price from sales;


