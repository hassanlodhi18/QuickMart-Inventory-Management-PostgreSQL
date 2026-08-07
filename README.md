# QuickMart-Inventory-Management-PostgreSQL

A PostgreSQL-based inventory management system developed for QuickMart retail store.

## Technologies

- PostgreSQL
- SQL
- pgAdmin 4

## Features

- Product table creation
- Product data insertion
- Data filtering using SELECT
- Table alteration using ALTER TABLE
- Column removal using DROP COLUMN
- Supplier management
- Foreign key relationships
- Price updates
- Out-of-stock product deletion

## Database Structure

### Products

| Column | Data Type | Constraint |
|---|---|---|
| product_id | SERIAL | PRIMARY KEY |
| product_name | VARCHAR(100) | NOT NULL |
| sku_code | VARCHAR(20) | UNIQUE, NOT NULL |
| price | NUMERIC(10,2) | - |
| stock_quantity | INT | - |

### Suppliers

| Column | Data Type | Constraint |
|---|---|---|
| supplier_id | SERIAL | PRIMARY KEY |
| supplier_name | VARCHAR(100) | NOT NULL |

## SQL Operations

The project demonstrates:

- CREATE TABLE
- INSERT
- SELECT
- WHERE
- AND / OR
- ALTER TABLE
- DROP COLUMN
- FOREIGN KEY
- UPDATE
- DELETE
- JOIN

## Project File

The complete SQL implementation is available in:

`quickmart_inventory.sql`   
