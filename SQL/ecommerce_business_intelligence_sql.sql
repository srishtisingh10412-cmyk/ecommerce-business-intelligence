-- ============================================================
-- PROJECT: E-COMMERCE BUSINESS INTELLIGENCE & CUSTOMER ANALYTICS
-- DATABASE: ecommerce_analytics
-- ============================================================

USE ecommerce_analytics;

-- ============================================================
-- PHASE 1: DATA VALIDATION
-- ============================================================

-- 1.1 Total records
SELECT COUNT(*) AS total_records
FROM sales;

-- 1.2 Missing values
SELECT
    SUM(invoice IS NULL) AS missing_invoices,
    SUM(stock_code IS NULL) AS missing_stock_codes,
    SUM(description IS NULL) AS missing_descriptions,
    SUM(customer_id IS NULL) AS missing_customers,
    SUM(price IS NULL) AS missing_prices,
    SUM(revenue IS NULL) AS missing_revenue
FROM sales;

-- 1.3 Transaction date range
SELECT
    MIN(invoice_date) AS first_transaction,
    MAX(invoice_date) AS last_transaction
FROM sales;

-- 1.4 Repeated invoice/product/time combinations
-- These are repeated combinations, not necessarily exact duplicate rows.
SELECT
    invoice, stock_code, invoice_date,
    COUNT(*) AS occurrences
FROM sales
GROUP BY invoice, stock_code, invoice_date
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;


-- ============================================================
-- PHASE 2: OVERALL BUSINESS PERFORMANCE
-- ============================================================

-- 2.1 Overall business KPIs
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT stock_code) AS unique_products,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice), 2) AS average_order_value
FROM sales;

-- 2.2 Monthly business performance
SELECT
    Year_and_Month,
    ROUND(SUM(revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity) AS units_sold
FROM sales
GROUP BY Year_and_Month
ORDER BY Year_and_Month;

-- 2.3 Top 10 revenue-generating months
SELECT
    Year_and_Month,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM sales
GROUP BY Year_and_Month
ORDER BY monthly_revenue DESC
LIMIT 10;


-- ============================================================
-- PHASE 3: PRODUCT ANALYSIS
-- ============================================================

-- 3.1 Top 15 products by revenue
SELECT
    stock_code, description,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT invoice) AS total_orders
FROM sales
GROUP BY stock_code, description
ORDER BY total_revenue DESC
LIMIT 15;

-- 3.2 Top 15 products by quantity
SELECT
    stock_code, description,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY stock_code, description
ORDER BY units_sold DESC
LIMIT 15;

-- 3.3 Most frequently ordered products
SELECT
    stock_code, description,
    COUNT(DISTINCT invoice) AS order_count,
    SUM(quantity) AS units_sold
FROM sales
GROUP BY stock_code, description
ORDER BY order_count DESC
LIMIT 15;


-- ============================================================
-- PHASE 4: CUSTOMER ANALYSIS
-- ============================================================

-- 4.1 Top 15 customers
SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS total_spending,
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice), 2) AS average_order_value
FROM sales
WHERE customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 15;

-- 4.2 Repeat vs one-time customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS customer_count
FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS order_count
    FROM sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
) AS customer_orders
GROUP BY customer_type;

-- 4.3 Customer spending distribution
SELECT
    CASE
        WHEN total_spending < 100 THEN 'Below £100'
        WHEN total_spending < 500 THEN '£100-£499'
        WHEN total_spending < 1000 THEN '£500-£999'
        WHEN total_spending < 5000 THEN '£1000-£4999'
        ELSE '£5000+'
    END AS spending_category,
    COUNT(*) AS customer_count
FROM (
    SELECT customer_id, SUM(revenue) AS total_spending
    FROM sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
) AS customer_data
GROUP BY spending_category
ORDER BY MIN(
    CASE spending_category
        WHEN 'Below £100' THEN 1
        WHEN '£100-£499' THEN 2
        WHEN '£500-£999' THEN 3
        WHEN '£1000-£4999' THEN 4
        ELSE 5
    END
);


-- ============================================================
-- PHASE 5: GEOGRAPHIC ANALYSIS
-- ============================================================

-- 5.1 Revenue by country
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS units_sold
FROM sales
GROUP BY country
ORDER BY total_revenue DESC;

-- 5.2 Top 10 countries by revenue
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;

-- 5.3 Average order value by country (minimum 10 orders)
SELECT
    country,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice), 2) AS average_order_value
FROM sales
GROUP BY country
HAVING COUNT(DISTINCT invoice) >= 10
ORDER BY average_order_value DESC;


-- ============================================================
-- PHASE 6: ADVANCED SQL ANALYSIS
-- ============================================================

-- 6.1 Monthly revenue ranking
SELECT
    Year_and_Month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    RANK() OVER (ORDER BY monthly_revenue DESC) AS revenue_rank
