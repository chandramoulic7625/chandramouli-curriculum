# <font color='#1d4ed8'>Lecture Script: SQL on Normalised Tables: Create, Load and Query</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain it; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | DBMS-003 | Write a CREATE TABLE statement declaring a data type for each column | 3 | Apply |
| 2 | SQL-034 | Write an INSERT statement that adds rows to a table | 3 | Apply |
| 3 | DBMS-007 | Explain what a foreign key enforces between two tables | 2 | Understand |
| 4 | SQL-037 | Write UPDATE and DELETE statements restricted by a WHERE clause | 3 | Apply |
| 5 | SQL-001 | Write a SELECT query returning named columns from a single table | 3 | Apply |
| 5 | SQL-005 | Filter rows using comparison operators in a WHERE clause | 3 | Apply |
| 6 | SQL-010 | Write a query that sorts results on multiple columns with mixed ASC and DESC | 3 | Apply |

Not today's LOs, so mention only briefly: how BigQuery differs from the online compiler, normal forms (Session 16), `COUNT(*)` (next session) and `AND` / `OR` in one `WHERE`.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. This batch's sessions are 90 minutes long, so the content below is planned for 78 minutes (about 87%). The remaining 12 minutes are buffer time, so planned content plus buffer makes the full 90 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Build LoomLane's tables | Write a CREATE TABLE statement declaring a data type for each column | 14 |
| 2 | Load the rows | Write an INSERT statement that adds rows to a table | 12 |
| 3 | What the foreign key stops | Explain what a foreign key enforces between two tables | 8 |
| 4 | Fix and remove rows safely | Write UPDATE and DELETE statements restricted by a WHERE clause | 12 |
| 5 | Ask the table questions | Write a SELECT query returning named columns from a single table<br>Filter rows using comparison operators in a WHERE clause | 14 |
| 6 | Rank the results | Write a query that sorts results on multiple columns with mixed ASC and DESC | 8 |
| — | Closing: Outcome & Summary | | 10 |
| | **Planned content** | | **78** |
| — | Buffer: edge cases and doubts, picked by the IM | | 12 |
| | **Total** | | **90** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 3 is short on purpose, because learners only need to explain it. The 12-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

LoomLane is a small online store that sells handloom bedsheets, towels and décor across India. Its owner has kept every customer and order in one spreadsheet, and the sheet keeps breaking: an order points to a customer who isn't there, and someone typed "Deliverd" in the status column.

| Today | Goal |
|:--|:--|
| One spreadsheet that anyone can type anything into | Two linked tables, `customers` and `orders`, that reject bad rows and answer the owner's Monday questions in one query each |

> <font color="red">**🎯 Instructor Note**</font> **Resources for this session:**
> - `data/session1_all_queries_with_solutions.sql`: every query below, in order. It runs top to bottom; the two foreign-key failures are commented out.
> - `data/session1_setup_tables_and_rows.sql`: a catch-up file for late joiners. It builds both tables with the 8 customers and 14 orders (the state after Topic 2).
> - `handout/SQL Session 1 - LoomLane Student Handout.pdf`: the 5 student tries, with no solutions. Share it at the start.
> - `images/01_customers_orders_schema.png`: the two tables and their link, for the screen in Topics 1 and 3.

> <font color="red">**🎯 Instructor Note**</font> The data is invented: 8 customers and 14 July 2026 orders. Next session reuses the same tables and adds a `products` table, so keep the names exactly as written.

---

## <font color='blue'>Problem Statement</font>

Every Monday the owner asks the same things: which orders are still pending, which were the big orders, and who the newest customers are. Today each answer takes 20 minutes of filtering in the spreadsheet.

> <font color='purple'>**Can we rebuild LoomLane's records as SQL tables, and answer each Monday question with one query?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Out of LoomLane's 14 July orders, how many do you think were actually delivered?" Give learners 30 seconds to respond in chat. Reveal 12 in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `CREATE TABLE`, `PRIMARY KEY`, `NOT NULL`, `REFERENCES` | Builds an empty table with a fixed type for each column |
| 2 | `INSERT INTO … (columns) VALUES …` | Adds rows to a table |
| 3 | `FOREIGN KEY` / `REFERENCES` | Stops an order from pointing at a customer who doesn't exist |
| 4 | `UPDATE … SET … WHERE`, `DELETE FROM … WHERE` | Changes or removes only the rows you name |
| 5 | `SELECT col1, col2 FROM …`, `WHERE` with `=`, `<>`, `>`, `>=`, `<`, `<=` | Picks the columns and rows you need |
| 6 | `ORDER BY col1 DESC, col2 ASC` | Sorts by one column, then breaks ties with another |

