# <font color='#1d4ed8'>Lecture Script: Joining and Summarising Tables for Analysis</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 4 (Analyze)**: learners reason from the schema to a plan before writing SQL. **Level 3 (Apply)**: learners do it themselves today.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | SQL-035 | Analyze a schema diagram for the tables, join keys and columns a question needs | 4 | Analyze |
| 2 | SQL-023 | Join two tables on a matching key using INNER JOIN | 3 | Apply |
| 3 | SQL-025 | Retrieve rows present in one table but absent from another using LEFT JOIN | 3 | Apply |
| 4 | SQL-016 | Aggregate a column using COUNT, SUM, AVG, MIN and MAX | 3 | Apply |
| 5 | SQL-018 | Aggregate rows per category using GROUP BY | 3 | Apply |
| 6 | SQL-033 | Write a single query combining a join, a filter and an aggregate to answer a business question | 3 | Apply |

Not today's LOs, so mention only briefly: the star schema from Session 18, how BigQuery writes the same joins, `HAVING`, and RIGHT / FULL OUTER joins.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. This batch's sessions are 90 minutes long, so the content below is planned for 78 minutes (about 87%). The remaining 12 minutes are buffer time, so planned content plus buffer makes the full 90 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Read the map before the query | Analyze a schema diagram for the tables, join keys and columns a question needs | 10 |
| 2 | Put names on the orders | Join two tables on a matching key using INNER JOIN | 12 |
| 3 | Find who is missing | Retrieve rows present in one table but absent from another using LEFT JOIN | 10 |
| 4 | One-line business summary | Aggregate a column using COUNT, SUM, AVG, MIN and MAX | 10 |
| 5 | Summary per group | Aggregate rows per category using GROUP BY | 12 |
| 6 | One question, one query, one number | Write a single query combining a join, a filter and an aggregate to answer a business question | 14 |
| — | Closing: Outcome & Summary | | 10 |
| | **Planned content** | | **78** |
| — | Buffer: edge cases and doubts, picked by the IM | | 12 |
| | **Total** | | **90** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 1 has no SQL on purpose. Learners plan on paper, and that plan is reused in every later topic. The 12-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

LoomLane, the handloom store from last session, now has three linked tables: `customers`, `orders` and a full `products` list. The owner has stopped asking for single orders. Now they want answers across tables: which region earns the most, which product category sells, and who signed up but never ordered.

| Today | Goal |
|:--|:--|
| Three tables, each of which answers questions only about itself | One query per business question, joining the tables it needs and returning one clear answer |

> <font color="red">**🎯 Instructor Note**</font> **Resources for this session:**
> - `data/session2_starter_script.sql`: the starter script below, as a file to share in the chat.
> - `data/session2_all_queries_with_solutions.sql`: every query below, in order. It runs top to bottom; the ambiguous-column error is commented out.
> - `handout/SQL Session 2 - LoomLane Student Handout.pdf`: the 6 student tries, with a planning grid for Topic 1 and no solutions.
> - `images/01_loomlane_star_schema.png`: the fact and dimension tables, for the screen in Topic 1.

> <font color="red">**🎯 Instructor Note**</font> The data is invented: 8 customers, 6 products and 14 July 2026 orders. It is last session's data, with order 5012 already updated to `delivered`. Share the starter script below at the start, so everyone begins from the same tables.

---

## <font color='blue'>Problem Statement</font>

The owner is planning August stock and marketing. They have one budget for one region and one product category.

