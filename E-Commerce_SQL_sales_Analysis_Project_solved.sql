USE E_Commerce_Project;

select * from customers limit 10;
select * from order_items limit 10;
select * from orders limit 10;
select * from products limit 10;

-- problem 1) What is our total revenue so far?
select round(sum(quantity*unit_price),2) as total_revenue from order_items;

-- problem 2)How many total orders have we received?
select count(order_id) as total_orders from orders;

-- problem 3) How many total customers do we have?
select count(customer_id) as Total_Cusotmers
 from customers;
-- problem 4) How many total products do we sell?
select count(product_id) as Total_products 
from products;

-- problem 5) what is the average amount a customer spends per order?
select round(sum(quantity*unit_price)/count(distinct order_id),2) as Average_AmountSpend_by_Customers
from order_items;

-- problem 6) what are the top 5 best-selling products?
 select
 p.product_name,
 sum(o.quantity) as total_qty
 from order_items as o
 join products as p
 on o.product_id = p.product_id 
 group by p.product_name
 order by total_qty desc
 limit 5;
 
-- problem 7) Which category is generating the most revenue?
select
p.category,
sum(o.quantity * o.unit_price) as most_revenue
from order_items as o
join products as p
on o.product_id = p.product_id
group by p.category
order by most_revenue desc;

-- problems 8) Who are our top 5 most valuable customers?
select
c.customer_name,
round(sum(oi.quantity * oi.unit_price),2) as  revenue
from customers as c
join orders as o
on c.customer_id = o.customer_id 
join order_items oi on oi.order_id = o.order_id
group by c.customer_name
order by revenue desc limit 5;

-- problem 9) how has our revenue trended month by month?

select date_format(o.order_date,'%Y-%m') as month,
round(sum(oi.quantity*oi.unit_price),2) as rev
from orders o 
join order_items oi on o.order_id = oi.order_id
group by month
order by month desc;

-- problem 10) Which city is generating the most sales?
select
c.city,
round(sum(oi.quantity * oi.unit_price),2) as most_sales
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on oi.order_id = o.order_id
group by c.city
order by most_sales desc
limit 1;

-- problem 11) Which customers purchase repeatedly?
select customer_id,count(order_id) as total_orders
from orders
group by customer_id
having count(order_id)>1
order by total_orders desc;
-- OR --
select 
c.customer_id,
c.customer_name,
count(o.order_id) as total_orders
from customers c 
join orders o on c.customer_id = o.customer_id
group by c.customer_name, c.customer_id
having count(o.order_id)>1
order by total_orders desc;

-- problem 12) Which customers have never placed an order?
select 
c.customer_name,
c.customer_id
from customers c
left join orders o on c.customer_id =o.customer_id
where o.order_id is null;

-- problem 13) which customers have been inactive in the last 90 days?

select c.customer_id,c.customer_name, MAX(o.order_date) as last_order
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having max(o.order_date)<'2026-04-30' or max(o.order_date) is null
order by last_order;

-- problem 14) What is the best-selling category?

select 
p.category,
round(sum(oi.quantity ),2) as best_sale_category
from products p 
join order_items oi on oi.product_id = p.product_id
group by p.category
order by best_sale_category desc
limit 1;

-- problem 15) Which product generates the highest revenue?

select 
p.product_name,
round(sum(oi.quantity * oi.unit_price),2) as highest_revenue_product
from products p 
join order_items oi on oi.product_id = p.product_id
group by p.product_name
order by highest_revenue_product desc
limit 1;

-- problem 16) Which product generates the lowest revenue?
select 
p.product_name,
round(sum(oi.quantity * oi.unit_price),2) as highest_revenue_product
from products p 
join order_items oi on oi.product_id = p.product_id
group by p.product_name
order by highest_revenue_product asc
limit 1;

-- problems 17) On average, how many products are bought per orders?

select round(avg(product_count),2) as avg_prodcuts_order
from(
select order_id,sum(quantity) as product_count
from order_items
group by order_id) t;

-- problems 18) Which orders are worth more than 10,000?

select order_id, round(sum(quantity*unit_price),2) as order_value
from order_items
group by order_id
having sum(quantity*unit_price)>10000
order by order_value desc
limit 10;

-- problem 19) Which customers have the highest average order value?

select customer_id, round(avg(order_value),2) as avg_order_value
from(
select o.customer_id, o.order_id, sum(oi.quantity * oi.unit_price) as order_value
from orders o 
join order_items oi on o.order_id = oi.order_id
group by o.customer_id, o.order_id ) t
group by customer_id
order by avg_order_value
limit 5;

-- problem 20) What are the top 3 cities by revenue?

select c.city , round(sum(oi.quantity * oi.unit_price),2) as rev
from customers c 
join orders o on o.customer_id = c.customer_id
join order_items oi on oi.order_id = o.order_id
group by c.city
order by rev desc
limit 3;

