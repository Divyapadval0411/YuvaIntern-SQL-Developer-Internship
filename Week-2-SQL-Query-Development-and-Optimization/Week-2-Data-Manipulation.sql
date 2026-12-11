-- INSERT a new product

INSERT INTO Product
(category_id, product_name, description, SKU, price, stock_quantity, product_status)
VALUES
(1, 'Wireless Mouse', 'Ergonomic wireless mouse', 'SKU-WM-016', 599.00, 50, 'Active');

-- UPDATE product price

UPDATE Product
SET price = 649.00
WHERE SKU = 'SKU-WM-016';

-- DELETE the test product

DELETE FROM Product
WHERE SKU = 'SKU-WM-016';