> <font color='purple'>**Which region and which product category bring LoomLane the most delivered revenue, and is there anyone we have failed to sell to?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Which region do you think brought LoomLane the most delivered revenue in July: North, South, East or West?" Give learners 30 seconds to respond in chat. Reveal West (₹9,450) in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | A schema diagram | Shows which tables hold which columns, and the keys that link them |
| 2 | `FROM a JOIN b ON a.key = b.key`, aliases `o`, `c`, `p` | Puts matching rows from two tables side by side |
| 3 | `LEFT JOIN … WHERE right_key IS NULL` | Finds rows in one table with no match in the other |
| 4 | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` | Turns many rows into one summary row |
| 5 | `GROUP BY` | Gives one summary row per group |
| 6 | Join + `WHERE` + aggregate | Answers a business question in one query |

> <font color='#b45309'>**Watch out for**</font>
> - We practise in the **online SQL compiler** (SQLite). Paste the starter script at the top of the editor, so every run starts from the same tables.
> - When two tables share a column name, such as `customer_id`, write `o.customer_id` or `c.customer_id`, or the query fails.
> - `INNER JOIN` keeps only rows that match on both sides. Use `LEFT JOIN` to keep every row of the first table.
> - Test for a missing match with `IS NULL`, never `= NULL`.
> - Every column in the `SELECT` that is not inside `COUNT` / `SUM` / `AVG` / `MIN` / `MAX` must appear in `GROUP BY`.

---

## <font color='blue'>Starter Script</font>

> <font color="red">**🎯 Instructor Note**</font> Share this in the chat at the very start. Learners paste it at the top of the online compiler and keep it there for the whole session. In MySQL, leave out the `PRAGMA` line.

```sql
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
```

**Output**

```
product_id  product_name            category  unit_price
----------  ----------------------  --------  ----------
101         Cotton Bedsheet         Bedding   1200
102         Handloom Cushion Cover  Decor     450
103         Jute Table Runner       Decor     650
104         Khadi Bath Towel        Bath      380
105         Block-print Quilt       Bedding   2400
106         Bamboo Floor Mat        Decor     900
(6 rows)
```

---

## <font color='blue'>How: Walking Through LoomLane's Questions</font>

```mermaid
flowchart LR
    A["Topic 1<br>Read the schema"] --> B["Topic 2<br>INNER JOIN"]
    B --> C["Topic 3<br>LEFT JOIN for the missing"]
    C --> D["Topic 4<br>Aggregates"]
    D --> E["Topic 5<br>GROUP BY"]
    E --> F["Topic 6<br>Join + filter + aggregate"]
    F --> G["Closing<br>Where should the budget go?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#dcfce7,stroke:#16a34a
    style G fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> The blue box is level 4, where learners analyse the schema and plan before writing any SQL. Green boxes are level 3 topics, where learners do the task themselves.

---

## <font color='blue'>Topic 1: Read the Map Before the Query</font> `10 min`

> **SQL-035 · Level 4.** By the end, every learner should be able to take a business question and list the tables, the join key and the columns it needs, **before** writing any SQL.

> <font color='purple'>**The answer you want is spread across three tables. How do you know which ones to touch?**</font>

### <font color='green'>Example: LoomLane's schema</font>

```mermaid
erDiagram
    customers ||--o{ orders : "places"
    products  ||--o{ orders : "appears in"
    customers {
        INTEGER customer_id PK
        VARCHAR customer_name
        VARCHAR city
        VARCHAR region
        DATE signup_date
    }
    products {
        INTEGER product_id PK
        VARCHAR product_name
        VARCHAR category
        INTEGER unit_price
    }
    orders {
        INTEGER order_id PK
        DATE order_date
        INTEGER customer_id FK
        INTEGER product_id FK
        INTEGER quantity
        INTEGER amount
        VARCHAR status
    }
```

> <font color="red">**🎯 Instructor Note**</font> Read the diagram aloud: one customer places many orders, and one product appears in many orders. `orders` sits in the middle and holds both foreign keys.

**Worked plan.** Question: *"How much delivered revenue did each product category earn?"*

| Step | Answer |
|:--|:--|
| Which columns does the answer show or use? | `category`, `amount`, `status` |
| Which tables hold them? | `category` is in `products`; `amount` and `status` are in `orders` |
| Which key joins them? | `orders.product_id = products.product_id` |
| Which table is **not** needed? | `customers`: nothing in the question is about who bought |

> <font color='green'>**Result**</font> Two tables, one key, three columns. You would write this plan in 30 seconds, and it prevents most join mistakes before they happen.

> **Brief mention (1 min).** This is the star schema from Session 18: `orders` is the **fact** table (events and amounts), and `customers` and `products` are **dimension** tables (descriptions). In BigQuery the same tables would be called `project.dataset.orders`, and the joins are written the same way.

> <font color='#b45309'>**Common mistake**</font> Joining every table "just in case". Extra joins slow the query and, when the key is wrong, multiply rows. Join only what the plan says.

### <font color='green'>Student try</font> `4 min`

For each question, write the plan: columns, tables, join key, and any table **not** needed. Write no SQL yet.

1. Which South customers placed orders, and for how much?
2. Which products have never been sold?
3. What is the total value of the cancelled orders?

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-035: learners reason from the schema to a plan. Question 3 is the trap: it needs **no join** at all. Strong answers:
>
> | Q | Columns | Tables | Join key | Not needed |
> |:-:|:--|:--|:--|:--|
> | 1 | `customer_name`, `region`, `amount` | `customers`, `orders` | `customer_id` | `products` |
> | 2 | `product_name`, and a check that no `order_id` exists | `products`, `orders` | `product_id` | `customers` |
> | 3 | `amount`, `status` | `orders` only | none | `customers`, `products` |
>
> Questions 1 and 2 are solved in Topics 2 and 3.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** "Which cities bought Bedding products?" Which tables does the query need?

**Options:**
- A) `orders` only
- B) `customers` and `products` only
- C) `customers`, `orders` and `products`
- D) `products` only

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `orders` has neither the city nor the category.
- **B)** Wrong: these two tables share no key. They connect only through `orders`.
- **C)** Correct: `city` is in `customers` and `category` is in `products`, and only `orders` links the two.
- **D)** Wrong: `products` knows nothing about who bought.

