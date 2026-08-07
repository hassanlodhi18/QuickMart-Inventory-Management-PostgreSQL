CREATE SCHEMA QuickMart_Inventory_Management;

SET search_path TO QuickMart_Inventory_Management;

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    sku_code VARCHAR(20) UNIQUE NOT NULL,
    price NUMERIC(10,2),
    stock_quantity INT
);

INSERT INTO products (product_name, sku_code, price, stock_quantity)
VALUES
('Wireless Mouse', 'SKU-101', 25.50, 120),
('Gaming Keyboard', 'SKU-102', 85.00, 45),
('USB-C Cable', 'SKU-103', 12.00, 250),
('HD Monitor', 'SKU-104', 199.99, 15),
('Mechanical Pencil', 'SKU-105', 3.50, 0);

SELECT * FROM products;

select *
from products 
where price > 50.00 and stock_quantity < 100.00;

SELECT *
FROM products
WHERE price < 20.00
OR stock_quantity > 200;

ALTER TABLE products
ADD COLUMN category VARCHAR(50) NOT NULL DEFAULT 'General';
SELECT * FROM products;

ALTER TABLE products
DROP COLUMN sku_code;

SELECT * FROM products;

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL
);

INSERT INTO suppliers (supplier_name)
VALUES
('Tech Supplies Ltd'),
('Office Mart'),
('Global Electronics');

ALTER TABLE products
ADD COLUMN supplier_id INT;

ALTER TABLE products
ADD CONSTRAINT fk_supplier
FOREIGN KEY (supplier_id)
REFERENCES suppliers(supplier_id);


UPDATE products
SET supplier_id =
CASE
    WHEN product_name = 'Wireless Mouse' THEN 1
    WHEN product_name = 'Gaming Keyboard' THEN 1
    WHEN product_name = 'USB-C Cable' THEN 2
    WHEN product_name = 'HD Monitor' THEN 3
    WHEN product_name = 'Mechanical Pencil' THEN 2
END;

SELECT
    p.product_id,
    p.product_name,
    p.price,
    p.stock_quantity,
    s.supplier_name
FROM products p
JOIN suppliers s
ON p.supplier_id = s.supplier_id;

UPDATE products
SET price = price * 1.10
WHERE stock_quantity > 100;

SELECT *
FROM products;

DELETE FROM products
WHERE stock_quantity = 0
  AND price < 10.00;

SELECT * FROM products;

SELECT * FROM suppliers;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.stock_quantity,
    s.supplier_name
FROM products p
LEFT JOIN suppliers s
ON p.supplier_id = s.supplier_id;