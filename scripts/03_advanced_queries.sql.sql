-- ==========================================
-- Book Store SQL Analytics Project
-- Advanced SQL Queries
-- ==========================================

-- 1. Retrieve the total number of books sold for each genre

SELECT
    b.genre,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_books_sold DESC;



-- 2. Find the average price of books in the Fantasy genre

SELECT
    ROUND(AVG(price), 2) AS average_price
FROM books
WHERE genre = 'Fantasy';



-- 3. List customers who have placed at least 2 orders

SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name
HAVING COUNT(o.order_id) >= 2
ORDER BY total_orders DESC;



-- 4. Find the most frequently ordered book

SELECT
    b.title,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.title
ORDER BY total_books_sold DESC
LIMIT 1;



-- 5. Show the top 3 most expensive Fantasy books

SELECT
    title,
    price
FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;



-- 6. Retrieve the total quantity of books sold by each author

SELECT
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC;



-- 7. List customers who spent more than $30 along with their city

SELECT
    c.city,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name,
    c.city
HAVING SUM(o.total_amount) > 30
ORDER BY total_spent DESC;



-- 8. Find the customer who spent the most

SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name
ORDER BY total_spent DESC
LIMIT 1;



-- 9. Calculate remaining stock for each book after sales

SELECT
    b.book_id,
    b.title,
    b.stock AS initial_stock,
    COALESCE(SUM(o.quantity), 0) AS books_sold,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_stock
FROM books b
LEFT JOIN orders o
    ON b.book_id = o.book_id
GROUP BY
    b.book_id,
    b.title,
    b.stock
ORDER BY remaining_stock ASC;