---

## <font color='blue'>Topic 2: Put Names on the Orders</font> `12 min`

> **SQL-023 · Level 3.** Every learner writes an `INNER JOIN` on the right key and qualifies any column name that both tables share.

> <font color='purple'>**`orders` says customer 3 bought something. Who is customer 3?**</font>

### <font color='green'>Example: orders with customer names</font>

**Predict before running: How many rows will this return?**

```sql
SELECT o.order_id, c.customer_name, c.city, o.amount
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id;
```

**Output**

```
order_id  customer_name  city     amount
--------  -------------  -------  ------
5001      Ananya Rao     Pune     2400
5002      Rohit Mehra    Delhi    1520
5003      Fatima Shaikh  Mumbai   2400
5004      Ananya Rao     Pune     1350
5005      Karthik Iyer   Chennai  1300
5006      Neha Gupta     Lucknow  1200
5007      Rohit Mehra    Delhi    2400
5008      Arjun Nair     Kochi    760
5009      Fatima Shaikh  Mumbai   900
5010      Priya Sen      Kolkata  650
5011      Karthik Iyer   Chennai  2400
5012      Neha Gupta     Lucknow  1800
5013      Ananya Rao     Pune     2400
5014      Arjun Nair     Kochi    1950
(14 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Picks columns from both tables. The prefix says which table each comes from.
- **Line 2–3** `AS o` and `AS c` are short **aliases**, so we don't type the full table names each time.
- **Line 4** `ON` gives the matching rule: the order's `customer_id` equals the customer's `customer_id`.

> <font color='green'>**Result**</font> 14 rows, one per order, now with a name and city. Vikram is not here: he has no orders, and `INNER JOIN` keeps only rows that match on both sides.

### <font color='green'>Extending it: why the prefix matters</font>

```sql
SELECT order_id, customer_id, customer_name
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id;
```

**Output**

```
Error: ambiguous column name: customer_id
```

- `customer_id` exists in both tables, so the database can't tell which one you mean. Writing `o.customer_id` fixes it.

> <font color='#b45309'>**Common mistake**</font> Joining on the wrong pair of columns, for example `ON o.product_id = c.customer_id`. The query runs, but it matches unrelated rows. Check the `ON` line against your Topic 1 plan.

### <font color='green'>Student try</font> `4 min`

Show every order with the product's name and category: `order_id`, `product_name`, `category` and `amount`.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-023: the join key is `product_id`, and columns are qualified. Solution:

```sql
SELECT o.order_id, p.product_name, p.category, o.amount
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id;
```

**Output**

```
order_id  product_name            category  amount
--------  ----------------------  --------  ------
5001      Cotton Bedsheet         Bedding   2400
5002      Khadi Bath Towel        Bath      1520
5003      Block-print Quilt       Bedding   2400
5004      Handloom Cushion Cover  Decor     1350
5005      Jute Table Runner       Decor     1300
5006      Cotton Bedsheet         Bedding   1200
5007      Block-print Quilt       Bedding   2400
5008      Khadi Bath Towel        Bath      760
5009      Handloom Cushion Cover  Decor     900
5010      Jute Table Runner       Decor     650
5011      Cotton Bedsheet         Bedding   2400
5012      Handloom Cushion Cover  Decor     1800
5013      Block-print Quilt       Bedding   2400
5014      Jute Table Runner       Decor     1950
(14 rows)
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `customers` has 8 rows and `orders` has 14. Vikram has no orders. How many rows does `customers INNER JOIN orders ON customer_id` return?

