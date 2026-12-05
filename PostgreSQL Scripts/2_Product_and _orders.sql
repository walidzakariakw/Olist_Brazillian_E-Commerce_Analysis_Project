
-- 1- calculates total orders count and average of (approve time, carry time, delivery time) -- using time rounding to 24 hours
SELECT
    COUNT(*) AS ORDER_COUNT,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_approved_at - order_purchase_timestamp)), 'DD"d" HH24"h" MI"m"') AS avg_approve_time,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_delivered_carrier_date - order_approved_at)), 'DD"d" HH24"h" MI"m"') AS avg_carry_time,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_delivered_customer_date - order_delivered_carrier_date)), 'DD"d" HH24"h" MI"m"') AS avg_delivery_time
FROM olist_orders;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 2- calculates difference between (approved orders vs declined orders) by order count and total revenue -- using JOIN and FILTER functions
SELECT
    count(DISTINCT o.order_id) FILTER (where order_status not in ('Canceled', 'Unavailable')) AS approved_orders_count,
    sum(payment_value) FILTER (where order_status not in ('Canceled', 'Unavailable')) AS approved_orders_value,
    count(DISTINCT o.order_id) FILTER (where order_status in ('Canceled', 'Unavailable')) AS declined_orders_count,
    sum(payment_value) FILTER (where order_status in ('Canceled', 'Unavailable')) AS declined_orders_value
FROM olist_orders AS o
INNER JOIN olist_order_payments AS p
ON o.order_id = p.order_id;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 3- calculates order count and total revenue by order status
SELECT 
    order_status,
    count(DISTINCT o.order_id) AS order_count,
    sum(payment_value) AS order_value 
FROM olist_orders AS o
INNER JOIN olist_order_payments AS p
ON o.order_id = p.order_id
GROUP BY order_status
ORDER BY order_value DESC;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 4- calculate to 10 selling product category
SELECT 
    product_category_name_english,
    count(DISTINCT order_id) AS order_count
FROM olist_products AS p
LEFT JOIN olist_order_items AS I
ON p.product_id = i.product_id
GROUP BY product_category_name_english
ORDER BY order_count DESC
LIMIT 10;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 5- calculate revenue by top 10 product category
SELECT 
    product_category_name_english,
    round(sum(price + freight_value)::numeric, 0) AS total_category_revenue
FROM olist_products AS p
LEFT JOIN olist_order_items AS I
ON p.product_id = i.product_id
GROUP BY product_category_name_english
ORDER BY total_category_revenue DESC
LIMIT 10;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------