FROM (
    SELECT Year_and_Month, SUM(revenue) AS monthly_revenue
    FROM sales
    GROUP BY Year_and_Month
) AS monthly_data;

-- 6.2 Cumulative revenue
SELECT
    Year_and_Month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(SUM(monthly_revenue) OVER (ORDER BY Year_and_Month), 2)
        AS cumulative_revenue
FROM (
    SELECT Year_and_Month, SUM(revenue) AS monthly_revenue
    FROM sales
    GROUP BY Year_and_Month
) AS monthly_data;

-- 6.3 Month-over-month revenue growth
WITH monthly_data AS (
    SELECT Year_and_Month, SUM(revenue) AS revenue
    FROM sales
    GROUP BY Year_and_Month
),
growth_data AS (
    SELECT
        Year_and_Month,
        revenue,
        LAG(revenue) OVER (ORDER BY Year_and_Month) AS previous_revenue
    FROM monthly_data
)
SELECT
    Year_and_Month,
    ROUND(revenue, 2) AS current_revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_revenue) * 100 /
        NULLIF(previous_revenue, 0), 2
    ) AS growth_percentage
FROM growth_data
ORDER BY Year_and_Month;


-- ============================================================
-- PHASE 7: RETURNS & CANCELLATIONS
-- ============================================================

-- 7.1 Create returns and cancellations tables
CREATE TABLE IF NOT EXISTS returns (
    invoice VARCHAR(20),
    stock_code VARCHAR(30),
    description VARCHAR(255),
    quantity INT,
    invoice_date DATETIME,
    price DECIMAL(12,4),
    customer_id BIGINT,
    country VARCHAR(100),
    return_value DECIMAL(15,4)
);

CREATE TABLE IF NOT EXISTS cancellations (
    invoice VARCHAR(20),
    stock_code VARCHAR(30),
    description VARCHAR(255),
    quantity INT,
    invoice_date DATETIME,
    price DECIMAL(12,4),
    customer_id BIGINT,
    country VARCHAR(100),
    cancellation_value DECIMAL(15,4)
);

-- 7.2 Import returns CSV
-- Run this LOAD DATA statement only once. Change the path if needed.
LOAD DATA LOCAL INFILE
'C:/Users/Admin/Downloads/returns_sql.csv'
INTO TABLE returns
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    invoice, stock_code, description, quantity,
    invoice_date, price, @customer_id, country, return_value
)
SET customer_id = NULLIF(@customer_id, '');

-- 7.3 Import cancellations CSV
-- Run this LOAD DATA statement only once. Change the path if needed.
LOAD DATA LOCAL INFILE
'C:/Users/Admin/Downloads/cancellations_sql.csv'
INTO TABLE cancellations
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    invoice, stock_code, description, quantity,
    invoice_date, price, @customer_id, country, cancellation_value
)
SET customer_id = NULLIF(@customer_id, '');

-- 7.4 Overall returns
SELECT
    COUNT(*) AS return_records,
    COUNT(DISTINCT invoice) AS return_invoices,
    SUM(ABS(quantity)) AS units_returned,
    ROUND(SUM(return_value), 2) AS total_return_value
FROM returns;

-- 7.5 Top 10 returned products
SELECT
    stock_code, description,
    SUM(ABS(quantity)) AS units_returned,
    ROUND(SUM(return_value), 2) AS return_value
FROM returns
GROUP BY stock_code, description
ORDER BY units_returned DESC
LIMIT 10;

-- 7.6 Returns by country
SELECT
    country,
    COUNT(DISTINCT invoice) AS return_invoices,
    SUM(ABS(quantity)) AS units_returned,
    ROUND(SUM(return_value), 2) AS return_value
FROM returns
GROUP BY country
ORDER BY return_value DESC
LIMIT 10;

-- 7.7 Overall cancellations
SELECT
    COUNT(*) AS cancellation_records,
    COUNT(DISTINCT invoice) AS cancelled_invoices,
    SUM(ABS(quantity)) AS cancelled_units,
    ROUND(SUM(cancellation_value), 2) AS cancellation_value
FROM cancellations;

-- 7.8 Cancellations by month
SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS cancellation_month,
    COUNT(DISTINCT invoice) AS cancelled_invoices,
    ROUND(SUM(cancellation_value), 2) AS cancellation_value
FROM cancellations
GROUP BY cancellation_month
ORDER BY cancellation_month;

-- 7.9 Top 10 countries by cancellation value
SELECT
    country,
    COUNT(DISTINCT invoice) AS cancelled_invoices,
    ROUND(SUM(cancellation_value), 2) AS cancellation_value
FROM cancellations
GROUP BY country
ORDER BY cancellation_value DESC
LIMIT 10;


-- ============================================================
-- END OF SQL ANALYSIS
-- ============================================================