**Options:**
- A) 8
- B) 14
- C) 15
- D) 22

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a customer with three orders appears three times, once per order.
- **B)** Correct: every order matches exactly one customer, and Vikram, with no match, is dropped.
- **C)** Wrong: 15 is what a `LEFT JOIN` from customers would give (Topic 3).
- **D)** Wrong: a join doesn't add the two tables' row counts.

---

## <font color='blue'>Topic 3: Find Who Is Missing</font> `10 min`

> **SQL-025 · Level 3.** Every learner writes a `LEFT JOIN` with an `IS NULL` filter on the right table's key, to list rows that have no match.

> <font color='purple'>**`INNER JOIN` hid Vikram. How do we find the customers who never ordered?**</font>

### <font color='green'>Example: keep every customer</font>

**Predict before running: What will Vikram's `order_id` show?**

```sql
SELECT c.customer_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;
```

**Output**

```
customer_name  order_id
-------------  --------
Ananya Rao     5001
Ananya Rao     5004
Ananya Rao     5013
Rohit Mehra    5002
Rohit Mehra    5007
Fatima Shaikh  5003
Fatima Shaikh  5009
Karthik Iyer   5005
Karthik Iyer   5011
Neha Gupta     5006
Neha Gupta     5012
Arjun Nair     5008
Arjun Nair     5014
Priya Sen      5010
Vikram Joshi   NULL
(15 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2–3** `LEFT JOIN` keeps **every** row of the left table (`customers`), matched or not.
- **Line 4** Same matching rule as before.
- **Line 5** Sorts by customer, so each person's orders sit together.

> <font color='green'>**Result**</font> 15 rows: the 14 orders, plus Vikram with `NULL` for `order_id`, because no order matched him.

### <font color='green'>Extending it: keep only the unmatched</font>

```sql
SELECT c.customer_name, c.signup_date
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

**Output**

```
customer_name  signup_date
-------------  -----------
Vikram Joshi   2026-06-15
(1 row)
```

- **Line 5** Keeps only the rows where the right side found nothing. That is exactly the customers with no orders.

> <font color='green'>**Result**</font> Vikram Joshi signed up on 15 June and has never ordered. That is a name the marketing team can act on.

> <font color='#b45309'>**Common mistake**</font> Writing `WHERE o.order_id = NULL`. Nothing is ever "equal" to `NULL`, so it returns no rows and no error:

```sql
SELECT c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id = NULL;
```

**Output**

```
customer_name
-------------
(0 rows)
```

### <font color='green'>Student try</font> `3 min`

Which products have never been sold? Show `product_id` and `product_name`. This is Question 2 from your Topic 1 plan.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-025: `products` is on the left, and the `IS NULL` test is on the right table's key. Solution:

```sql
SELECT p.product_id, p.product_name
FROM products AS p
LEFT JOIN orders AS o
    ON p.product_id = o.product_id
WHERE o.order_id IS NULL;
```

**Output**

```
product_id  product_name
----------  ----------------
106         Bamboo Floor Mat
(1 row)
```

> **Brief mention (1 min).** `RIGHT JOIN` is a `LEFT JOIN` with the tables swapped, and `FULL OUTER JOIN` keeps unmatched rows from both sides. Most analysts write everything as `LEFT JOIN`.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which query lists customers who have never ordered?

**Options:**
- A) `customers INNER JOIN orders … WHERE o.order_id IS NULL`
- B) `customers LEFT JOIN orders … WHERE o.order_id IS NULL`
- C) `customers LEFT JOIN orders … WHERE o.order_id = NULL`
- D) `orders LEFT JOIN customers … WHERE c.customer_id IS NULL`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `INNER JOIN` already dropped the unmatched customers, so nothing is left to find.
- **B)** Correct: keep all customers, then keep only those where no order matched.
- **C)** Wrong: `= NULL` is never true, so this returns no rows.
- **D)** Wrong: this looks for orders with no customer, which the foreign key already prevents.

