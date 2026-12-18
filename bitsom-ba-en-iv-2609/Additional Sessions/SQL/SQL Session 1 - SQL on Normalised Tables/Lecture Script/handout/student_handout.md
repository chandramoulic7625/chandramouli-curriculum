# SQL on Normalised Tables: Create, Load and Query

**LoomLane practice handout** · 5 tasks

Today you build LoomLane's `customers` and `orders` tables in the **online SQL compiler**, load them, and ask them questions. Keep every statement in one editor, so each run starts from the same tables. Missed a step? Paste `session1_setup_tables_and_rows.sql` (shared in chat) and carry on from Topic 3.

## The tables

<p align="center"><img src="../images/01_customers_orders_schema.png" width="100%"></p>

## Your tasks

Write each answer in the compiler, run it, and check the result before the instructor reveals the solution.

### Task 1 · Build LoomLane's Tables (4 min)

LoomLane also needs a `products` table: a product number, a product name that is always required, a category, and a price in whole rupees. Write the `CREATE TABLE` and read it back with `SELECT *`.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 2 · Load the Rows (4 min)

Load three products into your `products` table, then read the table back:

| product_id | product_name | category | unit_price |
|:-:|:--|:--|:-:|
| 101 | Cotton Bedsheet | Bedding | 1200 |
| 104 | Khadi Bath Towel | Bath | 380 |
| 106 | Bamboo Floor Mat | Decor | 900 |

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 3 · Fix and Remove Rows Safely (4 min)

In your `products` table: the Bamboo Floor Mat's price rises to 950, and the Khadi Bath Towel is discontinued. Make both changes, then read the table back.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 4 · Ask the Table Questions (5 min)

Write three queries. Each must name its columns: `order_id` plus the column you filter on.

1. Orders where the customer bought **at least 3** items.
2. Orders placed **before 10 July 2026**.
3. Orders worth **less than 1,000** rupees.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 5 · Rank the Results (3 min)

List customers by region A to Z. Within each region, show the **newest** sign-up first. Show `customer_name`, `region` and `signup_date`.

**My query:**

```sql



```

**What I got:** ______________________________________________

## Rules to keep

- Text goes in single quotes: `'delivered'`.
- `UPDATE` and `DELETE` always get a `WHERE`. Run a `SELECT` with the same `WHERE` first.
- Name your columns instead of `SELECT *`.
- `>=` includes the boundary value; `>` does not.