> <font color='#b45309'>**Watch out for**</font>
> - We practise in an **online SQL compiler** that runs SQLite. It needs `PRAGMA foreign_keys = ON;` once per run, or foreign keys are not checked.
> - Text values go in single quotes: `'delivered'`. Numbers do not.
> - An `UPDATE` or `DELETE` with no `WHERE` changes **every** row.
> - `>` and `>=` differ exactly at the boundary value, and that is where most filter mistakes happen.
> - Most online compilers re-run the whole editor each time. Keep the `CREATE` and `INSERT` lines at the top, so every run starts from the same data.

---

## <font color='blue'>How: Walking Through LoomLane's Tables</font>

```mermaid
flowchart LR
    A["Topic 1<br>Create the tables"] --> B["Topic 2<br>Insert the rows"]
    B --> C["Topic 3<br>What the foreign key stops"]
    C --> D["Topic 4<br>Update and delete safely"]
    D --> E["Topic 5<br>SELECT and WHERE"]
    E --> F["Topic 6<br>ORDER BY"]
    F --> G["Closing<br>The Monday questions"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#dcfce7,stroke:#16a34a
    style G fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the task themselves. The amber box is level 2, where learners only explain.

---

## <font color='blue'>Topic 1: Build LoomLane's Tables</font> `14 min`

> **DBMS-003 · Level 3.** By the end, every learner should have written a `CREATE TABLE` that runs without error and gives each column a sensible type.

> <font color='purple'>**You have already run SQL in BigQuery. Why are we writing it in an online compiler today?**</font>

> **Brief mention (3 min).** Put this table on screen. BigQuery is a cloud data warehouse, built for scanning huge tables. For learning to *build* and *change* tables, an online compiler is faster: nothing to sign in to, and every statement runs. The SELECT, WHERE and ORDER BY you write today work the same way in BigQuery.

| | BigQuery (what you saw) | Online SQL compiler (what we use now) |
|:--|:--|:--|
| What it is | A cloud data warehouse for very large tables | A small database that runs in the browser |
| Table names | `project.dataset.orders` | `orders` |
| Free Sandbox allows `INSERT` / `UPDATE` / `DELETE`? | No. They need a billing account | Yes |
| Foreign keys | Declared, but marked `NOT ENFORCED` | Enforced (after `PRAGMA foreign_keys = ON;`) |
| Good for | Querying data that already exists | Learning to create, load and change tables |

### <font color='green'>Example: create the customers table</font>

**Predict before running: The table has no rows yet. What will the SELECT show?**

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city          VARCHAR(40),
    region        VARCHAR(10) NOT NULL,
    signup_date   DATE
);

SELECT * FROM customers;
```

**Output**

