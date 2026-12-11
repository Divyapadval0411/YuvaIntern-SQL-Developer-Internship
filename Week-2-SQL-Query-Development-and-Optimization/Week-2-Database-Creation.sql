
-- WEEK 2: ONLINE RETAIL STORE MANAGEMENT SYSTEM

CREATE DATABASE IF NOT EXISTS online_retail_db;

USE online_retail_db;

-- 1. CUSTOMER
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    password_hash VARCHAR(255) NOT NULL,
    registration_date DATE,
    account_status VARCHAR(20)
) ENGINE=InnoDB;

-- 2. CUSTOMER ADDRESS
CREATE TABLE Customer_Address (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    address_line VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(10),
    country VARCHAR(50),
    address_type VARCHAR(20),
    is_default BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_address_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id)
) ENGINE=InnoDB;

-- 3. CATEGORY
CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
) ENGINE=InnoDB;

-- 4. PRODUCT
CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    SKU VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    product_status VARCHAR(20),
    created_at DATETIME,

    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES Category(category_id)
) ENGINE=InnoDB;

-- 5. CART
CREATE TABLE Cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    created_at DATETIME,
    updated_at DATETIME,
    cart_status VARCHAR(20),

    CONSTRAINT fk_cart_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id)
) ENGINE=InnoDB;

-- 6. CART ITEM
CREATE TABLE Cart_Item (
    cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT uq_cart_product UNIQUE (cart_id, product_id),

    CONSTRAINT fk_cartitem_cart
        FOREIGN KEY (cart_id)
        REFERENCES Cart(cart_id),

    CONSTRAINT fk_cartitem_product
        FOREIGN KEY (product_id)
        REFERENCES Product(product_id)
) ENGINE=InnoDB;

-- 7. ORDERS
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME,
    shipping_address_id INT,
    order_total DECIMAL(12,2),
    order_status VARCHAR(30),

    shipping_recipient_name VARCHAR(100),
    shipping_address_line VARCHAR(255),
    shipping_city VARCHAR(50),
    shipping_state VARCHAR(50),
    shipping_postal_code VARCHAR(10),
    shipping_country VARCHAR(50),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id),

    CONSTRAINT fk_orders_address
        FOREIGN KEY (shipping_address_id)
        REFERENCES Customer_Address(address_id)
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- 8. ORDER ITEM
CREATE TABLE Order_Item (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_orderitem_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CONSTRAINT fk_orderitem_product
        FOREIGN KEY (product_id)
        REFERENCES Product(product_id)
) ENGINE=InnoDB;

-- 9. PAYMENT
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATETIME,
    payment_method VARCHAR(30),
    transaction_reference VARCHAR(100),
    amount DECIMAL(12,2),
    payment_status VARCHAR(30),

    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
) ENGINE=InnoDB;

-- 10. SHIPMENT
CREATE TABLE Shipment (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    tracking_number VARCHAR(100),
    courier_name VARCHAR(100),
    shipment_date DATETIME,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    shipment_status VARCHAR(30),

    CONSTRAINT fk_shipment_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
) ENGINE=InnoDB;

-- 11. RETURN REQUEST
CREATE TABLE Return_Request (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    request_date DATETIME,
    return_reason TEXT,
    return_status VARCHAR(30),

    CONSTRAINT fk_return_order
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
) ENGINE=InnoDB;

-- 12. RETURN ITEM
CREATE TABLE Return_Item (
    return_item_id INT AUTO_INCREMENT PRIMARY KEY,
    return_id INT NOT NULL,
    order_item_id INT NOT NULL,
    return_quantity INT NOT NULL,
    refund_amount DECIMAL(12,2),

    CONSTRAINT fk_returnitem_request
        FOREIGN KEY (return_id)
        REFERENCES Return_Request(return_id),

    CONSTRAINT fk_returnitem_orderitem
        FOREIGN KEY (order_item_id)
        REFERENCES Order_Item(order_item_id)
) ENGINE=InnoDB;

-- 13. PRODUCT REVIEW
CREATE TABLE Product_Review (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL UNIQUE,
    rating INT,
    review_comment TEXT,
    review_date DATETIME,

    CONSTRAINT fk_review_orderitem
        FOREIGN KEY (order_item_id)
        REFERENCES Order_Item(order_item_id)
) ENGINE=InnoDB;

-- ADDITIONAL INDEXES FOR FREQUENTLY USED QUERIES

CREATE INDEX idx_product_category
ON Product(category_id);

CREATE INDEX idx_cart_customer_status
ON Cart(customer_id, cart_status);

CREATE INDEX idx_orders_customer_date
ON Orders(customer_id, order_date);

CREATE INDEX idx_orders_status_date
ON Orders(order_status, order_date);

CREATE INDEX idx_payment_order
ON Payment(order_id);

CREATE INDEX idx_shipment_tracking
ON Shipment(tracking_number);

CREATE INDEX idx_return_order_date
ON Return_Request(order_id, request_date);

-- CHECK ALL 13 TABLES
SHOW TABLES;