---

## <font color='blue'>Topic 4: One-Line Business Summary</font> `10 min`

> **SQL-016 · Level 3.** Every learner writes a one-row summary with `COUNT`, `SUM`, `AVG`, `MIN` and `MAX`, and checks one number by hand.

> <font color='purple'>**The owner asks, "How did July go?" What one row answers that?**</font>

### <font color='green'>Example: summary of delivered orders</font>

**Predict before running: How many delivered orders are there?**

```sql
SELECT COUNT(*)    AS delivered_orders,
       SUM(amount) AS revenue,
       AVG(amount) AS avg_order_value,
       MIN(amount) AS smallest_order,
       MAX(amount) AS largest_order
FROM orders
WHERE status = 'delivered';
```

**Output**

```
delivered_orders  revenue  avg_order_value     smallest_order  largest_order
----------------  -------  ------------------  --------------  -------------
12                19730    1644.1666666666667  650             2400
(1 row)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `COUNT(*)` counts rows. `AS` gives the result column a readable name.
- **Line 2–5** `SUM`, `AVG`, `MIN` and `MAX` each squeeze the `amount` column into one value.
- **Line 7** `WHERE` runs **before** the aggregates, so only delivered orders are summarised.

> <font color='green'>**Result**</font> 12 delivered orders brought in ₹19,730, an average of about ₹1,644 per order.

> <font color="red">**🎯 Instructor Note**</font> Hand-check the control total on screen. All 14 orders add up to ₹23,430. Take away the cancelled ₹1,300 (order 5005) and the returned ₹2,400 (order 5007), and ₹19,730 is left, the same as `revenue`. The next query does that check in SQL.

### <font color='green'>Extending it: check the control total</font>

```sql
SELECT SUM(amount) AS all_orders,
       SUM(amount) - 1300 - 2400 AS minus_cancelled_and_returned
FROM orders;
```

**Output**

```
all_orders  minus_cancelled_and_returned
----------  ----------------------------
23430       19730
(1 row)
```

> <font color='#b45309'>**Common mistake**</font> Trusting a total without checking it. One hand-checked number, such as a total, a count or a maximum, catches a wrong filter or a wrong join before the number reaches the owner.

### <font color='green'>Student try</font> `3 min`

Write a one-row summary of **all 14** orders: the number of orders, the total items sold (`quantity`), and the smallest and largest number of items in one order.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-016: each aggregate is on the right column. Hand check: the quantities 2+4+1+3+2+1+1+2+2+1+2+4+1+3 add to 29. Solution:

```sql
SELECT COUNT(*)      AS orders,
       SUM(quantity) AS items_sold,
       MIN(quantity) AS fewest_items,
       MAX(quantity) AS most_items
FROM orders;
```

**Output**

```
orders  items_sold  fewest_items  most_items
------  ----------  ------------  ----------
14      29          1             4
(1 row)
```

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `SELECT COUNT(*) FROM orders WHERE status = 'returned';` What does it return?

**Options:**
- A) The amount of the returned orders
- B) One row with the number of returned orders
- C) One row per returned order
- D) The number of orders that are not returned

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would be `SUM(amount)`.
- **B)** Correct: `COUNT(*)` collapses the filtered rows into a single number. Here it is 1.
- **C)** Wrong: aggregates return one row, not one per order.
- **D)** Wrong: the `WHERE` keeps only returned orders.

---

## <font color='blue'>Topic 5: Summary per Group</font> `12 min`

> **SQL-018 · Level 3.** Every learner writes a `GROUP BY` query where every non-aggregated column in the `SELECT` also appears in `GROUP BY`.

> <font color='purple'>**One summary row hides the detail. How do we get one row per status, or per category?**</font>

### <font color='green'>Example: orders and value per status</font>

**Predict before running: How many rows will this return?**

```sql
SELECT status,
       COUNT(*)    AS orders,
       SUM(amount) AS total_amount
