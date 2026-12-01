-- 1- calculates Total revenue, average order price, median order price, max and min order price, standard deviation 
SELECT 
    round(sum(price + freight_value)) as Total_Revenue,
    round(avg(price + freight_value)) as Average_price,
    percentile_cont(0.5) within GROUP (order by price + freight_value) AS median_price,
    round(max(price + freight_value)) AS max_price,
    round(min(price + freight_value)) AS min_price,
    round(stddev_pop(price + freight_value)) AS standard_deviation
FROM olist_order_items;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 2- calculates monthly revenue trends ordered by month DESC -- using CTEs and FILTER function and multiple JOIN 
with monthly_revenues AS (
select 
    DATE_TRUNC('month', order_purchase_timestamp)::DATE as monthly_date,
    order_id,
    order_status
FROM olist_orders
)
SELECT 
    monthly_date,
    SUM(payment_value) AS Total_monthly_revenue,
    SUM(payment_value) FILTER (WHERE order_status NOT IN ('Canceled', 'Unavailable')) AS active_monthly_revenue,
    SUM(payment_value) FILTER (WHERE order_status IN ('Canceled', 'Unavailable')) AS Monthly_loses
FROM monthly_revenues AS m
LEFT JOIN olist_order_payments AS p
ON m.order_id = p.order_id
GROUP BY monthly_date
ORDER BY Total_monthly_revenue DESC
;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 3- calculates top 10 cities by customer count and revenue -- using JOIN
SELECT
    customer_city,
    count(DISTINCT o.order_id) AS order_count,
    sum(payment_value) AS total_revenue
FROM olist_orders AS O
INNER JOIN olist_customers AS C  ON o.customer_id = c.customer_id
INNER JOIN olist_order_payments AS p ON o.order_id = p.order_id
GROUP BY customer_city
ORDER BY order_count DESC
LIMIT 10;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 4- calculates total revenue by peyment method and order value + freight value -- using CTEs and JOIN
WITH revenue as (
SELECT  
    order_id,
    sum(price + freight_value) as order_total
FROM olist_order_items
GROUP BY order_id
)
SELECT  
    p.payment_type,
    count(DISTINCT p.order_id) as order_count,
    round(sum(r.order_total)::numeric, 0) as total_revenue
FROM olist_order_payments as P
INNER JOIN revenue as R 
ON r.order_id = p.order_id
group BY payment_type
ORDER BY total_revenue DESC;

---------------------------------------------------------------

-- 5- calculates total revenue by peyment method and payment value
SELECT 
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    round(SUM(payment_value)::numeric,0) AS total_revenue
FROM olist_order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;

/* using query 5 is better because it calculates the actual cash collected (Net Revenue) by customer and not relaying on (items price and freight value) 
as payment value includes all payment types like discounts, vouchers and credit card interest */

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 6- calculates top 10 customers by order count and total payment -- using multiple JOIN
SELECT
    customer_unique_id,
    count(DISTINCT o.order_id) AS order_count,
    sum(payment_value) AS total_payment
FROM olist_customers AS c
INNER JOIN olist_orders AS o ON c.customer_id = o.customer_id
INNER JOIN olist_order_payments AS P ON o.order_id = p.order_id
GROUP BY customer_unique_id
ORDER BY order_count DESC
limit 10;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 7- calculates difference between (repeat customers vs one time buyer) order count -- using FILTER function and using CTEs
with customer_purchase_count AS(
    SELECT
         count(*) AS order_count
    FROM olist_customers 
    group by customer_unique_id
    ORDER BY order_count DESC
)
SELECT
    count(*) AS Total_customers,
    count(*) filter (where order_count = 1) AS one_time_buyer,
    count(*) filter (where order_count > 1) AS repeat_customers
FROM customer_purchase_count;

---------------------------------------------------------------

-- 8- calculates difference between (repeat customers vs one time buyer) order count -- using CASE function and using CTEs
with customer_purchase_count AS(
    SELECT
         count(*) AS order_count
    FROM olist_customers
    group by customer_unique_id
    ORDER BY order_count DESC
)
SELECT
    count(*) AS Total_customers,
    SUM (case when order_count = 1 then 1 else 0 end) AS one_time_buyer,
    SUM (case when order_count > 1 then 1 else 0 end) AS repeat_customers
FROM customer_purchase_count;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 9- calcualtes difference between (full payment vs installment) order count -- using FILTER function and using subquery
SELECT
    count(*) AS total_orders,
    count(*) filter (where installments_count = 1) AS full_payment,
    count(*) filter (where installments_count > 1) AS installment
FROM (
    SELECT
        order_id,
        count(payment_installments) AS installments_count
    FROM olist_order_payments
    group by order_id
) AS order_stats;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------