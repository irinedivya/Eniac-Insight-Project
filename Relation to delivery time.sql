#In relation to the delivery time:
#What’s the average time between the order being placed and the product being delivered?
select * from orders;
select order_purchase_timestamp, order_purchase_timestamp from orders;
select avg(TIMESTAMPDIFF(HOUR,order_purchase_timestamp, order_delivered_customer_date)) as average_delivery_time_hours from orders 
where order_delivered_customer_date is not null;
select avg(TIMESTAMPDIFF(DAY,order_purchase_timestamp, order_delivered_customer_date)) as average_delivery_time_day from orders 
where order_delivered_customer_date is not null;

#How many orders are delivered on time vs orders delivered with a delay?
select * from orders;
select count(order_id) from orders where order_delivered_customer_date is not null;
select sum(order_delivered_customer_date<=order_estimated_delivery_date) as ontime_delivery,
sum(order_delivered_customer_date > order_estimated_delivery_date) as delay_delivery from orders
 where order_delivered_customer_date is not null;

#Is there any pattern for delayed orders, e.g. big products being delayed more often?


