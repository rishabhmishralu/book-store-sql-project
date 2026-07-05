-- =====================================================
-- BOOK STORE SQL PROJECT
-- Business Questions
-- =====================================================

-- 1. Which are the Top 5 Best Selling Books?

SELECT
    b.book_id,
    b.title,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY total_books_sold DESC
LIMIT 5;


-- =====================================================
-- 2. Which author generated the highest revenue?
-- =====================================================

SELECT
    b.author,
    SUM(o.total_amount) AS total_revenue
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_revenue DESC
LIMIT 1;


-- =====================================================
-- 3. What is the Monthly Sales Trend?
-- =====================================================

SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(total_amount) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;


-- =====================================================
-- 4. Which city generated the highest revenue?
-- =====================================================

SELECT
    c.city,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 1;


-- =====================================================
-- 5. Who are the Top 10 Customers by Spending?
-- =====================================================

SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- =====================================================
-- 6. Which Genre generated the Highest Revenue?
-- =====================================================

SELECT
    b.genre,
    SUM(o.total_amount) AS total_revenue
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_revenue DESC
LIMIT 1;


-- =====================================================
-- 7. Average Order Value
-- =====================================================

SELECT
    ROUND(AVG(total_amount),2) AS average_order_value
FROM orders;


-- =====================================================
-- 8. Revenue by Published Year
-- =====================================================

SELECT
    b.published_year,
    SUM(o.total_amount) AS total_revenue
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.published_year
ORDER BY b.published_year;


-- =====================================================
-- 9. Books that Never Sold
-- =====================================================

SELECT
    b.*
FROM books b
LEFT JOIN orders o
ON b.book_id = o.book_id
WHERE o.book_id IS NULL;


-- =====================================================
-- 10. Running Total Revenue
-- =====================================================

SELECT
    order_date,
    total_amount,
    SUM(total_amount)
    OVER(ORDER BY order_date) AS running_total_revenue
FROM orders;


-- =====================================================
-- 11. Rank Customers based on Spending
-- =====================================================

WITH customer_spending AS
(
    SELECT
        c.customer_id,
        c.name,
        SUM(o.total_amount) AS total_spending
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.name
)

SELECT
    *,
    RANK() OVER(ORDER BY total_spending DESC) AS customer_rank
FROM customer_spending;


-- =====================================================
-- 12. Year-wise Sales Growth (%)
-- =====================================================

WITH yearly_sales AS
(
    SELECT
        b.published_year,
        SUM(o.total_amount) AS total_sales
    FROM books b
    JOIN orders o
    ON b.book_id = o.book_id
    GROUP BY b.published_year
)

SELECT
    published_year,
    total_sales,
    LAG(total_sales)
        OVER(ORDER BY published_year) AS previous_year_sales,

    ROUND(
        (
            (total_sales -
            LAG(total_sales)
            OVER(ORDER BY published_year))
            /
            LAG(total_sales)
            OVER(ORDER BY published_year)
        ) * 100
    ,2) AS growth_percentage

FROM yearly_sales
ORDER BY published_year,