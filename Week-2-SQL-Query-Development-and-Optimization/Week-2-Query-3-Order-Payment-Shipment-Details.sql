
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