FROM orders
GROUP BY status;
```

**Output**

```
status     orders  total_amount
---------  ------  ------------
cancelled  1       1300
delivered  12      19730
returned   1       2400
(3 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `status` is not inside an aggregate, so it must be in `GROUP BY`.
- **Line 5** `GROUP BY status` makes one bucket per status value. Each aggregate is calculated inside its own bucket.

> <font color='green'>**Result**</font> 3 rows, one per status. This is the Session 18 "roll-up" written in SQL.

### <font color='green'>Extending it: delivered revenue per category</font>

> <font color='purple'>**Category lives in `products`. Can we group by a column from a joined table?**</font>

```sql
SELECT p.category,
       COUNT(*)      AS orders,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN products AS p
    ON o.product_id = p.product_id
WHERE o.status = 'delivered'
GROUP BY p.category
ORDER BY revenue DESC;
```

**Output**

```
category  orders  revenue
--------  ------  -------
Bedding   5       10800
Decor     5       6650
Bath      2       2280
(3 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–6** The join from Topic 2 brings `category` next to each order.
- **Line 7** Keeps delivered orders only, before grouping.
- **Line 8** One row per category.
- **Line 9** Biggest revenue first. You can sort by the alias `revenue`.

> <font color='green'>**Result**</font> Bedding leads with ₹10,800 from 5 orders, more than Decor and Bath together.

> <font color='#b45309'>**Common mistake**</font> Adding a column that is neither grouped nor aggregated. SQLite runs it and shows an arbitrary `order_id` from each group, which looks like real data:

```sql
SELECT status, order_id, COUNT(*) AS orders
FROM orders
GROUP BY status;
```

**Output**

```
status     order_id  orders
---------  --------  ------
cancelled  5005      1
delivered  5001      12
returned   5007      1
(3 rows)
```

> <font color="red">**🎯 Instructor Note**</font> Point out that one `order_id` per status means nothing here. BigQuery and MySQL (in its default mode) reject this query with an error, because `order_id` is neither grouped nor aggregated. Teach the rule, not SQLite's leniency.

### <font color='green'>Student try</font> `4 min`

Show the delivered revenue **per region**, highest first.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-018: `region` appears in both `SELECT` and `GROUP BY`. The join is to `customers`, not `products`. Solution:

```sql
SELECT c.region,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
GROUP BY c.region
ORDER BY revenue DESC;
```

**Output**

```
region  revenue
------  -------
West    9450
South   5110
North   4520
East    650
(4 rows)
```

> **Brief mention (1 min).** To keep only some groups, for example regions above ₹5,000, you filter **after** grouping with `HAVING`. It is a stretch topic, not one of today's LOs.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which query correctly returns the number of orders per customer?

**Options:**
- A) `SELECT customer_id, COUNT(*) FROM orders;`
- B) `SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id;`
- C) `SELECT customer_id, order_id, COUNT(*) FROM orders GROUP BY customer_id;`
- D) `SELECT COUNT(customer_id) FROM orders;`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: with no `GROUP BY`, everything collapses into one row.
- **B)** Correct: one row per customer, with that customer's count.
- **C)** Wrong: `order_id` is neither grouped nor aggregated.
- **D)** Wrong: this counts all 14 orders in one number.

---

## <font color='blue'>Topic 6: One Question, One Query, One Number</font> `14 min`

> **SQL-033 · Level 3.** Every learner answers a business question in prose with one query that joins, filters and aggregates, and gets the right number.

> <font color='purple'>**Can everything from today fit into one query that a manager can read?**</font>

### <font color='green'>Example: Bedding revenue from the West</font>

Question: *"How much delivered revenue did Bedding products earn from West customers?"*

**Predict before running: Use the plan from Topic 1. Which tables does this need?**

```sql
SELECT SUM(o.amount) AS west_bedding_revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN products  AS p ON o.product_id  = p.product_id
WHERE o.status   = 'delivered'
  AND c.region   = 'West'
  AND p.category = 'Bedding';
```

**Output**

```
west_bedding_revenue
--------------------
7200
(1 row)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The answer is one number, so the `SELECT` holds one aggregate with a clear alias.
- **Line 3–4** Two joins, because the question uses a column from each dimension table: `region` and `category`.
- **Line 5–7** Three filters, joined with `AND`, one per condition in the question.

> <font color='green'>**Result**</font> ₹7,200: orders 5001, 5003 and 5013, each ₹2,400, all from Ananya and Fatima.

> <font color="red">**🎯 Instructor Note**</font> Show the layout rule: one clause per line, aliases on every column. A manager should be able to read the `WHERE` lines and recognise their own question.

> <font color='#b45309'>**Common mistake**</font> Putting the filter on the wrong table's column, for example `WHERE category = 'West'`. The query returns `NULL`, not an error. Each condition belongs to the table that holds that column.

### <font color='green'>Student try</font> `6 min`

*"How much delivered revenue came from customers in the South?"* Write one query that returns one number.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-033: join, filter and aggregate in one query, and a readable alias. Learners should notice that `products` is not needed. Hand check: Karthik's 5011 (₹2,400) plus Arjun's 5008 (₹760) and 5014 (₹1,950); Karthik's 5005 was cancelled. Solution:

```sql
SELECT SUM(o.amount) AS south_revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
  AND c.region = 'South';
```

**Output**

```
south_revenue
-------------
5110
(1 row)
```

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** "Total delivered revenue from Decor products." Which part is **not** needed?

**Options:**
- A) A join to `products`
- B) A join to `customers`
- C) `WHERE o.status = 'delivered'`
- D) `SUM(o.amount)`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `category` lives in `products`, so this join is needed.
- **B)** Correct: nothing in the question is about who bought.
- **C)** Wrong: "delivered" is part of the question.
- **D)** Wrong: "total revenue" is a `SUM`.