```
customer_id  customer_name  city  region  signup_date
-----------  -------------  ----  ------  -----------
(0 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Turns on foreign-key checks in SQLite. Leave it out in MySQL, where they are always on.
- **Line 3** Names the table. One table holds one kind of thing, here customers.
- **Line 4** `INTEGER PRIMARY KEY`: a whole number that must be unique for every customer.
- **Line 5** `VARCHAR(60)` is text up to 60 characters. `NOT NULL` means a name is required.
- **Line 6–7** City may be blank, but region may not.
- **Line 8** `DATE` holds a date written as `'YYYY-MM-DD'`.
- **Line 11** Reads the table back: the columns exist, and there are no rows.

> <font color='green'>**Result**</font> The table exists with five typed columns and 0 rows. A table is created once; rows are added afterwards.

### <font color='green'>Extending it: create the orders table, linked to customers</font>

> <font color='purple'>**An order belongs to a customer. How does the orders table say that?**</font>

```sql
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
```

**Output**

```
order_id  order_date  customer_id  product_id  quantity  amount  status
--------  ----------  -----------  ----------  --------  ------  ------
(0 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** `REFERENCES customers(customer_id)` makes `customer_id` a **foreign key**: every value must already exist in `customers`. Topic 3 shows what it blocks.
- **Line 5** `product_id` is stored now; the `products` table arrives next session.
- **Line 7** `amount` is in whole rupees, so `INTEGER` is enough.

> <font color='green'>**Result**</font> Two empty tables, linked by `customer_id`. This is the normalised design from Session 16: customer details are stored once, not repeated on every order.

> <font color='#b45309'>**Common mistake**</font> Storing numbers as text, for example `amount VARCHAR(10)`. Text is compared character by character, so `'900'` counts as bigger than `'2400'`, and `WHERE amount > 1000` wrongly returns the 900 and 650 orders.

### <font color='green'>Student try</font> `4 min`

LoomLane also needs a `products` table: a product number, a product name that is always required, a category, and a price in whole rupees. Write the `CREATE TABLE` and read it back with `SELECT *`.

> <font color="red">**🎯 Instructor Note**</font> This checks DBMS-003: a type on every column, a primary key, and the statement running without error. Accept `TEXT` for `VARCHAR`. Solution:

```sql
CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category     VARCHAR(20),
    unit_price   INTEGER
);

SELECT * FROM products;
```

**Output**

```
product_id  product_name  category  unit_price
----------  ------------  --------  ----------
(0 rows)
```

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which column definition best fits a customer's sign-up date?

**Options:**
- A) `signup_date INTEGER`
- B) `signup_date VARCHAR(5)`
- C) `signup_date DATE`
- D) `signup_date PRIMARY KEY`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: a date is not a whole number, and `20260114` cannot be compared as a date.
- **B)** Wrong: `'2026-01-14'` is 10 characters, so it would not even fit.
- **C)** Correct: `DATE` stores `'YYYY-MM-DD'` values, which sort and compare in date order.
- **D)** Wrong: this gives no type, and two customers can sign up on the same day, so it can't be unique.

---

## <font color='blue'>Topic 2: Load the Rows</font> `12 min`

> **SQL-034 · Level 3.** Every learner writes an `INSERT` that lists its columns, supplies every `NOT NULL` column, and adds the rows without error.

> <font color='purple'>**The tables are empty. How do the spreadsheet's rows get in?**</font>

### <font color='green'>Example: insert the 8 customers</font>

**Predict before running: How many rows will the SELECT return?**

```sql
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
```

**Output**

