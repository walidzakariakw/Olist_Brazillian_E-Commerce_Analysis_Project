# Olist_Brazillian_E-Commerce_Analysis
## Summary
This project is an end-to-end data analytics solution analyzing 100,000+ orders from the Olist Brazilian E-commerce dataset. The goal was to take raw, messy CSV data and transform it into actionable business insights regarding sales trends, logistics performance, customer retention, and seller efficiency.

The project covers the entire data lifecycle: Data Cleaning in PostgreSQL/Power Query ➔ Advanced SQL Analysis ➔ Interactive Power BI Dashboarding.

![Olist_E-commerce_PowerBI_projrct](Assets/Olist_E-commerce_PowerBI_projrct.gif)
------------------------------------------------------------------------------------------------
## How to use it?
- Download Olist Brazilian Dataset from the [Kaggle link](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) or [Direct link](https://drive.google.com/file/d/1_FBQZFGraoSSE9kajraGi456AcJ7omxZ/view?usp=sharing).
- Import the data into PostgreSQL client or through pg_admin 4.
- Clone the repo or Download the Power BI project from the [link](https://github.com/walidzakariakw/Olist_Brazillian_E-Commerce_Analysis_Project/blob/main/Power%20BI%20Dashboard/).
- Change the Data source in Power BI "Data source settings" or the each file first step "Source" in Power Query.
------------------------------------------------------------------------------------------------
## For Dynamic Olist Brazilian cohort anaylsis
[Please check the link to get to dynamic cohort analysis for Olist Brazilian E-Commerce](https://github.com/walidzakariakw/Olist_Brazillian_E-Commerce_Analysis_Project)

------------------------------------------------------------------------------------------------
## Tech Stack & Skills Demonstrated
- **Database & Querying:** PostgreSQL (Advanced SQL, Data Cleaning, Referential Integrity)

- **Data Transformation:** Power Query (Power BI)

- **Data Modeling & Visualization:** Power BI & DAX

- **Key SQL Concepts Used:** CTEs (WITH), Window Functions (RANK), Conditional Aggregation (FILTER),(CASE), Date Math (DATE_TRUNC), and JOIN optimization.
------------------------------------------------------------------------------------------------
## Key Business insights

### 1. The Customer Retention Challenge (The "One-Time Buyer" Problem)
*   **The Data:** On the "Overview" page, the Repeat vs One Time Buyer gauge shows a massive disparity: **96.10K One-Time Buyers** compared to only **3.00K Repeat Buyers**.
*   **The Business Insight:** The platform has a severe customer retention issue. While they are successfully acquiring new customers, they are failing to bring them back. Implementing loyalty programs, targeted email marketing for second purchases, or subscription models could drastically increase lifetime value (LTV) without the high cost of acquiring new users.

### 2. Credit Cards & Installments Drive the Economy

* **The Data:** On the "Sales and Customers" page, Credit Cards account for $12.6M** of the total **$15.8M revenue. Furthermore, the payment behavior is almost evenly split: 51K orders were paid in installments, compared to 48K orders paid in full.

* **The Business Insight:** Brazilian consumers heavily rely on credit and installment plans (parcelamento). Because nearly half of all transactions use installments, offering flexible payment terms is not just a bonus—it is a core requirement for the business. To maintain high conversion rates, the checkout process must prioritize seamless credit card processing and offer flexible installment options. Any disruption to this system would put roughly half of the company's transaction volume at risk.

### 3. Logistics Performance is Strong (But Still Room to Improve)
*   **The Data:** On the "Logistics and Sellers" page, **91.89% (88.65K)** of orders are delivered on time, while only **8.11% (7.83K)** are late. The average delivery time is **9 days, 7 hours**.
*   **The Business Insight:** The logistics network is generally reliable, maintaining a >90% on-time delivery rate. However, an average of 9+ days is relatively slow for e-commerce. Since we know late deliveries heavily impact review scores, focusing on regional fulfillment centers to reduce the average delivery time to under 7 days could significantly boost customer satisfaction.

### 4. High Volume Does Not Always Equal High Revenue
*   **The Data:** On the "Product and Orders" page, the top-selling category by *volume* is Bed Bath Table (9.4K orders). However, by *revenue*, **Health Beauty ($1.44M)** and **Watches Gifts ($1.31M)** lead the pack. 
*   **The Business Insight:** "Watches Gifts" doesn't even make the top 5 by order volume, but it generates the second-highest revenue. This indicates a high average order value (AOV) for that category. The marketing team should focus advertising spend on high-margin categories like Watches and Health/Beauty rather than just promoting high-volume, lower-margin items like Bed Bath.

### 5. Extreme Geographic Concentration in São Paulo
*   **The Data:** On the "Sales and Customers" page, the "Top 10 Cities by Customer Count" shows **São Paulo (15.5K)** has more than double the customers of the second-place city, Rio de Janeiro (6.9K). 
*   **The Business Insight:** The customer base is heavily concentrated in the Southeast region of Brazil. While this is great for localized logistics in São Paulo, there is a massive untapped market in the rest of the country. Future growth strategies should focus on targeted marketing and logistics partnerships in other major states to diversify the customer base and reduce geographic risk.
------------------------------------------------------------------------------------------------
## Creating Data Tables, Fetching The Data And Setting User Ownership

The provided SQL script creates the foundational schema for the Olist database, this script models the data into a proper relational database to ensure data integrity and optimize query performance.
The database schema is fully optimized into a Star Schema. I established strict referential integrity by linking child tables (like order_items and payments) to the central orders and customers tables using Foreign Keys. To prevent duplicate records, I assigned Primary Keys to all dimension tables and utilized a Composite Primary Key (order_id, order_item_id) in the transactional table.
### Olist Data Star Schema
![Olist_database_star_schema](Assets/star_schema.png)

<details>
    <summary><b>Click to view the SQL Code For Creating Data Tables</b></summary>

```sql    
CREATE TABLE public.olist_customers ( 
    customer_id VARCHAR(255) PRIMARY KEY,
    customer_unique_id VARCHAR(255),
    customer_zip_code_prefix NUMERIC,
    customer_city VARCHAR(255),
    customer_state VARCHAR(255)
);


CREATE TABLE public.olist_orders ( 
    order_id VARCHAR(255) PRIMARY KEY,
    customer_id VARCHAR(255) REFERENCES public.olist_customers(customer_id),
    order_status VARCHAR(255),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);


CREATE TABLE public.olist_sellers ( 
    seller_id VARCHAR(255) PRIMARY KEY,
    seller_zip_code_prefix NUMERIC,
    seller_city VARCHAR(255),
    seller_state VARCHAR(255)
);


CREATE TABLE public.product_category_name_translation ( 
    product_category_name VARCHAR(255) PRIMARY KEY,
    product_category_name_english VARCHAR(255)
);


CREATE TABLE public.olist_products ( 
    product_id VARCHAR(255) PRIMARY KEY,
    product_category_name VARCHAR(255) REFERENCES public.product_category_name_translation(product_category_name),
    product_name_lenght NUMERIC,
    product_description_lenght NUMERIC,
    product_photos_qty NUMERIC,
    product_weight_g NUMERIC,
    product_length_cm NUMERIC,
    product_height_cm NUMERIC,
    product_width_cm NUMERIC
);


CREATE TABLE public.olist_order_reviews ( 
    review_id VARCHAR(255) PRIMARY KEY,
    order_id VARCHAR(255) REFERENCES public.olist_orders(order_id),
    review_score NUMERIC,
    review_comment_title VARCHAR(255),
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);


CREATE TABLE public.olist_order_items ( 
    order_id VARCHAR(255),
    order_item_id NUMERIC,
    product_id VARCHAR(255) REFERENCES public.olist_products(product_id),
    seller_id VARCHAR(255) REFERENCES public.olist_sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC,
    freight_value NUMERIC,

-- THIS IS A COMPOSITE PRIMARY KEY
    PRIMARY KEY (order_id, order_item_id)
);


CREATE TABLE public.olist_order_payments ( 
    order_id VARCHAR(255) REFERENCES public.olist_orders(order_id),
    payment_sequential NUMERIC,
    payment_type VARCHAR(255),
    payment_installments NUMERIC,
    payment_value NUMERIC
);


CREATE TABLE public.olist_geolocation ( 
    geolocation_zip_code_prefix NUMERIC,
    geolocation_lat VARCHAR(255),
    geolocation_lng NUMERIC,
    geolocation_city VARCHAR(255),
    geolocation_state VARCHAR(255)
);
```
</details>

------------------------------------------------------------------------------------------------
This script uses the high-performance COPY command to bulk load the raw CSV files into the PostgreSQL database. It explicitly defines the format, delimiters, and UTF-8 encoding to ensure accurate data parsing and prevent character errors.
<details>
    <summary><b>Click to view the SQL Code For Fetching The Data</b></summary>

```sql
-- Importing data into tables from CSV files
-- Note: Update the file path to match your local directory structure

copy public.olist_customers
From 'D:\Developer\SQL VS\olist data\olist_customers_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_sellers
From 'D:\Developer\SQL VS\olist data\olist_sellers_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.product_category_name_translation
From 'D:\Developer\SQL VS\olist data\product_category_name_translation.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_products
From 'D:\Developer\SQL VS\olist data\olist_products_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_orders
From 'D:\Developer\SQL VS\olist data\olist_orders_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_order_reviews
From 'D:\Developer\SQL VS\olist data\olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_order_items
From 'D:\Developer\SQL VS\olist data\olist_order_items_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_order_payments
From 'D:\Developer\SQL VS\olist data\olist_order_payments_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');

copy public.olist_geolocation
From 'D:\Developer\SQL VS\olist data\olist_geolocation_dataset.csv'
WITH (FORMAT csv, HEADER true, QUOTE '"', ESCAPE '"');
```
</details>

------------------------------------------------------------------------------------------------
Verifying data integrity by confirming that all table constraints (Primary and Foreign Keys) were successfully created.
<details>
    <summary><b>Click to view the SQL Code For Checking Constraints Creation</b></summary>

```sql
-- Checking keys constraints in tables to verify that all constraints are correct
SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_customers'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_order_items'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_order_payments'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_order_reviews'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_orders'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_products'::regclass;

SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'olist_sellers'::regclass;
```
</details>

------------------------------------------------------------------------------------------------
Assigns administrative ownership of the tables to the postgres user to ensure proper access control and security.
<details>
    <summary><b>Click to view the SQL Code For Setting User Ownership</b></summary>

```sql
-- Set ownership of the tables to the postgres user
ALTER TABLE olist_customers OWNER TO Postgres;
ALTER TABLE olist_geolocation OWNER TO Postgres;
ALTER TABLE olist_order_items OWNER TO Postgres;
ALTER TABLE olist_order_payments OWNER TO Postgres;
ALTER TABLE olist_order_reviews OWNER TO Postgres;
ALTER TABLE olist_orders OWNER TO Postgres;
ALTER TABLE olist_products OWNER TO Postgres;
ALTER TABLE olist_sellers OWNER TO Postgres;
ALTER TABLE product_category_name_translation OWNER TO Postgres;
```
</details>

------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
# Data Queries And Insights
## Sales and customers

### 1- Calculates descriptive statistics max, min, median, stddev and total revenue by orders value
This SQL query provides a descriptive statistical summary of total order item revenue (calculated as price + freight_value). 
It utilizes standard aggregate functions to calculate the total sum, average, minimum, maximum, and population standard deviation (stddev_pop) to understand price variance. Crucially, it leverages the advanced percentile_cont(0.5) function to calculate the median price. Using the median alongside the average is a best practice in e-commerce analysis, as it provides a more accurate representation of typical customer spending without being skewed by extreme price outliers.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates Total revenue, average order price, median order price, max and min order price, standard deviation 
SELECT 
    round(sum(price + freight_value)) as Total_Revenue,
    round(avg(price + freight_value)) as Average_price,
    percentile_cont(0.5) within GROUP (order by price + freight_value) AS median_price,
    round(max(price + freight_value)) AS max_price,
    round(min(price + freight_value)) AS min_price,
    round(stddev_pop(price + freight_value)) AS standard_deviation
FROM olist_order_items;
```
</details>

![SQL_descriptive_statistics](Assets/Sales_and_customer/1-SQL_descriptive_statistics.png)

![BI_descriptive_statistics](Assets/Sales_and_customer/1-BI_descriptive_statistics.jpg)
------------------------------------------------------------------------------------------------
### 2- Calculates monthly revenue trends ordered by total monthly revenue
Aggregates monthly revenue trends, utilizing the FILTER function to dynamically separate total revenue from active revenue and lost revenue by month.

**Active revenue:**
- Invoiced, Approved, Processing, Created, Shipped, Delivered

**Lost revenue:**
- Canceled, Unavailable

<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates monthly revenue trends ordered by total monthly revenue DESC -- using CTEs and FILTER function and multiple JOIN 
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
    SUM(payment_value) FILTER (WHERE order_status IN ('Canceled', 'Unavailable')) AS Monthly_losses
FROM monthly_revenues AS m
INNER JOIN olist_order_payments AS p
ON m.order_id = p.order_id
GROUP BY monthly_date
ORDER BY Total_monthly_revenue DESC
;
```
</details>

![SQL_monthly_revenue](Assets/Sales_and_customer/2-SQL_monthly_revenue.jpg)

![BI_monthly_revenue](Assets/Sales_and_customer/2-BI_monthly_revenue.png)
------------------------------------------------------------------------------------------------
### 3- Calculates top 10 cities by customer count and revenue
This query performs a geographic analysis to find the highest-performing markets. By joining the orders, customers, and payments tables, it aggregates total revenue and unique order counts by city. A critical technical detail is the use of COUNT(DISTINCT o.order_id) rather than a standard count, which ensures accurate order volumes despite the 'row explosion' that occurs when joining one-to-many payment records.

<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates top 10 cities by customer count and revenue -- using JOIN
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
```
</details>

![SQL_top_10_cities_by_customer_count_and_revenue](Assets/Sales_and_customer/3-SQL_top_10_cities_by_customer_count_and_revenue.png)

![BI_top_10_cities_by_customer_count_and_revenue](Assets/Sales_and_customer/3-BI_top_10_cities_by_customer_count_and_revenue.png)
------------------------------------------------------------------------------------------------
### 4- Calculates total revenue and order volume by payment method using (order items table)
Calculates the total revenue and unique order count for each payment method. It utilizes a CTE to pre-aggregate the item and freight prices by order before joining to the payments table, preventing the 'row explosion' that occurs when joining one-to-many tables.

<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates total revenue and order volume by payment method -- using CTEs and JOIN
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
```
</details>

![SQL_total_revenue_by_payment_method.png](Assets/Sales_and_customer/4-SQL_total_revenue_by_payment_method.png)

![BI_total_revenue_by_payment_method](Assets/Sales_and_customer/4-BI_total_revenue_by_payment_method.png)
------------------------------------------------------------------------------------------------
### 5- Calculates total revenue and order volume by payment method using (order payment table)
Calculates the total order count and actual cash collected (revenue) for each payment method. 
Unlike previous queries, this utilizes the payment_value column directly from the payments table, 
which is the most accurate source for net revenue as it automatically accounts for split payments, vouchers, and credit card interest.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql   
-- calculates total revenue by payment method and payment value
SELECT 
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    round(SUM(payment_value)::numeric,0) AS total_revenue
FROM olist_order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;

/* using query 5 is better because it calculates the actual cash collected (Net Revenue) by customer and not relaying on (items price and freight value) 
as payment value includes all payment types like discounts, vouchers and credit card interest */
```
</details>

------------------------------------------------------------------------------------------------
### 6- Calculates top 10 customers by order count and total payment
Identifies the top 10 highest-value customers based on order volume and total spending. It uses multiple INNER JOINs to connect the customer, order, and payment tables, grouping by customer_unique_id to track the actual individual across multiple purchases.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql   
-- calculates top 10 customers by order count and total payment -- using multiple JOIN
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
```
</details>

![SQL_top_10_customers-by_order_count_and_total_payment](Assets/Sales_and_customer/6-SQL_top_10_customers-by_order_count_and_total_payment.png)

![BI_top_10_customers-by_order_count_and_total_payment](Assets/Sales_and_customer/6-BI_top_10_customers-by_order_count_and_total_payment.png)
------------------------------------------------------------------------------------------------
### 7- Calculates difference between (repeat customers vs one time buyer) order count using FILTER function
Calculates the overall customer retention rate by comparing one-time buyers to repeat customers. It uses a CTE to count the number of orders per unique customer, then applies PostgreSQL's FILTER function to categorize them into distinct groups in a single pass.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql   
-- calculates difference between (repeat customers vs one time buyer) order count -- using FILTER function and using CTEs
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
```
</details>


![SQL_difference_between_(repeat_customers_vs_one_time_buyer)](Assets/Sales_and_customer/7-SQL_difference_between_(repeat_customers_vs_one_time_buyer).png)

![BI_difference_between_(repeat_customers_vs_one_time_buyer)](Assets/Sales_and_customer/7-BI_difference_between_(repeat_customers_vs_one_time_buyer).png)
------------------------------------------------------------------------------------------------
### 8- Calculates difference between (repeat customers vs one time buyer) order count using CASE function
Calculates the overall customer retention rate by comparing one-time buyers to repeat customers. It uses a CTE to count the number of orders per unique customer, then applies PostgreSQL's CASE function to categorize them into distinct groups in a single pass.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates difference between (repeat customers vs one time buyer) order count -- using CASE function and using CTEs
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
```
</details>

------------------------------------------------------------------------------------------------
### 9- Calculates difference between (full payment vs installment) order count
This query calculates the total number of orders and compares how many used a single payment versus split/installment payments. It uses a subquery to first count the payment records per order, then applies PostgreSQL's FILTER function to categorize them in a single pass.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- Calculates difference between (full payment vs installment) order count -- using FILTER function and using subquery
SELECT
    count(*) AS total_orders,
    count(*) filter (where installments_count = 1) AS full_payment,
    count(*) filter (where installments_count > 1) AS installment
FROM (
    SELECT
        order_id,
        MAX(payment_installments) AS installments_count
    FROM olist_order_payments
    group by order_id
) AS order_stats;
```
</details>


![SQL_full_payment_vs_installment)](Assets/Sales_and_customer/9-SQL_full_payment_vs_installment.png)

![BI_full_payment_vs_installment)](Assets/Sales_and_customer/9-BI_full_payment_vs_installment.png)
------------------------------------------------------------------------------------------------
## Product and orders

### 1- Calculates total orders count and average of (approve time, carry time, delivery time)
Calculates the total order count alongside the average time spent in each stage of the fulfillment process (Approval, Carrier Handoff, and Final Delivery). It uses JUSTIFY_HOURS and TO_CHAR to format the raw time intervals into a highly readable 'Days, Hours, Minutes' format.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates total orders count and average of (approve time, carry time, delivery time)
SELECT
    COUNT(*) AS ORDER_COUNT,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_approved_at - order_purchase_timestamp)), 'DD"d" HH24"h" MI"m"') AS avg_approve_time,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_delivered_carrier_date - order_approved_at)), 'DD"d" HH24"h" MI"m"') AS avg_carry_time,
    TO_CHAR(JUSTIFY_HOURS(AVG(order_delivered_customer_date - order_delivered_carrier_date)), 'DD"d" HH24"h" MI"m"') AS avg_delivery_time
FROM olist_orders;
```
</details>

![SQL_AVG_orders_times](Assets/product_and_orders/1-SQL_AVG_orders_times.png)

![BI_AVG_orders_times)](Assets/product_and_orders/1-BI_AVG_orders_times.png)
------------------------------------------------------------------------------------------------
### 2- Calculates difference between (approved orders vs declined orders) by order count and total revenue
Compares successful (approved) versus failed (canceled/unavailable) orders by calculating both the unique order count and the total revenue for each category. It uses INNER JOIN to connect orders with payments, and PostgreSQL's FILTER function to pivot the results side-by-side.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- Calculates difference between (approved orders vs declined orders) by order count and total revenue -- using JOIN and FILTER functions
SELECT
    count(DISTINCT o.order_id) FILTER (where order_status not in ('Canceled', 'Unavailable')) AS approved_orders_count,
    sum(payment_value) FILTER (where order_status not in ('Canceled', 'Unavailable')) AS approved_orders_value,
    count(DISTINCT o.order_id) FILTER (where order_status in ('Canceled', 'Unavailable')) AS declined_orders_count,
    sum(payment_value) FILTER (where order_status in ('Canceled', 'Unavailable')) AS declined_orders_value
FROM olist_orders AS o
INNER JOIN olist_order_payments AS p
ON o.order_id = p.order_id;
```
</details>

![SQL_approved_vs_canceled](Assets/product_and_orders/2-SQL_approved_vs_canceled.png)

![BI_approved_vs_canceled](Assets/product_and_orders/2-BI_approved_vs_canceled.png)
------------------------------------------------------------------------------------------------
### 3- Calculates order count and total revenue by order status
Calculates the total order volume and revenue for each order status category (e.g., Delivered, Shipped, Canceled). It joins the orders and payments tables and uses COUNT(DISTINCT) to accurately count unique orders without duplicating them based on multiple payment records.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates order count and total revenue by order status
SELECT 
    order_status,
    count(DISTINCT o.order_id) AS order_count,
    sum(payment_value) AS order_value 
FROM olist_orders AS o
INNER JOIN olist_order_payments AS p
ON o.order_id = p.order_id
GROUP BY order_status
ORDER BY order_value DESC;
```
</details>

![SQL_orders_count_by_order_status](Assets/product_and_orders/3-SQL_orders_count_by_order_status.png)

![BI_orders_count_by_order_status](Assets/product_and_orders/3-BI_orders_count_by_order_status.png)
------------------------------------------------------------------------------------------------
### 4- Calculate top 10 selling product category
Identifies the top 10 best-selling product categories based on the number of unique orders. It joins the products and order items tables, groups the results by the English category name, and orders them from highest to lowest demand.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculate to 10 selling product category
SELECT 
    product_category_name_english,
    count(DISTINCT order_id) AS order_count
FROM olist_products AS p
LEFT JOIN olist_order_items AS I
ON p.product_id = i.product_id
GROUP BY product_category_name_english
ORDER BY order_count DESC
LIMIT 10;
``` 
</details>

![SQL_top_10_selling_product_category](Assets/product_and_orders/4-SQL_top_10_selling_product_category.png)

![BI_top_10_selling_product_category](Assets/product_and_orders/4-BI_top_10_selling_product_category.png)
------------------------------------------------------------------------------------------------
### 5- Calculate revenue by top 10 product category
Identifies the top 10 product categories by total revenue. It joins the product and order item tables, calculates the sum of the item price and freight value, and ranks the categories from highest to lowest gross revenue.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculate revenue by top 10 product category
SELECT 
    product_category_name_english,
    round(sum(price + freight_value)::numeric, 0) AS total_category_revenue
FROM olist_products AS p
LEFT JOIN olist_order_items AS I
ON p.product_id = i.product_id
GROUP BY product_category_name_english
ORDER BY total_category_revenue DESC
LIMIT 10;
``` 
</details>

![SQL_revenue_b_top_10_product_category](Assets/product_and_orders/5-SQL_revenue_b_top_10_product_category.png)

![BI_revenue_b_top_10_product_category](Assets/product_and_orders/5-BI_revenue_b_top_10_product_category.png)
------------------------------------------------------------------------------------------------
## Logistics and sellers

### 1- Calculates late Delivery Impact on Review Scores
Analyzes the impact of logistics on customer satisfaction by comparing average review scores for 'On-Time' versus 'Late' deliveries. It uses a CASE statement to categorize the delivery status and calculates the average score for each group.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates late Delivery Impact on Review Scores -- using CASE, WHERE, JOIN functions 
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
``` 
</details>

![SQL_late_Delivery_Impact_on_Review_Scores](Assets/logistics_and_sellers/1-SQL_late_Delivery_Impact_on_Review_Scores.png)

![BI_late_Delivery_Impact_on_Review_Scores](Assets/logistics_and_sellers/1-BI_late_Delivery_Impact_on_Review_Scores.png)
------------------------------------------------------------------------------------------------
### 2- Calculates top 10 late order delivery time with review comment
Extracts the 10 lowest-rated reviews for delivered orders. It joins the orders and reviews tables and uses a CASE statement to label the delivery status, allowing for an analysis of the most negative customer feedback.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates top 10 late order delivery time with review comment -- using CASE function and JOIN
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
``` 
</details>

![SQL_top_10_late_order_delivery_time_with_review_comment](Assets/logistics_and_sellers/2-SQL_top_10_late_order_delivery_time_with_review_comment.png)
------------------------------------------------------------------------------------------------
### 3- Calculates top 10 seller revenue
Identifies the top 10 highest-performing sellers based on total gross revenue (item price + freight). It joins the sellers and order items tables, calculating both unique order volume and total revenue for each seller, and orders them from highest to lowest.
<details>
    <summary><b>Click to view the SQL Code</b></summary>

```sql
-- calculates top 10 seller revenue -- using JOIN function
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
``` 
</details>

![SQL_top_10_sellers](Assets/logistics_and_sellers/3-SQL_top_10_sellers.png)

![BI_top_10_sellers](Assets/logistics_and_sellers/3-BI_top_10_sellers.png)
------------------------------------------------------------------------------------------------