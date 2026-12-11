
USE online_retail_db;

-- =========================================
-- 1. CUSTOMER (10 records)
-- =========================================

INSERT INTO Customer
(first_name, last_name, email, phone, password_hash,
 registration_date, account_status)
VALUES
('Aarav','Sharma','aarav@example.com','9876500001','demo_hash_01','2025-01-10','Active'),
('Diya','Patel','diya@example.com','9876500002','demo_hash_02','2025-02-15','Active'),
('Rohan','Verma','rohan@example.com','9876500003','demo_hash_03','2025-03-20','Active'),
('Ananya','Shah','ananya@example.com','9876500004','demo_hash_04','2025-04-05','Active'),
('Vivaan','Mehta','vivaan@example.com','9876500005','demo_hash_05','2025-05-12','Active'),
('Isha','Kumar','isha@example.com','9876500006','demo_hash_06','2025-06-18','Active'),
('Arjun','Desai','arjun@example.com','9876500007','demo_hash_07','2025-07-22','Inactive'),
('Sara','Joshi','sara@example.com','9876500008','demo_hash_08','2025-08-09','Active'),
('Kabir','Singh','kabir@example.com','9876500009','demo_hash_09','2025-09-14','Active'),
('Meera','Rao','meera@example.com','9876500010','demo_hash_10','2025-10-01','Active');


-- =========================================
-- 2. CUSTOMER ADDRESS (10 records)
-- =========================================

INSERT INTO Customer_Address
(customer_id, address_line, city, state, postal_code,
 country, address_type, is_default)
VALUES
(1,'12 MG Road','Mumbai','Maharashtra','400001','India','Home',TRUE),
(2,'24 Park Street','Pune','Maharashtra','411001','India','Home',TRUE),
(3,'18 Lake View','Delhi','Delhi','110001','India','Home',TRUE),
(4,'45 Green Avenue','Ahmedabad','Gujarat','380001','India','Home',TRUE),
(5,'32 Hill Road','Bengaluru','Karnataka','560001','India','Home',TRUE),
(6,'15 River Street','Hyderabad','Telangana','500001','India','Home',TRUE),
(7,'27 Station Road','Jaipur','Rajasthan','302001','India','Home',TRUE),
(8,'9 Garden Lane','Nagpur','Maharashtra','440001','India','Home',TRUE),
(9,'63 Market Road','Chennai','Tamil Nadu','600001','India','Home',TRUE),
(10,'7 Palace Road','Kochi','Kerala','682001','India','Home',TRUE);


-- =========================================
-- 3. CATEGORY (5 records)
-- =========================================

INSERT INTO Category (category_name, description)
VALUES
('Electronics','Electronic devices and accessories'),
('Clothing','Men and women clothing'),
('Books','Educational and general books'),
('Home Appliances','Products for household use'),
('Sports','Sports and fitness products');


-- =========================================
-- 4. PRODUCT (15 records)
-- =========================================

INSERT INTO Product
(category_id, product_name, description, SKU, price,
 stock_quantity, product_status, created_at)
VALUES
(1,'Smartphone','Android smartphone','ELEC001',18000.00,50,'Active','2025-01-01 10:00:00'),
(1,'Laptop','Personal laptop','ELEC002',55000.00,20,'Active','2025-01-02 10:00:00'),
(1,'Headphones','Wireless headphones','ELEC003',2500.00,100,'Active','2025-01-03 10:00:00'),
(2,'T-Shirt','Cotton casual t-shirt','CLO001',500.00,100,'Active','2025-01-04 10:00:00'),
(2,'Jeans','Denim jeans','CLO002',1200.00,70,'Active','2025-01-05 10:00:00'),
(2,'Jacket','Winter jacket','CLO003',2200.00,40,'Active','2025-01-06 10:00:00'),
(3,'SQL Guide','Database learning book','BOOK001',650.00,60,'Active','2025-01-07 10:00:00'),
(3,'Python Basics','Python programming book','BOOK002',550.00,80,'Active','2025-01-08 10:00:00'),
(3,'Web Development','Web development book','BOOK003',750.00,45,'Active','2025-01-09 10:00:00'),
(4,'Mixer Grinder','Kitchen appliance','HOME001',3500.00,25,'Active','2025-01-10 10:00:00'),
(4,'Electric Kettle','Water heating appliance','HOME002',1200.00,35,'Active','2025-01-11 10:00:00'),
(4,'Vacuum Cleaner','Cleaning appliance','HOME003',6000.00,15,'Active','2025-01-12 10:00:00'),
(5,'Cricket Bat','Sports equipment','SPORT001',1800.00,30,'Active','2025-01-13 10:00:00'),
(5,'Football','Sports ball','SPORT002',900.00,50,'Active','2025-01-14 10:00:00'),
(5,'Yoga Mat','Fitness accessory','SPORT003',700.00,65,'Active','2025-01-15 10:00:00');


