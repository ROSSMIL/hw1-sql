/* HOMEWORK 1*/

-- 1. Select all columns from the suppliers table
USE northwind;
SELECT * FROM suppliers;

-- 2. Select rows from suppliers where company is 'Supplier A'
SELECT * FROM suppliers WHERE company = 'Supplier A';

-- 3. Select all rows from the purchase_orders table
SELECT * FROM purchase_orders;

-- 4. Select rows from purchase_orders where supplier_id is 2
SELECT * FROM purchase_orders WHERE supplier_id = 2;

-- 5. Select specific columns with two conditions (AND operator)
-- Explanation: This returns an empty set as no rows match both criteria
SELECT supplier_id, shipping_fee FROM purchase_orders WHERE created_by = 1 AND supplier_id = 5;

-- 6a. Select employees by address using the OR operator
SELECT last_name, first_name FROM employees WHERE address = '123 2nd Avenue' OR address = '123 8th Avenue';

-- 6b. Select employees by address using the IN operator
SELECT last_name, first_name FROM employees WHERE address IN ('123 2nd Avenue', '123 8th Avenue');

-- 7. Select employees with the letter 'p' in the middle of their last name
SELECT first_name FROM employees WHERE last_name LIKE '_%p%_';

-- 8. Select orders where there is no shipper information
SELECT * FROM orders WHERE shipper_id IS NULL;