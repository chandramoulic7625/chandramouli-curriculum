-- LoomLane SQL practice file
-- Session 1 catch-up file: creates customers and orders and loads the 8 customers and 14 orders (the state after Topic 2)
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
