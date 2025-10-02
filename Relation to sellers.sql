#In relation to the sellers:
#How many months of data are included in the magist database?
select month(order_purchase_timestamp),year(order_purchase_timestamp) ,count(*) as orders_placed from  orders 
 group by month(order_purchase_timestamp),year(order_purchase_timestamp) 
 order by year(order_purchase_timestamp),month(order_purchase_timestamp);
 
 select count(*) as total_month from (select month(order_purchase_timestamp),year(order_purchase_timestamp) ,count(*) as orders_placed from  orders 
 group by month(order_purchase_timestamp),year(order_purchase_timestamp) 
 order by year(order_purchase_timestamp),month(order_purchase_timestamp)) as monthly_data;
 
 
#How many sellers are there? How many Tech sellers are there? What percentage of overall sellers are Tech sellers?
select * from products;
select count(distinct (seller_id) )from sellers;
SELECT product_category_name_english,COUNT(*) AS product_count FROM products
JOIN product_category_name_translation USING(product_category_name)
GROUP BY product_category_name_english ORDER BY product_count DESC;

select count(distinct oi.seller_id) as tech_sellers from products as p join product_category_name_translation as pcn using
(product_category_name) join order_items as oi using (product_id)
 where pcn.product_category_name_english in('computers','tech','appliances','tele','electronics','tablets','laptop') ;
 
 SELECT COUNT(DISTINCT oi.seller_id) AS tech_sellers,
 (SELECT COUNT(DISTINCT seller_id) FROM order_items) AS total_sellers,
  ROUND(100.0 * COUNT(DISTINCT oi.seller_id) / (SELECT COUNT(DISTINCT seller_id) FROM order_items),2) AS tech_sellers_percentage
FROM products AS p
JOIN product_category_name_translation AS pcn USING (product_category_name)
JOIN order_items AS oi USING (product_id)
WHERE pcn.product_category_name_english IN ('computers','tech','appliances','tele','electronics','tablets','laptop');
 
#What is the total amount earned by all sellers? What is the total amount earned by all Tech sellers?
select * from order_payments;
SELECT SUM(price ) AS total_earnings_all_sellers
FROM order_items;

#Can you work out the average monthly income of all sellers? Can you work out the average monthly income of Tech sellers?
select * from order_items;
SELECT 
    ROUND(AVG(monthly_income), 2) AS avg_monthly_income_all_sellers
FROM (
    SELECT 
        oi.seller_id,
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        SUM(oi.price) AS monthly_income
    FROM order_items AS oi
    JOIN orders AS o USING(order_id)
    GROUP BY oi.seller_id, order_month
) AS seller_monthly;


SELECT 
    ROUND(AVG(monthly_income), 2) AS avg_monthly_income_tech_sellers
FROM (
    SELECT 
        oi.seller_id,
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        SUM(oi.price) AS monthly_income
    FROM order_items AS oi
    JOIN orders AS o USING(order_id)
    JOIN products AS p USING(product_id)
    JOIN product_category_name_translation AS pcn USING(product_category_name)
    WHERE pcn.product_category_name_english IN ('computers','tech','appliances','tele','electronics','tablets','laptop')
    GROUP BY oi.seller_id, order_month
) AS tech_seller_monthly;
