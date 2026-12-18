# Joining and Summarising Tables for Analysis

**LoomLane practice handout** · 6 tasks

Paste the **starter script** from the chat at the top of the online SQL compiler and keep it there all session. It creates `customers`, `products` and `orders` and loads LoomLane's July data.

## The tables

<p align="center"><img src="../images/01_loomlane_star_schema.png" width="100%"></p>

## Your tasks

Write each answer in the compiler, run it, and check the result before the instructor reveals the solution.

### Task 1 · Read the Map Before the Query (4 min)

For each question, write the plan: columns, tables, join key, and any table **not** needed. Write no SQL yet.

1. Which South customers placed orders, and for how much?
2. Which products have never been sold?
3. What is the total value of the cancelled orders?

**My plan:**

| Q | Columns | Tables | Join key | Not needed |
|:-:|:--|:--|:--|:--|
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |

### Task 2 · Put Names on the Orders (4 min)

Show every order with the product's name and category: `order_id`, `product_name`, `category` and `amount`.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 3 · Find Who Is Missing (3 min)

Which products have never been sold? Show `product_id` and `product_name`. This is Question 2 from your Topic 1 plan.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 4 · One-Line Business Summary (3 min)

Write a one-row summary of **all 14** orders: the number of orders, the total items sold (`quantity`), and the smallest and largest number of items in one order.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 5 · Summary per Group (4 min)

Show the delivered revenue **per region**, highest first.

**My query:**

```sql



```

**What I got:** ______________________________________________

### Task 6 · One Question, One Query, One Number (6 min)

*"How much delivered revenue came from customers in the South?"* Write one query that returns one number.

**My query:**

```sql



```

**What I got:** ______________________________________________

## Rules to keep

- Plan first: columns, tables, join key, and the tables you don't need.
- Prefix shared column names: `o.customer_id`, `c.customer_id`.
- Find missing matches with `IS NULL`, never `= NULL`.
- Every non-aggregated column in the `SELECT` goes in `GROUP BY`.
- Check one number by hand before you trust the result.
