
USE online_retail_db;

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(o.order_total) AS total_spending
FROM Customer c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(o.order_total) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(order_total) AS customer_total
        FROM Orders
        GROUP BY customer_id
    ) AS customer_spending
);


SELECT
    p.product_id,
    p.product_name,
    p.price
FROM Product p
WHERE NOT EXISTS (
    SELECT 1
    FROM Order_Item oi
    WHERE oi.product_id = p.product_id
);


SELECT
    c.category_id,
    c.category_name,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.subtotal) AS total_sales
FROM Category c
INNER JOIN Product p
    ON c.category_id = p.category_id
INNER JOIN Order_Item oi
    ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_sales DESC;

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(o.order_total) AS total_spending,
    RANK() OVER (ORDER BY SUM(o.order_total) DESC) AS spending_rank
FROM Customer c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    DENSE_RANK() OVER (ORDER BY SUM(oi.quantity) DESC) AS sales_rank
FROM Product p
INNER JOIN Order_Item oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;