```
customer_id  customer_name  city     region  signup_date
-----------  -------------  -------  ------  -----------
1            Ananya Rao     Pune     West    2026-01-14
2            Rohit Mehra    Delhi    North   2026-02-03
3            Fatima Shaikh  Mumbai   West    2026-02-20
4            Karthik Iyer   Chennai  South   2026-03-11
5            Neha Gupta     Lucknow  North   2026-03-29
6            Arjun Nair     Kochi    South   2026-04-08
7            Priya Sen      Kolkata  East    2026-05-02
8            Vikram Joshi   NULL     North   2026-06-15
(8 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Lists the five columns, in the order the values will follow.
- **Line 2–9** One bracket per row, separated by commas. Text and dates are in single quotes.
- **Line 9** Vikram didn't give a city, so it is `NULL` (blank). That is allowed, because `city` is not `NOT NULL`.
- **Line 11** Reads all 8 rows back.

> <font color='green'>**Result**</font> 8 customers, one row each. Vikram's city shows `NULL`.

### <font color='green'>Extending it: insert the 14 July orders</font>

```sql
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
```

**Output**

```
order_id  order_date  customer_id  product_id  quantity  amount  status
--------  ----------  -----------  ----------  --------  ------  ---------
5001      2026-07-02  1            101         2         2400    delivered
5002      2026-07-03  2            104         4         1520    delivered
5003      2026-07-05  3            105         1         2400    delivered
5004      2026-07-08  1            102         3         1350    delivered
5005      2026-07-10  4            103         2         1300    cancelled
5006      2026-07-12  5            101         1         1200    delivered
5007      2026-07-15  2            105         1         2400    returned
5008      2026-07-18  6            104         2         760     delivered
5009      2026-07-20  3            102         2         900     delivered
5010      2026-07-22  7            103         1         650     delivered
5011      2026-07-25  4            101         2         2400    delivered
5012      2026-07-27  5            102         4         1800    pending
5013      2026-07-29  1            105         1         2400    delivered
5014      2026-07-30  6            103         3         1950    delivered
(14 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Seven columns, matching the seven values in each row.
- **Line 2–15** Every `customer_id` (1 to 7) already exists in `customers`, so the foreign key accepts each row.

> <font color='green'>**Result**</font> 14 orders loaded. Customer 8, Vikram, has no orders yet. Next session uses that.

> <font color='#b45309'>**Common mistake**</font> Leaving out the column list: `INSERT INTO customers VALUES (...)`. It works only while the values follow the table's exact column order, and it breaks silently when someone adds a column later. Always name the columns.

### <font color='green'>Student try</font> `4 min`

Load three products into your `products` table, then read the table back:

| product_id | product_name | category | unit_price |
|:-:|:--|:--|:-:|
| 101 | Cotton Bedsheet | Bedding | 1200 |
| 104 | Khadi Bath Towel | Bath | 380 |
| 106 | Bamboo Floor Mat | Decor | 900 |

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-034: the column list matches the order of the values, and `product_name` (the `NOT NULL` column) is supplied. Solution:

```sql
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
    (101, 'Cotton Bedsheet',  'Bedding', 1200),
    (104, 'Khadi Bath Towel', 'Bath',     380),
    (106, 'Bamboo Floor Mat', 'Decor',    900);

SELECT * FROM products;
```

**Output**

```
product_id  product_name      category  unit_price
----------  ----------------  --------  ----------
101         Cotton Bedsheet   Bedding   1200
104         Khadi Bath Towel  Bath      380
106         Bamboo Floor Mat  Decor     900
(3 rows)
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `customer_name` is `NOT NULL`. What happens with `INSERT INTO customers (customer_id, region) VALUES (9, 'East');`?

**Options:**
- A) The row is added with an empty name
- B) The insert fails, because the required name is missing
- C) The row is added and the name is filled in later automatically
- D) The insert works, because `customer_id` is the only required column

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `NOT NULL` exists to stop exactly this.
- **B)** Correct: the database rejects any row that leaves a `NOT NULL` column empty.
- **C)** Wrong: SQL never fills in a missing value for you, unless the column has a `DEFAULT`.
- **D)** Wrong: every `NOT NULL` column is required, not only the key.

---

## <font color='blue'>Topic 3: What the Foreign Key Stops</font> `8 min`

> **DBMS-007 · Level 2.** Learners must be able to say which insert and which delete a foreign key blocks, and why. They do not need to write this code.

> <font color='purple'>**In the spreadsheet, an order once pointed at a customer who didn't exist. Can that happen here?**</font>

### <font color='green'>Example: try to break the link</font>

**Predict before running: Will either statement succeed?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. Run the two statements one at a time, so the room sees each error.

```sql
INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, amount, status)
VALUES (5015, '2026-07-31', 42, 101, 1, 1200, 'pending');
```

**Output**

```
Error: FOREIGN KEY constraint failed
```

```sql
DELETE FROM customers WHERE customer_id = 3;
```

**Output**

```
Error: FOREIGN KEY constraint failed
```

#### <font color='#c2410c'>Code Explanation</font>

- **First statement** Tries to add an order for customer 42. There is no customer 42, so it is refused.
- **Second statement** Tries to delete Fatima (customer 3). Orders 5003 and 5009 still point to her, so it is refused.

> <font color='green'>**Result**</font> Both are blocked. The foreign key keeps every order attached to a real customer, from both sides.

### <font color='green'>Say it in two sentences</font>

| Action | Blocked? | Why |
|:--|:-:|:--|
| Insert an order for a customer who doesn't exist (42) | Yes | The order would point at nothing |
| Delete a customer who still has orders (3) | Yes | Their orders would be left pointing at nothing |
| Delete a customer with no orders (8) | No | Nothing points at Vikram |

> <font color='green'>**The explanation learners should be able to give**</font> A foreign key says that every `customer_id` in `orders` must exist in `customers`. So the database refuses any insert or delete that would leave an order pointing at a missing customer, an **orphaned row**.

> **Brief mention (1 min).** In BigQuery, keys are declared `NOT ENFORCED`. The warehouse trusts the data that is loaded and uses the keys only to plan joins. That's why the checks happen in the source database, the kind we built today.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to give this explanation in their own words. Don't spend longer; Topic 4 changes data for real.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `orders.customer_id` references `customers.customer_id`. Which statement will the database block?

**Options:**
- A) Adding a new customer with no orders
- B) Adding an order for customer 7, who exists
- C) Deleting customer 1, who has three orders
- D) Deleting order 5010

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: a customer without orders breaks nothing.
- **B)** Wrong: customer 7 exists, so the link is valid.
- **C)** Correct: orders 5001, 5004 and 5013 would become orphans, so the delete is refused.
- **D)** Wrong: deleting an order leaves no other row pointing at nothing.

---

## <font color='blue'>Topic 4: Fix and Remove Rows Safely</font> `12 min`

> **SQL-037 · Level 3.** Every learner writes an `UPDATE` and a `DELETE` that each have a `WHERE`, and confirms that only the intended rows changed.

> <font color='purple'>**Order 5012 has now been delivered. How do we change one cell without touching the other 13 orders?**</font>

### <font color='green'>Example: preview, then update</font>

**Predict before running: How many rows should the first SELECT return?**

```sql
SELECT order_id, status FROM orders WHERE order_id = 5012;
```

**Output**

```
order_id  status
--------  -------
5012      pending
(1 row)
```

```sql
UPDATE orders
SET status = 'delivered'
WHERE order_id = 5012;