-- problem 21) how are customers ranked based on revenue ?
with customer_rev as(
select o.customer_id, sum(oi.quantity*oi.unit_price) as rev
from orders o
join order_items oi on oi.order_id = o.order_id
group by o.customer_id
)
select customer_id ,round(rev,2) as revenue,
dense_rank() over(order by rev desc) rev_rank
from customer_rev
order by rev_rank
limit 10;

-- problems 22) What is the top selling product in each category?
with product_sales as(
select p.category, p.product_name ,sum(oi.quantity) as total_sold
from products p
join order_items oi on oi.product_id = p.product_id
group by p.category , p.product_name)
select category,product_name, total_sold
from(
select * ,row_number() over(partition by category order by total_sold desc) as rnk
from product_sales) t
where rnk =1;

-- problem 23)How has our revenue accumulated over time — running total?
with daily_sales as(
select o.order_date, sum(oi.quantity*oi.unit_price) as daily_revenue
from orders o 
join order_items oi on o.order_id = o.order_id
group by o.order_date)
select order_date,daily_revenue,
sum(daily_revenue) over(order by order_date) as running_rev
from daily_Sales
order by order_date
limit 15;

-- problem 24) When was each customer's previous order placed?

select  distinct customer_id,order_id,order_date,
lag(order_date) over(partition by customer_id order by order_date) as previous_order_date
from orders
order by customer_id, order_date
limit 20;

-- problem 25)When was each customer's next order placed, if any?
 select 
 customer_id,order_id,order_date,
 lead(order_date) over (partition by customer_id order by order_date) as next_order_date
 from orders
 order by customer_id, order_date
 limit 20;

-- problem 26) How many days are there between a customer's consecutive orders?

select customer_id , order_date,
datediff(order_date,lag(order_date) over(partition by customer_id order by order_date)) as days_between_orders
from orders
order by customer_id, order_date
limit 20;

-- problem 27) Who are the top 3 customers by revenue?
with customer_rev as(
select o.customer_id, sum(oi.quantity*oi.unit_price) as revenue
from orders o 
join order_items oi on o.order_id = oi.order_id
group by o.customer_id
)
select customer_id, round(revenue,2) as rev , rnk
from(
select * , dense_rank() over(order by revenue desc) as rnk
from customer_rev) t
where rnk<=3;

-- problem 28) What percentage does each product contribute to total revenue?
with product_revenue as(
select p.product_name, sum(oi.quantity*oi.unit_price) as revenue
from products p 
join order_items oi on p.product_id = oi.product_id
group by p.product_name
)
 select product_name, revenue,
	round(revenue *100 / sum(revenue) over() ,2) as revenue_percentage
    from product_revenue
    order by revenue desc
    limit 10;

-- problem 29) What is the month-over-month revenue growth?
 with monthly_sales as(
 select date_format(o.order_date,'%y-%m') as month,
 sum(oi.quantity*oi.unit_price) as revenue
 from orders o
 join order_items oi on oi.order_id = o.order_id
 group by month
 )
 select month , revenue,
 round(lag(revenue) over(order by month),2) previous_month_revenue,
 round(100*(revenue-lag(revenue) over(order by month )) / lag(revenue) over(order by month),2) as growth_percentage
 from monthly_sales
 order by month;
-- problem 30) What was each customer's highest-value order?
with order_values as(
select o.customer_id, o.order_id, sum(oi.quantity*oi.unit_price) as order_value
from orders o 
join order_items oi on oi.order_id = o.order_id
group by o.customer_id,o.order_id
)
select customer_id,order_id,order_value
from(
select *, row_number() over(partition by customer_id order by order_value desc) as rnk
from order_values
) t
where rnk =1
order by order_value desc
limit 10;

-- problems 31)What is each customer's lifetime value — CLV?
select o.customer_id, sum(oi.quantity*oi.unit_price) as customer_lifetime_value
from orders o 
join order_items oi on oi.order_id = o.order_id
group by o.customer_id
order by customer_lifetime_value desc
limit 10;

-- prbolem 32) What percentage of customers make repeat purchases?
with customer_orders as(
select customer_id,count(*) as total_orders
from orders
group by customer_id
)
select round(100.0*count(case when total_orders>1 then 1 end)/count(*),2)
as repeat_purchase_rate
from customer_orders;
-- problem 33) How many customers are new vs returning?
with first_order as(
select customer_id, min(order_date) as first_order_date
from orders
group by customer_id
)
select
case when o.order_date = f.first_order_date then 'New Customer'
else 'Returning_Customer' End as customer_type,
count(*) as total_orders
from orders o 
join first_order f on o.customer_id = f.customer_id
group by customer_type;

-- problem 34)How many customers were active each month — retention?

with monthly_orders as(
select distinct customer_id , date_format(order_date,'%y-%m') as order_month
from orders
)
select order_month, count(distinct customer_id) as active_customers
from monthly_orders
group by order_month
order by order_month;

-- problem 35)Which customers purchase from more than one category?
select o.customer_id , count(distinct p.category) as categories_purchased
from orders o 
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id
having count(distinct p.category)>1
order by categories_purchased desc
limit 15;

