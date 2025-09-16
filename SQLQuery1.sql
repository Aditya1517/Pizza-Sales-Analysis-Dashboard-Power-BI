select * from pizza_sales;

-- total revenue
select sum(total_price) as Total_Revenue from pizza_sales;

-- average order value
select sum(total_price) / count(distinct order_id) as ave_order_id from pizza_sales;

-- total pizzas sold
select sum(quantity) as total_pizzas_sold from pizza_sales;

-- total orders placed
select count(distinct order_id) as total_orders from pizza_sales;

-- average pizzas per order
SELECT 
    cast(CAST(SUM(quantity) AS DECIMAL(10,2)) / cast(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) as decimal(10,2)) AS average_pizzas_per_order
FROM pizza_sales;

-- daily trend for orders
select
    datename(dw,order_date) as order_day, 
    count(distinct order_id) as total_Orders
from pizza_sales
group by datename(dw,order_date);

-- monthly trend for orders
select
    datename(month, order_date) as order_month,
    count(distinct order_id) as total_orders
from pizza_sales
group by datename(month, order_date)
order by 2 desc;

-- % of sales by pizza category
select 
    pizza_category, 
    cast(sum(total_price) as decimal(10,2)) as total_sales,
    cast(sum(total_price)*100/ (select sum(total_price) from pizza_sales where month(order_date)=1) as decimal(10,2)) as percent_of_sales 
from pizza_sales
where month(order_date) = 1 -- for january
group by pizza_category;

-- % of sales by pizza size
select 
    pizza_size, 
    cast(sum(total_price) as decimal(10,2)) as total_sales,
    cast(sum(total_price)*100/ (select sum(total_price) from pizza_sales where month(order_date)=1) as decimal(10,2)) as percent_of_sales
from pizza_sales
group by pizza_size
order by 2 desc;

-- top 5 best sellers by price
select top 5
    pizza_name,
    sum(total_price) as total_sales
from pizza_sales
group by pizza_name
order by 2 desc;

-- bottom 5 worst sellers by price
select top 5
    pizza_name,
    sum(total_price) as total_sales
from pizza_sales
group by pizza_name
order by 2 asc;

-- top 5 best sellers by quantity
select top 5
    pizza_name,
    sum(quantity) as total_sales
from pizza_sales
group by pizza_name
order by 2 desc;

-- bottom 5 worst sellers by quantity
select top 5
    pizza_name,
    sum(quantity) as total_sales
from pizza_sales
group by pizza_name
order by 2 asc;