SELECT order_id, status FROM orders WHERE order_id = 5012;
```

**Output**

```
order_id  status
--------  ---------
5012      delivered
(1 row)
```

#### <font color='#c2410c'>Code Explanation</font>

- **First block** Runs a `SELECT` with the same `WHERE` first. One row back means the `UPDATE` will change one row.
- **Line 1–3** `UPDATE` names the table, `SET` gives the new value, and `WHERE` limits it to order 5012.
- **Line 5** Reads the row again to confirm the change.

> <font color='green'>**Result**</font> Only order 5012 changed, from `pending` to `delivered`.

### <font color='green'>Extending it: remove a test order</font>

> <font color='purple'>**A staff member typed in a test order, 5099. How do we remove it, and only it?**</font>

```sql
INSERT INTO orders (order_id, order_date, customer_id, product_id, quantity, amount, status)
VALUES (5099, '2026-07-31', 1, 101, 1, 1, 'test');

DELETE FROM orders
WHERE order_id = 5099;

SELECT order_id, status FROM orders WHERE order_id >= 5012;
```

**Output**

```
order_id  status
--------  ---------
5012      delivered
5013      delivered
5014      delivered
(3 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Adds the mistaken test order, so there is something to delete.
- **Line 4–5** `DELETE FROM` removes whole rows, and `WHERE` picks only order 5099.
- **Line 7** Shows the last orders: 5099 is gone, and 5012 to 5014 are untouched.

> <font color='green'>**Result**</font> The test order is gone, and the 14 real orders remain.

> <font color='#b45309'>**Common mistake**</font> Forgetting the `WHERE`. `UPDATE orders SET status = 'delivered';` marks **all 14** orders delivered, and `DELETE FROM orders;` empties the table. There is no undo button. Run a `SELECT` with the same `WHERE` first.

### <font color='green'>Student try</font> `4 min`

In your `products` table: the Bamboo Floor Mat's price rises to 950, and the Khadi Bath Towel is discontinued. Make both changes, then read the table back.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-037: each statement has a `WHERE` on `product_id`, and exactly one row is changed by each. Accept a `WHERE` on `product_name` too, but point out that the key is safer, because names can repeat. Solution:

```sql
UPDATE products SET unit_price = 950 WHERE product_id = 106;
DELETE FROM products WHERE product_id = 104;

SELECT * FROM products;
```

**Output**

```
product_id  product_name      category  unit_price
----------  ----------------  --------  ----------
101         Cotton Bedsheet   Bedding   1200
106         Bamboo Floor Mat  Decor     950
(2 rows)
```

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `UPDATE orders SET status = 'cancelled';` do?

**Options:**
- A) Cancels the most recent order only
- B) Asks which rows to cancel before running
- C) Fails, because a `WHERE` is required
- D) Marks every order in the table as cancelled

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: SQL has no idea of "most recent" unless you write it into a `WHERE`.
- **B)** Wrong: SQL never asks. It runs exactly what you wrote.
- **C)** Wrong: `WHERE` is optional, which is what makes this dangerous.
- **D)** Correct: without a `WHERE`, the change applies to all rows.

