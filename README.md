# Olist_Brazillian_E-Commerce_Analysis
## SUMMARY
This project is an end-to-end data analytics solution analyzing 100,000+ orders from the Olist Brazilian E-commerce dataset. The goal was to take raw, messy CSV data and transform it into actionable business insights regarding sales trends, logistics performance, customer retention, and seller efficiency.

The project covers the entire data lifecycle: Data Cleaning in PostgreSQL/Power Query ➔ Advanced SQL Analysis ➔ Interactive Power BI Dashboarding.

---------------------------------------------------------------------------------
## How to use it?
- 
- 
- 

---------------------------------------------------------------------------------
## Tech Stack & Skills Demonstrated
- **Database & Querying:** PostgreSQL (Advanced SQL, Data Cleaning, Referential Integrity)

- **Data Transformation:** Power Query (Power BI)

- **Data Modeling & Visualization:** Power BI & DAX

- **Key SQL Concepts Used:** CTEs (WITH), Window Functions (RANK), Conditional Aggregation (FILTER), Date Math (DATE_TRUNC), and JOIN optimization.
---------------------------------------------------------------------------------
## Key Business insights

### 1. The Customer Retention Challenge (The "One-Time Buyer" Problem)
*   **The Data:** On the "Overview" page, the Repeat vs One Time Buyer gauge shows a massive disparity: **96.10K One-Time Buyers** compared to only **3.00K Repeat Buyers**.
*   **The Business Insight:** The platform has a severe customer retention issue. While they are successfully acquiring new customers, they are failing to bring them back. Implementing loyalty programs, targeted email marketing for second purchases, or subscription models could drastically increase lifetime value (LTV) without the high cost of acquiring new users.

### 2. Credit Cards & Installments Drive the Economy
*   **The Data:** On the "Sales and Customers" page, **Credit Cards account for $12.6M** of the total $15.8M revenue. Furthermore, the "Full Payment vs Installment" visual shows that **Installments (103.89K)** are used twice as much as Full Payments (52.55K).
*   **The Business Insight:** Brazilian consumers heavily rely on credit and installment plans (parcelamento). To maximize conversion rates, the checkout process must continue to prioritize and offer flexible credit card installment options. Any disruption to credit card processing would devastate revenue.

### 3. Logistics Performance is Strong (But Still Room to Improve)
*   **The Data:** On the "Logistics and Sellers" page, **91.89% (88.65K)** of orders are delivered on time, while only **8.11% (7.83K)** are late. The average delivery time is **9 days, 7 hours**.
*   **The Business Insight:** The logistics network is generally reliable, maintaining a >90% on-time delivery rate. However, an average of 9+ days is relatively slow for e-commerce. Since we know late deliveries heavily impact review scores, focusing on regional fulfillment centers to reduce the average delivery time to under 7 days could significantly boost customer satisfaction.

### 4. High Volume Does Not Always Equal High Revenue
*   **The Data:** On the "Product and Orders" page, the top-selling category by *volume* is Bed Bath Table (9.4K orders). However, by *revenue*, **Health Beauty ($1.44M)** and **Watches Gifts ($1.31M)** lead the pack. 
*   **The Business Insight:** "Watches Gifts" doesn't even make the top 5 by order volume, but it generates the second-highest revenue. This indicates a high average order value (AOV) for that category. The marketing team should focus advertising spend on high-margin categories like Watches and Health/Beauty rather than just promoting high-volume, lower-margin items like Bed Bath.

### 5. Extreme Geographic Concentration in São Paulo
*   **The Data:** On the "Sales and Customers" page, the "Top 10 Cities by Customer Count" shows **São Paulo (15.5K)** has more than double the customers of the second-place city, Rio de Janeiro (6.9K). 
*   **The Business Insight:** The customer base is heavily concentrated in the Southeast region of Brazil. While this is great for localized logistics in São Paulo, there is a massive untapped market in the rest of the country. Future growth strategies should focus on targeted marketing and logistics partnerships in other major states to diversify the customer base and reduce geographic risk.