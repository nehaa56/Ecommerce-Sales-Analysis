create database ecommerce;
show databases;
use ecommerce;
show tables;
select * from orders;
-- Total Orders
select count(*) as Total_Orders from orders;

-- Total Sales
select sum(Net_Amount) as Total_Sales from orders;

-- Top Products
select
product,sum(net_Amount) as sales
from orders
group by product
order by sales desc;

-- Top Cities
select
city,sum(net_amount) as sales
from orders
group by city
order by sales desc;

-- Monthly Sales
select 
Month,sum(net_amount) as sales
from orders
group by month;

-- Highest Profit Products
select 
product, sum(profit) as profit
from orders
group by product
order by profit desc;

-- Payment mode distribution
select 
payment_mode,
count(*) as Total_orders
from orders
group by payment_mode;

-- cancelled orders
select *
from orders
where order_status='Cancelled';


