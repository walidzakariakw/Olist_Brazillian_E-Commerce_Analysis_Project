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


-----------------------------------------------------------------------------------------------------------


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

-----------------------------------------------------------------------------------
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

---------------------------------------------------------------------

ALTER TABLE olist_customers OWNER TO Postgres;

ALTER TABLE olist_geolocation OWNER TO Postgres;

ALTER TABLE olist_order_items OWNER TO Postgres;

ALTER TABLE olist_order_payments OWNER TO Postgres;

ALTER TABLE olist_order_reviews OWNER TO Postgres;

ALTER TABLE olist_orders OWNER TO Postgres;

ALTER TABLE olist_products OWNER TO Postgres;

ALTER TABLE olist_sellers OWNER TO Postgres;

ALTER TABLE product_category_name_translation OWNER TO Postgres;





