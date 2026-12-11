USE online_retail_db;

SHOW INDEX FROM Orders;

SHOW INDEX FROM Product;


USE online_retail_db;

EXPLAIN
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

SHOW INDEX FROM Order_Item;

EXPLAIN
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_total) AS total_order_value
FROM Customer c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_order_value DESC;


EXPLAIN
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_total,
    p.payment_method,
    p.payment_status,
    s.courier_name,
    s.tracking_number,
    s.shipment_status
FROM Orders o
INNER JOIN Customer c
    ON o.customer_id = c.customer_id
LEFT JOIN Payment p
    ON o.order_id = p.order_id
LEFT JOIN Shipment s
    ON o.order_id = s.order_id
ORDER BY o.order_id;

-- before optimization



EXPLAIN
SELECT
    order_id,
    order_date,
    order_status,
    order_total
FROM Orders
WHERE order_status = 'Delivered'
AND YEAR(order_date) = 2025;

-- after optimization 

EXPLAIN
SELECT
    order_id,
    order_date,
    order_status,
    order_total
FROM Orders
WHERE order_status = 'Delivered'
AND order_date >= '2025-01-01'
AND order_date < '2026-01-01';