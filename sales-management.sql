CREATE DATABASE IF NOT EXISTS SalesManagement;

USE SalesManagement;

CREATE TABLE IF NOT EXISTS customers (
	id VARCHAR(20) NOT NULL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone CHAR(12) NOT NULL UNIQUE,
    address TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
	id VARCHAR(20) NOT NULL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    branch VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE IF NOT EXISTS orders (
	id VARCHAR(20) NOT NULL PRIMARY KEY,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    total DECIMAL(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS orders_details (
	id VARCHAR(20) NOT NULL PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    order_id VARCHAR(20) NOT NULL,
    product_id VARCHAR(20) NOT NULL,
    amount INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

ALTER TABLE orders_details 
	ADD CONSTRAINT fk_orders_details_customers FOREIGN KEY (customer_id)
		REFERENCES customers(id);
        
ALTER TABLE orders_details 
	ADD CONSTRAINT fk_orders_details_orders FOREIGN KEY (order_id)
		REFERENCES orders(id);
        
ALTER TABLE orders_details 
	ADD CONSTRAINT fk_orders_details_products FOREIGN KEY (product_id)
		REFERENCES products(id);
        
ALTER TABLE orders ADD COLUMN notes TEXT;

ALTER TABLE products 
	RENAME COLUMN branch TO producer;
    
DROP TABLE IF EXISTS orders_details;
DROP TABLE IF EXISTS orders;

-- Phần còn lại tự làm tiếp