---

## <font color='blue'>Closing: Outcome & Summary</font> `10 min`

Back to the problem: which region and which category deserve August's budget, and is there anyone we have failed to sell to? We answer it using each topic once.

> <font color='purple'>**1. Where does each answer live?**</font>

Region is in `customers`, category is in `products`, and revenue is in `orders`. `orders` links to both through its keys (Topic 1).

> <font color='purple'>**2. Which region and which category lead?**</font>

```sql
SELECT c.region,
       COUNT(*)      AS delivered_orders,
       SUM(o.amount) AS revenue
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
GROUP BY c.region
ORDER BY revenue DESC;
```

**Output**

```
region  delivered_orders  revenue
------  ----------------  -------
West    5                 9450
South   3                 5110
North   3                 4520
East    1                 650
(4 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–5** Joins orders to customers (Topic 2).
- **Line 6** Keeps delivered orders only (Topic 6).
- **Line 2–3, 7** Counts and sums per region (Topics 4 and 5).
- **Line 8** Biggest first.

> <font color='purple'>**3. Is anyone missing?**</font>

Yes. Vikram Joshi signed up in June and never ordered, and the Bamboo Floor Mat has never sold (Topic 3).

### <font color='green'>Outcome</font>

| Question | Query pattern | Answer |
|:--|:--|:--|
| Best region | Join + filter + `GROUP BY` region | West, ₹9,450 from 5 orders |
| Best category | Join + filter + `GROUP BY` category | Bedding, ₹10,800 from 5 orders |
| Customers never sold to | `LEFT JOIN … IS NULL` | Vikram Joshi (North) |
| Products never sold | `LEFT JOIN … IS NULL` | Bamboo Floor Mat |

> <font color='green'>**Therefore,**</font> the August budget should go to West customers and Bedding products, which lead their groups by a clear margin. A small win-back offer to Vikram, and a fresh look at the Bamboo Floor Mat, are cheap next steps. Every number here came from one readable query.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: West led with ₹9,450, ahead of South (₹5,110), North (₹4,520) and East (₹650).

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Analyse a schema (SQL-035) | 4 | Before SQL, list the columns, their tables, the join key, and the tables you don't need |
| INNER JOIN (SQL-023) | 3 | `JOIN … ON a.key = b.key`; prefix shared column names; unmatched rows are dropped |
| LEFT JOIN for missing rows (SQL-025) | 3 | Keep the whole left table, then `WHERE right_key IS NULL`; never `= NULL` |
| Aggregates (SQL-016) | 3 | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` give one row; hand-check one number |
| GROUP BY (SQL-018) | 3 | Every non-aggregated column in the `SELECT` goes in `GROUP BY` |
| Join + filter + aggregate (SQL-033) | 3 | One question, one query, one number: one clause per line, with aliases |
| **Practical value** | | These are the queries an analyst runs every week in BigQuery or any warehouse, on the same fact-and-dimension tables |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
