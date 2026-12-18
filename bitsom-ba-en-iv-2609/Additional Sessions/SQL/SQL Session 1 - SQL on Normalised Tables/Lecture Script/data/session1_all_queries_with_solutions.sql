-- LoomLane SQL practice file
-- Session 1: SQL on Normalised Tables (instructor copy, every query in script order)
-- Runs in an online SQL compiler that uses SQLite. In MySQL, delete the PRAGMA line.
-- Run the whole file from the top: each run starts from empty tables.


-- ===== Example: create the customers table =====

PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city          VARCHAR(40),
    region        VARCHAR(10) NOT NULL,
    signup_date   DATE
);

SELECT * FROM customers;


-- ===== Extending it: create the orders table, linked to customers =====

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    order_date  DATE NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id  INTEGER NOT NULL,
    quantity    INTEGER NOT NULL,
    amount      INTEGER NOT NULL,
    status      VARCHAR(12) NOT NULL
);

SELECT * FROM orders;


-- ===== Student try =====

CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category     VARCHAR(20),
    unit_price   INTEGER
);

SELECT * FROM products;


-- ===== Example: insert the 8 customers =====

INSERT INTO customers (customer_id, customer_name, city, region, signup_date) VALUES
    (1, 'Ananya Rao',    'Pune',    'West',  '2026-01-14'),
    (2, 'Rohit Mehra',   'Delhi',   'North', '2026-02-03'),
    (3, 'Fatima Shaikh', 'Mumbai',  'West',  '2026-02-20'),
    (4, 'Karthik Iyer',  'Chennai', 'South', '2026-03-11'),
    (5, 'Neha Gupta',    'Lucknow', 'North', '2026-03-29'),
    (6, 'Arjun Nair',    'Kochi',   'South', '2026-04-08'),
    (7, 'Priya Sen',     'Kolkata', 'East',  '2026-05-02'),
    (8, 'Vikram Joshi',  NULL,      'North', '2026-06-15');

SELECT * FROM customers;


-- ===== Extending it: insert the 14 July orders =====

INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, amount, status) VALUES
    (5001, '2026-07-02', 1, 101, 2, 2400, 'delivered'),
    (5002, '2026-07-03', 2, 104, 4, 1520, 'delivered'),
    (5003, '2026-07-05', 3, 105, 1, 2400, 'delivered'),
    (5004, '2026-07-08', 1, 102, 3, 1350, 'delivered'),
    (5005, '2026-07-10', 4, 103, 2, 1300, 'cancelled'),
    (5006, '2026-07-12', 5, 101, 1, 1200, 'delivered'),
    (5007, '2026-07-15', 2, 105, 1, 2400, 'returned'),
    (5008, '2026-07-18', 6, 104, 2,  760, 'delivered'),
    (5009, '2026-07-20', 3, 102, 2,  900, 'delivered'),
    (5010, '2026-07-22', 7, 103, 1,  650, 'delivered'),
    (5011, '2026-07-25', 4, 101, 2, 2400, 'delivered'),
    (5012, '2026-07-27', 5, 102, 4, 1800, 'pending'),
    (5013, '2026-07-29', 1, 105, 1, 2400, 'delivered'),
    (5014, '2026-07-30', 6, 103, 3, 1950, 'delivered');

SELECT * FROM orders;


-- ===== Student try =====

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
    (101, 'Cotton Bedsheet',  'Bedding', 1200),
    (104, 'Khadi Bath Towel', 'Bath',     380),
    (106, 'Bamboo Floor Mat', 'Decor',    900);

SELECT * FROM products;


-- ===== Example: try to break the link =====

-- Expected to FAIL with 'FOREIGN KEY constraint failed'. Remove the -- to try it.
-- INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, amount, status)
-- VALUES (5015, '2026-07-31', 42, 101, 1, 1200, 'pending');

-- Expected to FAIL with 'FOREIGN KEY constraint failed'. Remove the -- to try it.
-- DELETE FROM customers WHERE customer_id = 3;


-- ===== Example: preview, then update =====

SELECT order_id, status FROM orders WHERE order_id = 5012;

UPDATE orders
SET status = 'delivered'
WHERE order_id = 5012;

SELECT order_id, status FROM orders WHERE order_id = 5012;


-- ===== Extending it: remove a test order =====

INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, amount, status)
VALUES (5099, '2026-07-31', 1, 101, 1, 1, 'test');

DELETE FROM orders
WHERE order_id = 5099;

SELECT order_id, status FROM orders WHERE order_id >= 5012;


-- ===== Student try =====

UPDATE products SET unit_price = 950 WHERE product_id = 106;
DELETE FROM products WHERE product_id = 104;

SELECT * FROM products;


-- ===== Example: three named columns =====

SELECT order_id, order_date, amount
FROM orders;


-- ===== Extending it: filter rows with WHERE =====

SELECT order_id, amount
FROM orders
WHERE amount > 2400;

SELECT order_id, amount
FROM orders
WHERE amount >= 2400;

SELECT order_id, order_date, status
FROM orders
WHERE status <> 'delivered';


-- ===== Student try =====

SELECT order_id, quantity FROM orders WHERE quantity >= 3;

SELECT order_id, order_date FROM orders WHERE order_date < '2026-07-10';

SELECT order_id, amount FROM orders WHERE amount < 1000;


-- ===== Example: biggest orders first, ties by order number =====

SELECT order_id, amount, order_date
FROM orders
ORDER BY amount DESC, order_id ASC;


-- ===== Extending it: where does a blank go? =====

SELECT customer_name, city
FROM customers
ORDER BY city ASC;


-- ===== Student try =====

SELECT customer_name, region, signup_date
FROM customers
ORDER BY region ASC, signup_date DESC;


-- ===== Closing: Outcome & Summary =====

SELECT order_id, order_date, amount
FROM orders
WHERE status = 'delivered' AND amount >= 2000
ORDER BY amount DESC, order_date ASC;


-- ===== Outcome =====

SELECT order_id, status FROM orders WHERE status <> 'delivered';