---

## <font color='blue'>Topic 5: Ask the Table Questions</font> `14 min`

> **SQL-001, SQL-005 · Level 3.** Every learner writes a `SELECT` that names its columns (no `SELECT *`) and a `WHERE` that uses the right operator at the boundary.

> <font color='purple'>**The owner doesn't want every column of every order. How do we ask for just what they need?**</font>

### <font color='green'>Example: three named columns</font>

**Predict before running: How many rows and how many columns?**

```sql
SELECT order_id, order_date, amount
FROM orders;
```

**Output**

```
order_id  order_date  amount
--------  ----------  ------
5001      2026-07-02  2400
5002      2026-07-03  1520
5003      2026-07-05  2400
5004      2026-07-08  1350
5005      2026-07-10  1300
5006      2026-07-12  1200
5007      2026-07-15  2400
5008      2026-07-18  760
5009      2026-07-20  900
5010      2026-07-22  650
5011      2026-07-25  2400
5012      2026-07-27  1800
5013      2026-07-29  2400
5014      2026-07-30  1950
(14 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Names the three columns to show, in the order they should appear.
- **Line 2** Says which table to read.

> <font color='green'>**Result**</font> All 14 rows, but only 3 of the 7 columns. Naming columns keeps results readable, and it keeps them stable when the table gains new columns.

### <font color='green'>Extending it: filter rows with WHERE</font>

> <font color='purple'>**"Show me the big orders, 2,400 rupees or more." Is that `>` or `>=`?**</font>

```sql
SELECT order_id, amount
FROM orders
WHERE amount > 2400;
```

**Output**

```
order_id  amount
--------  ------
(0 rows)
```

```sql
SELECT order_id, amount
FROM orders
WHERE amount >= 2400;
```

**Output**

```
order_id  amount
--------  ------
5001      2400
5003      2400
5007      2400
5011      2400
5013      2400
(5 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **First query** `> 2400` means strictly more than 2400. No order is above 2400, so it returns nothing.
- **Second query** `>= 2400` includes 2400 itself, which is what "2,400 or more" means.

> <font color='green'>**Result**</font> One character changes the answer from 0 orders to 5. Read the boundary word: "or more" means `>=`, and "more than" means `>`.

```sql
SELECT order_id, order_date, status
FROM orders
WHERE status <> 'delivered';
```

**Output**

```
order_id  order_date  status
--------  ----------  ---------
5005      2026-07-10  cancelled
5007      2026-07-15  returned
(2 rows)
```

- **Line 3** `<>` means "not equal to". Text is compared in single quotes, and the spelling must match exactly.

> <font color='#b45309'>**Common mistake**</font> Writing `WHERE status = Delivered` without quotes, or with a capital D. Without quotes SQL looks for a column called Delivered. With a capital D it matches no row, because `'Delivered'` and `'delivered'` are different text.

### <font color='green'>Student try</font> `5 min`

Write three queries. Each must name its columns: `order_id` plus the column you filter on.

1. Orders where the customer bought **at least 3** items.
2. Orders placed **before 10 July 2026**.
3. Orders worth **less than 1,000** rupees.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-001 and SQL-005: named columns, and the right operator at each boundary. "At least 3" is `>= 3`, and "before 10 July" is `< '2026-07-10'`, which leaves out 10 July itself. Solution:

```sql
SELECT order_id, quantity FROM orders WHERE quantity >= 3;
```

**Output**

```
order_id  quantity
--------  --------
5002      4
5004      3
5012      4
5014      3
(4 rows)
```

```sql
SELECT order_id, order_date FROM orders WHERE order_date < '2026-07-10';
```

**Output**

```
order_id  order_date
--------  ----------
5001      2026-07-02
5002      2026-07-03
5003      2026-07-05
5004      2026-07-08
(4 rows)
```

```sql
SELECT order_id, amount FROM orders WHERE amount < 1000;
```

**Output**

```
order_id  amount
--------  ------
5008      760
5009      900
5010      650
(3 rows)
```

> **Brief mention (1 min).** To combine two conditions, such as "delivered **and** at least 2,000", you join them with `AND`. We use it once in the Closing; it is not one of today's LOs.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** The owner asks for "orders of more than 2 items". Which `WHERE` is right?

**Options:**
- A) `WHERE quantity >= 2`
- B) `WHERE quantity > 2`
- C) `WHERE quantity = 2`
- D) `WHERE quantity <> 2`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this includes orders of exactly 2, which are not "more than 2".
- **B)** Correct: "more than 2" means strictly greater, so 3 and 4 qualify and 2 does not.
- **C)** Wrong: this keeps only orders of exactly 2.
- **D)** Wrong: this also keeps orders of 1.