-- =========================================
-- 5. CART (6 records)
-- =========================================

INSERT INTO Cart
(customer_id, created_at, updated_at, cart_status)
VALUES
(1,'2025-10-01 10:00:00','2025-10-02 11:00:00','Active'),
(2,'2025-10-02 10:00:00','2025-10-03 11:00:00','Converted'),
(3,'2025-10-03 10:00:00','2025-10-04 11:00:00','Converted'),
(4,'2025-10-04 10:00:00','2025-10-05 11:00:00','Active'),
(5,'2025-10-05 10:00:00','2025-10-06 11:00:00','Converted'),
(6,'2025-10-06 10:00:00','2025-10-07 11:00:00','Abandoned');


-- =========================================
-- 6. CART ITEM (10 records)
-- =========================================

INSERT INTO Cart_Item (cart_id, product_id, quantity)
VALUES
(1,1,1),(1,3,2),
(2,4,2),(2,5,1),
(3,7,1),(3,8,2),
(4,2,1),(4,9,1),
(5,10,1),(6,15,2);


-- =========================================
-- 7. ORDERS (10 records)
-- =========================================

INSERT INTO Orders
(customer_id, order_date, shipping_address_id, order_total,
 order_status, shipping_recipient_name, shipping_address_line,
 shipping_city, shipping_state, shipping_postal_code,
 shipping_country)
VALUES
(1,'2025-10-10 10:00:00',1,20500.00,'Delivered','Aarav Sharma','12 MG Road','Mumbai','Maharashtra','400001','India'),
(2,'2025-10-11 11:00:00',2,1700.00,'Delivered','Diya Patel','24 Park Street','Pune','Maharashtra','411001','India'),
(3,'2025-10-12 12:00:00',3,3100.00,'Delivered','Rohan Verma','18 Lake View','Delhi','Delhi','110001','India'),
(4,'2025-10-13 13:00:00',4,55000.00,'Shipped','Ananya Shah','45 Green Avenue','Ahmedabad','Gujarat','380001','India'),
(5,'2025-10-14 14:00:00',5,4700.00,'Delivered','Vivaan Mehta','32 Hill Road','Bengaluru','Karnataka','560001','India'),
(6,'2025-10-15 15:00:00',6,3700.00,'Processing','Isha Kumar','15 River Street','Hyderabad','Telangana','500001','India'),
(7,'2025-10-16 16:00:00',7,1800.00,'Cancelled','Arjun Desai','27 Station Road','Jaipur','Rajasthan','302001','India'),
(8,'2025-10-17 17:00:00',8,3400.00,'Delivered','Sara Joshi','9 Garden Lane','Nagpur','Maharashtra','440001','India'),
(9,'2025-10-18 18:00:00',9,3700.00,'Shipped','Kabir Singh','63 Market Road','Chennai','Tamil Nadu','600001','India'),
(10,'2025-10-19 19:00:00',10,3500.00,'Delivered','Meera Rao','7 Palace Road','Kochi','Kerala','682001','India');


-- =========================================
-- 8. ORDER ITEM (20 records)
-- =========================================

INSERT INTO Order_Item
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1,1,1,18000.00,18000.00),
(1,3,1,2500.00,2500.00),
(2,4,2,500.00,1000.00),
(2,7,1,700.00,700.00),
(3,5,1,1200.00,1200.00),
(3,8,2,550.00,1100.00),
(3,15,1,800.00,800.00),
(4,2,1,55000.00,55000.00),
(5,10,1,3500.00,3500.00),
(5,7,1,650.00,650.00),
(5,15,1,550.00,550.00),
(6,11,2,1200.00,2400.00),
(6,14,1,900.00,900.00),
(6,4,1,400.00,400.00),
(7,13,1,1800.00,1800.00),
(8,3,1,2500.00,2500.00),
(8,7,1,650.00,650.00),
(8,4,1,250.00,250.00),
(9,9,2,750.00,1500.00),
(9,12,1,2200.00,2200.00),
(10,10,1,3500.00,3500.00);


-- =========================================
-- 9. PAYMENT (10 records)
-- =========================================

INSERT INTO Payment
(order_id, payment_date, payment_method, transaction_reference,
 amount, payment_status)
