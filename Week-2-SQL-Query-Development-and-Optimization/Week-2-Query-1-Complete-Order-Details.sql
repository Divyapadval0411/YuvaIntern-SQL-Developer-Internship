
USE online_retail_db;

SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal,
    o.order_status
FROM Orders o
INNER JOIN Customer c
    ON o.customer_id = c.customer_id
INNER JOIN Order_Item oi
    ON o.order_id = oi.order_id
INNER JOIN Product p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;