---

## <font color='blue'>Topic 6: Rank the Results</font> `8 min`

> **SQL-010 · Level 3.** Every learner sorts on two columns with different directions, and explains where the tie-break applies.

> <font color='purple'>**Five orders are worth exactly 2,400. Who comes first on the leaderboard?**</font>

### <font color='green'>Example: biggest orders first, ties by order number</font>

**Predict before running: Which five orders share first place, and in what order?**

```sql
SELECT order_id, amount, order_date
FROM orders
ORDER BY amount DESC, order_id ASC;
```

**Output**

```
order_id  amount  order_date
--------  ------  ----------
5001      2400    2026-07-02
5003      2400    2026-07-05
5007      2400    2026-07-15
5011      2400    2026-07-25
5013      2400    2026-07-29
5014      1950    2026-07-30
5012      1800    2026-07-27
5002      1520    2026-07-03
5004      1350    2026-07-08
5005      1300    2026-07-10
5006      1200    2026-07-12
5009      900     2026-07-20
5008      760     2026-07-18
5010      650     2026-07-22
(14 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Sorts by `amount` from high to low (`DESC`). Where amounts tie, it sorts those rows by `order_id` from low to high (`ASC`).

> <font color='green'>**Result**</font> The five 2,400 orders come first, as 5001, 5003, 5007, 5011 and 5013. The second column only decides order **within** a tie.

### <font color='green'>Extending it: where does a blank go?</font>

```sql
SELECT customer_name, city
FROM customers
ORDER BY city ASC;
```

**Output**

```
customer_name  city
-------------  -------
Vikram Joshi   NULL
Karthik Iyer   Chennai
Rohit Mehra    Delhi
Arjun Nair     Kochi
Priya Sen      Kolkata
Neha Gupta     Lucknow
Fatima Shaikh  Mumbai
Ananya Rao     Pune
(8 rows)
```

- Vikram's `NULL` city comes **first** in an ascending sort here. SQLite and MySQL put `NULL` first in `ASC` and last in `DESC`. Some databases do the opposite, so check before you rely on it.

> <font color='#b45309'>**Common mistake**</font> Writing `ORDER BY amount, order_id DESC` and expecting both columns to be descending. Each column takes its own direction, and the default is `ASC`, so here only `order_id` is descending.

### <font color='green'>Student try</font> `3 min`

List customers by region A to Z. Within each region, show the **newest** sign-up first. Show `customer_name`, `region` and `signup_date`.

> <font color="red">**🎯 Instructor Note**</font> This checks SQL-010: the tie-break order and the mixed directions. Within North, Vikram (June) must come before Neha (March) and Rohit (February). Solution:

```sql
SELECT customer_name, region, signup_date
FROM customers
ORDER BY region ASC, signup_date DESC;
```

**Output**

```
customer_name  region  signup_date
-------------  ------  -----------
Priya Sen      East    2026-05-02
Vikram Joshi   North   2026-06-15
Neha Gupta     North   2026-03-29
Rohit Mehra    North   2026-02-03
Arjun Nair     South   2026-04-08
Karthik Iyer   South   2026-03-11
Fatima Shaikh  West    2026-02-20
Ananya Rao     West    2026-01-14
(8 rows)
```

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `ORDER BY region ASC, signup_date DESC`. Which statement is true?

**Options:**
- A) The whole result is sorted by `signup_date`, newest first
- B) `signup_date` only orders rows that share the same region
- C) Both columns are sorted A to Z
- D) The query fails, because the two directions conflict

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: region decides first. Dates are compared only inside a region.
- **B)** Correct: the second column breaks ties left by the first.
- **C)** Wrong: `signup_date` has its own `DESC`.
- **D)** Wrong: mixing directions is allowed and common.

---

## <font color='blue'>Closing: Outcome & Summary</font> `10 min`

Back to the problem: can LoomLane's records live in SQL tables and answer the Monday questions in one query each? We answer it using each topic once.

> <font color='purple'>**1. Are the records safe from bad rows?**</font>

Yes. The tables have types and required columns (Topic 1), the rows went in with named columns (Topic 2), and the foreign key refused an order for customer 42 and a delete of Fatima (Topic 3).

> <font color='purple'>**2. Can we correct the data without damage?**</font>

Yes. Order 5012 changed and test order 5099 went, one row each, because every `UPDATE` and `DELETE` had a `WHERE` (Topic 4).

> <font color='purple'>**3. Can we answer a Monday question in one query?**</font>

"Which delivered orders were worth 2,000 or more, biggest first?"

```sql
SELECT order_id, order_date, amount
FROM orders
WHERE status = 'delivered' AND amount >= 2000
ORDER BY amount DESC, order_date ASC;
```

**Output**

```
order_id  order_date  amount
--------  ----------  ------
5001      2026-07-02  2400
5003      2026-07-05  2400
5011      2026-07-25  2400
5013      2026-07-29  2400
(4 rows)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Named columns from one table (Topic 5).
- **Line 3** Two filters joined with `AND`: delivered, and 2,000 or more (Topic 5).
- **Line 4** Biggest first; ties by the earliest date (Topic 6).

