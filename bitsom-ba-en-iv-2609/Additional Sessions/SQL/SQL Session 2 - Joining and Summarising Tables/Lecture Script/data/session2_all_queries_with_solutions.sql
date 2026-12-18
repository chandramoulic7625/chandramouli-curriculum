-- LoomLane SQL practice file
-- Session 2: Joining and Summarising Tables (instructor copy, every query in script order)
-- Runs in an online SQL compiler that uses SQLite. In MySQL, delete the PRAGMA line.
-- Run the whole file from the top: each run starts from empty tables.


-- ===== Starter Script =====

PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city          VARCHAR(40),
    region        VARCHAR(10) NOT NULL,
    signup_date   DATE
);

CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category     VARCHAR(20) NOT NULL,
    unit_price   INTEGER NOT NULL
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    order_date  DATE NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    quantity    INTEGER NOT NULL,
    amount      INTEGER NOT NULL,
    status      VARCHAR(12) NOT NULL
);

INSERT INTO customers (customer_id, customer_name, city, region, signup_date) VALUES
    (1, 'Ananya Rao',    'Pune',    'West',  '2026-01-14'),
    (2, 'Rohit Mehra',   'Delhi',   'North', '2026-02-03'),
    (3, 'Fatima Shaikh', 'Mumbai',  'West',  '2026-02-20'),
    (4, 'Karthik Iyer',  'Chennai', 'South', '2026-03-11'),
    (5, 'Neha Gupta',    'Lucknow', 'North', '2026-03-29'),
    (6, 'Arjun Nair',    'Kochi',   'South', '2026-04-08'),
    (7, 'Priya Sen',     'Kolkata', 'East',  '2026-05-02'),
    (8, 'Vikram Joshi',  NULL,      'North', '2026-06-15');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
    (101, 'Cotton Bedsheet',        'Bedding', 1200),
    (102, 'Handloom Cushion Cover', 'Decor',    450),
    (103, 'Jute Table Runner',      'Decor',    650),
    (104, 'Khadi Bath Towel',       'Bath',     380),
    (105, 'Block-print Quilt',      'Bedding', 2400),
    (106, 'Bamboo Floor Mat',       'Decor',    900);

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
    (5012, '2026-07-27', 5, 102, 4, 1800, 'delivered'),
    (5013, '2026-07-29', 1, 105, 1, 2400, 'delivered'),
    (5014, '2026-07-30', 6, 103, 3, 1950, 'delivered');

SELECT * FROM products;


-- ===== Example: orders with customer names =====

SELECT o.order_id, c.customer_name, c.city, o.amount
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id;


-- ===== Extending it: why the prefix matters =====

-- Expected to FAIL with 'ambiguous column name: customer_id'. Remove the -- to try it.
-- SELECT order_id, customer_id, customer_name
-- FROM orders AS o
-- INNER JOIN customers AS c
--     ON o.customer_id = c.customer_id;


-- ===== Student try =====

SELECT o.order_id, p.product_name, p.category, o.amount
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id;


-- ===== Example: keep every customer =====

SELECT c.customer_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;


-- ===== Extending it: keep only the unmatched =====

SELECT c.customer_name, c.signup_date
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id = NULL;


-- ===== Student try =====

SELECT p.product_id, p.product_name
FROM products AS p
LEFT JOIN orders AS o
    ON p.product_id = o.product_id
WHERE o.order_id IS NULL;


-- ===== Example: summary of delivered orders =====

SELECT COUNT(*)    AS delivered_orders,
       SUM(amount) AS revenue,
       AVG(amount) AS avg_order_value,
       MIN(amount) AS smallest_order,
       MAX(amount) AS largest_order
FROM orders
WHERE status = 'delivered';


-- ===== Extending it: check the control total =====

SELECT SUM(amount) AS all_orders,
       SUM(amount) - 1300 - 2400 AS minus_cancelled_and_returned
FROM orders;


-- ===== Student try =====

SELECT COUNT(*)      AS orders,
       SUM(quantity) AS items_sold,
       MIN(quantity) AS fewest_items,
       MAX(quantity) AS most_items
FROM orders;


-- ===== Example: orders and value per status =====

SELECT status,
       COUNT(*)    AS orders,
       SUM(amount) AS total_amount
FROM orders
GROUP BY status;


-- ===== Extending it: delivered revenue per category =====

SELECT p.category,
       COUNT(*)      AS orders,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id
WHERE o.status = 'delivered'
GROUP BY p.category
ORDER BY revenue DESC;

SELECT status, order_id, COUNT(*) AS orders
FROM orders
GROUP BY status;


-- ===== Student try =====

SELECT c.region,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
GROUP BY c.region
ORDER BY revenue DESC;


-- ===== Example: Bedding revenue from the West =====

SELECT SUM(o.amount) AS west_bedding_revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN products  AS p ON o.product_id  = p.product_id
WHERE o.status   = 'delivered'
  AND c.region   = 'West'
  AND p.category = 'Bedding';


-- ===== Student try =====

SELECT SUM(o.amount) AS south_revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
  AND c.region = 'South';


-- ===== Closing: Outcome & Summary =====

SELECT c.region,
       COUNT(*)      AS delivered_orders,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
GROUP BY c.region
ORDER BY revenue DESC;