VALUES
(1,'2025-10-10 10:05:00','UPI','TXN1001',20500.00,'Success'),
(2,'2025-10-11 11:05:00','Card','TXN1002',1700.00,'Success'),
(3,'2025-10-12 12:05:00','UPI','TXN1003',3100.00,'Success'),
(4,'2025-10-13 13:05:00','Card','TXN1004',55000.00,'Success'),
(5,'2025-10-14 14:05:00','Net Banking','TXN1005',4700.00,'Success'),
(6,'2025-10-15 15:05:00','UPI','TXN1006',3700.00,'Pending'),
(7,'2025-10-16 16:05:00','Card','TXN1007',1800.00,'Refunded'),
(8,'2025-10-17 17:05:00','UPI','TXN1008',3400.00,'Success'),
(9,'2025-10-18 18:05:00','Card','TXN1009',3700.00,'Success'),
(10,'2025-10-19 19:05:00','UPI','TXN1010',3500.00,'Success');


-- =========================================
-- 10. SHIPMENT (10 records)
-- =========================================

INSERT INTO Shipment
(order_id, tracking_number, courier_name, shipment_date,
 expected_delivery_date, actual_delivery_date, shipment_status)
VALUES
(1,'TRK1001','BlueDart','2025-10-10 14:00:00','2025-10-13','2025-10-12','Delivered'),
(2,'TRK1002','DTDC','2025-10-11 14:00:00','2025-10-14','2025-10-14','Delivered'),
(3,'TRK1003','Delhivery','2025-10-12 14:00:00','2025-10-15','2025-10-15','Delivered'),
(4,'TRK1004','BlueDart','2025-10-13 14:00:00','2025-10-17',NULL,'In Transit'),
(5,'TRK1005','DTDC','2025-10-14 14:00:00','2025-10-17','2025-10-16','Delivered'),
(6,'TRK1006','Delhivery','2025-10-15 14:00:00','2025-10-19',NULL,'Processing'),
(7,'TRK1007','BlueDart','2025-10-16 14:00:00','2025-10-20',NULL,'Cancelled'),
(8,'TRK1008','DTDC','2025-10-17 14:00:00','2025-10-20','2025-10-19','Delivered'),
(9,'TRK1009','Delhivery','2025-10-18 14:00:00','2025-10-22',NULL,'In Transit'),
(10,'TRK1010','BlueDart','2025-10-19 14:00:00','2025-10-23','2025-10-22','Delivered');


-- =========================================
-- 11. RETURN REQUEST (3 records)
-- =========================================

INSERT INTO Return_Request
(order_id, request_date, return_reason, return_status)
VALUES
(2,'2025-10-16 10:00:00','Incorrect product received','Approved'),
(5,'2025-10-18 11:00:00','Product damaged','Completed'),
(8,'2025-10-21 12:00:00','Product not as expected','Pending');


-- =========================================
-- 12. RETURN ITEM (3 records)
-- =========================================

INSERT INTO Return_Item
(return_id, order_item_id, return_quantity, refund_amount)
VALUES
(1,3,1,500.00),
(2,9,1,3500.00),
(3,16,1,2500.00);


-- =========================================
-- 13. PRODUCT REVIEW (8 records)
-- =========================================

INSERT INTO Product_Review
(order_item_id, rating, review_comment, review_date)
VALUES
(1,5,'Excellent smartphone','2025-10-14 10:00:00'),
(2,4,'Good sound quality','2025-10-14 11:00:00'),
(4,5,'Useful learning book','2025-10-15 10:00:00'),
(5,4,'Good quality jeans','2025-10-16 10:00:00'),
(8,5,'Excellent laptop','2025-10-18 10:00:00'),
(10,3,'Average product','2025-10-19 10:00:00'),
(16,4,'Works well','2025-10-22 10:00:00'),
(21,5,'Good appliance','2025-10-24 10:00:00');


-- =========================================
-- VERIFY RECORD COUNTS
-- =========================================

SELECT 'Customer' AS table_name, COUNT(*) AS total_records FROM Customer
UNION ALL
SELECT 'Customer_Address', COUNT(*) FROM Customer_Address
UNION ALL
SELECT 'Category', COUNT(*) FROM Category
UNION ALL
SELECT 'Product', COUNT(*) FROM Product
UNION ALL
SELECT 'Cart', COUNT(*) FROM Cart
UNION ALL
SELECT 'Cart_Item', COUNT(*) FROM Cart_Item
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Item', COUNT(*) FROM Order_Item
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment
UNION ALL
SELECT 'Shipment', COUNT(*) FROM Shipment
UNION ALL
SELECT 'Return_Request', COUNT(*) FROM Return_Request
UNION ALL
SELECT 'Return_Item', COUNT(*) FROM Return_Item
UNION ALL
SELECT 'Product_Review', COUNT(*) FROM Product_Review;