### <font color='green'>Outcome</font>

```sql
SELECT order_id, status FROM orders WHERE status <> 'delivered';
```

**Output**

```
order_id  status
--------  ---------
5005      cancelled
5007      returned
(2 rows)
```

| Monday question | Spreadsheet | SQL |
|:--|:--|:--|
| Which orders were not delivered? | Filter, copy, check by eye | 1 query: 2 orders (5005 cancelled, 5007 returned) |
| Which delivered orders were 2,000 or more? | Sort and scroll | 1 query: 4 orders |
| Can an order point at a missing customer? | Yes, nothing stops it | No, the foreign key refuses it |

> <font color='green'>**Therefore,**</font> two linked tables with types and keys turn LoomLane's breakable spreadsheet into records that reject bad rows. With `SELECT`, `WHERE` and `ORDER BY`, each Monday question becomes one query that takes seconds, not 20 minutes.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: 12 of the 14 July orders were delivered, after order 5012 was updated.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| CREATE TABLE with types (DBMS-003) | 3 | A type on every column, a `PRIMARY KEY`, and `NOT NULL` for required columns |
| INSERT rows (SQL-034) | 3 | Always list the columns; supply every `NOT NULL` column |
| What a foreign key enforces (DBMS-007) | 2 | It refuses inserts and deletes that would leave an order pointing at a missing customer |
| UPDATE and DELETE with WHERE (SQL-037) | 3 | Preview with a `SELECT` using the same `WHERE`; no `WHERE` means every row |
| SELECT named columns (SQL-001) | 3 | Name the columns you need instead of `SELECT *` |
| WHERE with comparisons (SQL-005) | 3 | "or more" is `>=`, "more than" is `>`; text in single quotes, exact spelling |
| ORDER BY on two columns (SQL-010) | 3 | The second column only breaks ties; each column has its own `ASC` or `DESC` |
| **Practical value** | | The same `SELECT`, `WHERE` and `ORDER BY` run in BigQuery; today you also learned to build and change the tables they read |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here. Tell learners to save today's editor contents: next session starts from the same `customers` and `orders` tables, plus a full `products` table.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