-- problem 36) Which two product are most frequently purchased together?
select oi1.product_id as product_1 , oi2.product_id as product2, count(*) as purchase_count
from order_items oi1
join order_items oi2
	on oi1.order_id = oi2.order_id
    and oi1.product_id < oi2.product_id
group by oi1.product_id, oi2.product_id
order by purchase_count desc
limit 10;    

-- problem 37) On average, how many days pass between a customer's orders?
 with customer_orders as(
    select customer_id,order_date,
    lag(order_date) over(partition by customer_id order by order_date) as previous_order
    from orders
    )
    select customer_id,
    round(avg(datediff(order_date, previous_order)),2) as avg_days_orders
    from customer_orders
    where previous_order is not null
    group by customer_id
    order by avg_days_orders
    limit 15;

-- problem 38) Which product category is growing the fastest?
 with monthly_category_sales as(
 select date_format(o.order_date,'%Y-%m') as month_name,
 p.category, sum(oi.quantity*oi.unit_price) as revenue
 from orders o 
 join order_items oi on oi.order_id = o.order_id
 join products p on p.product_id = oi.product_id
 group by month_name, p.category
 )
 select month_name, category, round(revenue,2) as rev,
 revenue-lag(revenue) over(partition by category order by month_name) as revenue_growth
 from monthly_category_sales
 order by revenue_growth desc
 limit 15;

-- 39) which customers are at risk of churn?
select customer_id, max(order_date) as last_order_date
from orders
group by customer_id
having max(order_date) < '2026-04-30'
order by last_order_date
limit 15;

-- 40) How do cusotmer look based on RFM - Recency,Frequency, Monetary -analysis?
select o .customer_id,
datediff('2026-07-30',max(o.order_date)) as recency_days,
count(distinct o.order_id) as frequency,
sum(oi.quantity * oi. unit_price) as monetary
from orders o 
join order_items oi on o.order_id = oi.order_id
group by o.customer_id
order by monetary desc
limit 15;

-- 41) what is the daily sales trends?
select o.order_date, sum(oi.quantity*oi.unit_price) as daily_revenue
from orders o 
join order_items oi on o.order_id = oi.order_id
group by o.order_date
order by o.order_date
limit 15;

-- 42) what are the top 10 selling product?
select p.product_name, sum(oi.quantity) as total_quantity
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
order by total_quantity desc
limit 10; 


-- 43) who are the top 10  customers by revenue?
select c.customer_name, sum(oi.quantity * oi.unit_price) as revenue
from customers c
join orders o on o.customer_id = c.customer_id
join order_items oi on oi.order_id = o.order_id
group by c.customer_name
order by revenue desc
limit 10;

-- 44) how much revenue comes from male or female customers?
 select c.gender, sum(oi.quantity* oi.unit_price) as rev
 from customers c
 join orders o on o.customer_id = c.customer_id
 join order_items oi on oi.order_id = o.order_id
 group by c.gender
 order by rev desc;
 
 -- 45) what is our customer churn rate ?
 with customer_status as(
 select customer_id, max(order_date) as last_order_date,
 case when max(order_date) < '2026-04-30' then 1 else 0 end as is_churned
 from orders
 group by customer_id
 )
 select round(100* sum(is_churned)/ count(*),2) as churn_rate_per
 from customer_status;

-- 46) what percentage of orders get cancelled?
 select round(100* count(case when order_status = 'Cancelled' then 1 end) /
 count(*),2) as cancellation_rate_per
 from orders;

-- 47 ) how many orders were delivered vs cancelled?
select order_status, count(*) as total_orders
from orders
where order_status in ('Delivered','Cancelled')
group by order_status;

-- 48)what is the worst- selling category?
 select p.category, sum(oi.quantity) as units_sold
 from products p
 join order_items oi on p.product_id = oi.product_id
 group by p.category
 order by units_sold asc
 limit 1;
-- 49) what is the most expensive product sold?
select product_name, unit_price
from products
order by unit_price desc
limit 1;

-- 50) which month had the highest revenue?
with monthly_revenue as (
select date_format(o.order_date,'%Y-%m') as month_data,
sum(oi.quantity* oi.unit_price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
group by  month_data
)
select month_data, revenue
from monthly_revenue
order by revenue desc
limit 1;

with first_orders as (
select customer_id, min(order_date) as first_order_date
from orders
group by customer_id
)
select date_format(first_order_date,'%Y-%m') as acquisition_month, count(customer_id)
as new_customers
from first_orders
group by acquisition_month
order by acquisition_month;

-- 52) what percentage does each category contribute total revenue?
 with category_revenue as (
 select p.category, sum(oi.quantity*oi.unit_price) as revenue
 from products p
 join order_items oi on p.product_id = oi.product_id
 group by p.category
 )
 select category, round(revenue,2) as rev,
 round(100* revenue / sum(revenue) over(),2) as rev_contribution_percentage
 from category_revenue
 order by rev desc;
