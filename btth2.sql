use mini_mart;
-- 1
select * from products 
where category = 'Nuoc giai khat'
and price between 10000 and 50000 and stock > 0;
-- 2
select  * from customers 
where full_name like 'Nguyen%' or address = 'Ha Noi';
-- 3
select o.order_id, o.order_date, o.`status`, c.full_name
from orders o 
join customers c on o.customer_id = c.customer_id
order by o.order_date desc;
-- 4 
select c.full_name, o.order_date, p.product_name, od.quantity, p.price
from customers c 
join orders o on c.customer_id = o.customer_id
join order_details od on o.order_id = od.order_id 
join products p on od.product_id = p.product_id;
-- 5
select  c.* from customers c
left join orders o on c.customer_id = o.customer_id
where o.order_id is null; 


