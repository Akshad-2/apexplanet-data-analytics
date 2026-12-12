-- =====================================================
-- APEXPLANET TASK 2: SQL FOR DATA EXTRACTION
-- Database: SQLite
-- Table: superstore
-- Total records: 9977
-- =====================================================


-- SECTION 1: SQL FUNDAMENTALS

-- 1. SELECT
SELECT "Ship Mode", "Segment", Sales, Profit
FROM superstore
LIMIT 5;

-- 2. WHERE
SELECT *
FROM superstore
WHERE Region = 'West'
LIMIT 5;

-- 3. ORDER BY
SELECT Category, "Sub-Category", Sales
FROM superstore
ORDER BY Sales DESC
LIMIT 5;

-- 4. LIMIT
SELECT State, Sales, Profit
FROM superstore
LIMIT 10;

-- 5. GROUP BY
SELECT
    Category,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;

-- 6. HAVING
SELECT
    "Sub-Category",
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- SECTION 2: SQL JOIN

DROP TABLE IF EXISTS category_summary;

CREATE TABLE category_summary AS
SELECT
    Category,
    COUNT(*) AS total_records,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category;

SELECT
    s.Category,
    s."Sub-Category",
    s.Sales,
    s.Profit,
    c.total_sales AS category_total_sales
FROM superstore AS s
INNER JOIN category_summary AS c
    ON s.Category = c.Category
LIMIT 10;


-- SECTION 3: ADVANCED SQL

-- 1. SUBQUERY
SELECT
    Category,
    "Sub-Category",
    Sales,
    Profit
FROM superstore
WHERE Sales > (
    SELECT AVG(Sales)
    FROM superstore
)
ORDER BY Sales DESC
LIMIT 10;


-- 2. COMMON TABLE EXPRESSION (CTE)
WITH category_sales AS (
    SELECT
        Category,
        SUM(Sales) AS total_sales,
        SUM(Profit) AS total_profit
    FROM superstore
    GROUP BY Category
)
SELECT *
FROM category_sales
ORDER BY total_sales DESC;


-- 3. WINDOW FUNCTIONS
WITH subcategory_sales AS (
    SELECT
        Category,
        "Sub-Category",
        SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY Category, "Sub-Category"
)
SELECT
    Category,
    "Sub-Category",
    ROUND(total_sales, 2) AS total_sales,

    ROW_NUMBER() OVER (
        PARTITION BY Category
        ORDER BY total_sales DESC
    ) AS row_number,

    RANK() OVER (
        PARTITION BY Category
        ORDER BY total_sales DESC
    ) AS sales_rank,

    LAG(total_sales) OVER (
        PARTITION BY Category
        ORDER BY total_sales DESC
    ) AS previous_sales,

    LEAD(total_sales) OVER (
        PARTITION BY Category
        ORDER BY total_sales DESC
    ) AS next_sales

FROM subcategory_sales
ORDER BY Category, total_sales DESC;


-- 4. REUSABLE SQL VIEW
CREATE VIEW IF NOT EXISTS high_sales_records AS
SELECT
    Category,
    "Sub-Category",
    Sales,
    Profit
FROM superstore
WHERE Sales > 500;

SELECT *
FROM high_sales_records
LIMIT 10;


-- SECTION 4: TEN BUSINESS QUESTIONS

-- Q1. Overall business performance
SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity
FROM superstore;


-- Q2. Top 5 sub-categories by sales
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY "Sub-Category"
ORDER BY total_sales DESC
LIMIT 5;


-- Q3. Sales by product category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;


-- Q4. Sales by region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


-- Q5. Customer segment analysis
SELECT
    Segment,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Segment
ORDER BY total_sales DESC;


-- Q6. Top 10 states by sales
SELECT
    State,
    ROUND(SUM(Sales), 2) AS total_sales
FROM superstore
GROUP BY State
ORDER BY total_sales DESC
LIMIT 10;


-- Q7. Sales by shipping mode
SELECT
    "Ship Mode",
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;


-- Q8. Sub-categories with negative profit
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- Q9. Discount and average profit
SELECT
    Discount,
    COUNT(*) AS total_records,
    ROUND(AVG(Profit), 2) AS average_profit,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- Q10. Top 10 cities by sales
SELECT
    City,
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY City, State
ORDER BY total_sales DESC
LIMIT 10;
