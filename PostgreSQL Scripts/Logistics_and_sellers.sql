
-- 1- calculates late Delivery Impact on Review Scores -- using CASE, WHERE, JOIN functions 
SELECT 
    CASE
     when order_delivered_customer_date <= order_estimated_delivery_date then 'On time'
     ELSE 'Late'
    END AS Delivery_status,
    count(R.review_score),
    avg(R.review_score) AS average_score
FROM olist_orders AS O
LEFT JOIN olist_order_reviews AS R
ON O.order_id = R.order_id
WHERE order_status = 'Delivered'
GROUP BY 1;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 2- calculates top 10 late order delivery time with review comment -- using CASE function and JOIN
SELECT 
    o.order_id,
    CASE
     when order_delivered_customer_date <= order_estimated_delivery_date then 'On time'
     ELSE 'Late'
    END AS Delivery_status,
    r.review_score,
    r.review_comment_message
FROM olist_orders AS O
LEFT JOIN olist_order_reviews AS R
ON O.order_id = R.order_id
WHERE order_status = 'Delivered'
ORDER BY r.review_score ASC
limit 10;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- 3- calculates top 10 seller revenue -- using JOIN function
SELECT 
    s.seller_id,
    seller_city,
    count(DISTINCT oi.order_id) AS order_count,
    round(SUM(price + freight_value)::numeric,0) AS total_revenue
From olist_sellers AS s
INNER JOIN olist_order_items AS oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 10;

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------