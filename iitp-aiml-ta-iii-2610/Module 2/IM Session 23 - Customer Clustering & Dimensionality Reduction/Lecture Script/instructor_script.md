# <font color='#1d4ed8'>Lecture Script: Customer Clustering & Dimensionality Reduction</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 5 (Evaluate)**: learners make a choice against a rule declared beforehand, and defend it. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners classify or interpret in their own words; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | MLFOUND-002 | Classify a described problem as supervised, unsupervised or reinforcement learning | 2 | Understand |
| 2 | UNSUP-003 | Cluster a scaled numeric dataset into k groups using k-means | 3 | Apply |
| 3 | UNSUP-004 | Select k where the marginal drop in inertia falls below a stated fraction of the previous drop | 5 | Evaluate |
| 4 | UNSUP-010 | Interpret cluster centroids as segment profiles described in business terms | 2 | Understand |
| 5 | UNSUP-026 | Apply PCA to reduce a feature set to a stated number of components | 3 | Apply |
| 6 | UNSUP-027 | Select the number of principal components, justifying by cumulative explained variance | 5 | Evaluate |

Not today's LOs, so mention only briefly: silhouette scores, DBSCAN and hierarchical clustering, what PCA's components are made of (loadings), and reinforcement learning beyond one line.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | No label to predict: what kind of problem is this? | Classify a described problem as supervised, unsupervised or reinforcement learning | 10 |
| 2 | Group customers with k-means | Cluster a scaled numeric dataset into k groups using k-means | 20 |
| 3 | How many groups? A declared elbow rule | Select k where the marginal drop in inertia falls below a stated fraction of the previous drop | 20 |
| 4 | Name the segments | Interpret cluster centroids as segment profiles described in business terms | 12 |
| 5 | Squeeze five features into two with PCA | Apply PCA to reduce a feature set to a stated number of components | 16 |
| 6 | How many components to keep? | Select the number of principal components, justifying by cumulative explained variance | 14 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 3 and 6 are the session's level 5 LOs. In both, the rule (a fraction, a threshold) is declared **before** the numbers are read; that's what the LO marks. Topics 1 and 4 are level 2 and short on purpose. Every level 3+ topic has a student try on a second feature set (`try_features`), so the demo variables stay untouched. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Same invented 120-order Patna food-delivery dataset as Sessions 21 and 22 (`data/patna_orders_full.csv`). Until now every model predicted a label: will this order be cancelled? Today the marketing team asks a different question: what **kinds** of customers do we have?

| Today | Goal |
|:--|:--|
| 120 order rows from 23 customers, and no column that says "customer type" | Customers grouped into a justified number of segments, each named in business terms, and shown on one 2-D chart |

> <font color="red">**🎯 Instructor Note**</font> Per-customer features are built with `groupby` + `agg`, as in Session 18 (`patna_orders_full.csv` has no order time, so recency is left out today). Scaling uses `StandardScaler`, as in Session 17. Outputs are from scikit-learn 1.10 and pandas 2.3; with `random_state=42` and `n_init=10`, they should match in Colab.

---

## <font color='blue'>Problem Statement</font>

Marketing has budget for one campaign per customer group. Today they send the same 20%-off coupon to all 23 customers.

> <font color='purple'>**Without any label telling us who is who, how do we find the natural customer groups, decide how many there are, and describe each one so marketing can act?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "How many distinct customer groups do you think 23 food-delivery customers fall into?" Options: 2 / 3 / 4 / 5 or more. Give learners 30 seconds. Reveal in the Closing (3, by a rule declared in advance).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | A target-signal test | Is there a label? Then supervised. No label? Unsupervised. Rewards from actions? Reinforcement |
| 2 | `StandardScaler`, `KMeans(n_clusters, random_state)` | Scale first, then group rows by distance |
| 3 | `.inertia_`, drops between k values, a declared fraction | Pick k by a rule set before reading the curve |
| 4 | `groupby("segment").mean()` | Read each cluster's average customer in rupees and orders |
| 5 | `PCA(n_components=2)` | Turn 5 scaled features into 2 new axes |
| 6 | `explained_variance_ratio_.cumsum()` | Keep enough components to pass a declared threshold |

> <font color='#b45309'>**Watch out for**</font>
> - k-means uses distance, so an unscaled column in rupees swamps a column in item counts. **Scale first.**
> - Cluster numbers (0, 1, 2) are arbitrary labels, not rankings.
> - Declare the elbow fraction and the variance threshold **before** looking at the numbers, or the "rule" just confirms a guess.
> - PCA also needs standardised inputs, for the same reason as k-means.

---

## <font color='blue'>How: From Orders to Named Segments on One Chart</font>

```mermaid
flowchart LR
    A["Topic 1<br>Supervised or unsupervised?"] --> B["Topic 2<br>Scale + k-means"]
    B --> C["Topic 3<br>Choose k by rule"]
    C --> D["Topic 4<br>Name the segments"]
    D --> E["Topic 5<br>PCA to 2 components"]
    E --> G["Topic 6<br>Choose components by rule"]
    G --> F["Closing<br>Three campaigns"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#ede9fe,stroke:#7c3aed
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#dcfce7,stroke:#16a34a
    style G fill:#ede9fe,stroke:#7c3aed
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber is level 2 (classify or interpret only), green is level 3 (learners code it), and purple is level 5 (learners decide by a declared rule and defend it).

---

## <font color='blue'>Topic 1: No Label to Predict: What Kind of Problem Is This?</font> `10 min`

> **MLFOUND-002 · Level 2.** Learners must be able to label a described problem as supervised, unsupervised or reinforcement learning, using the presence and form of a target signal as the deciding test.

> <font color='purple'>**In Sessions 19 to 22 we always had a column to predict. "What kinds of customers do we have?" has no such column. Does that change the kind of ML?**</font>

### <font color='green'>Say it in two sentences</font>

| Type | Target signal | Patna example |
|:--|:--|:--|
| Supervised | A labelled column to predict | Predict `is_cancelled` (Sessions 20 to 22) or `delivery_time_min` (Session 19) |
| Unsupervised | No label; find structure in the features | Group customers by how they order (today) |
| Reinforcement | A reward that follows actions, learned by trial and error | An app learning which coupon to show next, from whether each one is used |

> <font color='green'>**The explanation learners should be able to give**</font> If the data has a labelled answer to learn from, it's supervised; if there is no label and we're looking for structure, it's unsupervised. If an agent learns from rewards that follow its own actions, it's reinforcement learning.

> <font color="red">**🎯 Instructor Note**</font> Room check: read these 8 one-liners aloud; learners label each in chat, and 2 or 3 explain using the target-signal test. (1) Predict tomorrow's orders from past orders: supervised. (2) Group restaurants by menu and price: unsupervised. (3) Flag a fraudulent order, given past orders marked fraud or not: supervised. (4) A delivery robot learning routes from on-time rewards: reinforcement. (5) Find unusual orders with no fraud labels: unsupervised. (6) Predict a customer's rating from the order: supervised. (7) Reduce 40 features to 5 for a chart: unsupervised. (8) Choose surge-price levels by trying them and watching revenue: reinforcement.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** "Split our customers into groups with similar ordering habits; we have no existing groups." What type of problem is this?

**Options:**
- A) Supervised classification
- B) Supervised regression
- C) Unsupervised learning
- D) Reinforcement learning

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: classification needs known group labels to learn from.
- **B)** Wrong: there's no number to predict.
- **C)** Correct: no target column; we look for structure.
- **D)** Wrong: no actions and no rewards.

---

## <font color='blue'>Topic 2: Group Customers with k-means</font> `20 min`

> **UNSUP-003 · Level 3.** Every learner scales a numeric feature set and fits k-means with a stated `random_state`, attaching the cluster label to each row.

> <font color='purple'>**We cluster customers, not orders. So first: one row per customer.**</font>

### <font color='green'>Example: per-customer features</font>

**Predict before running: How many rows will the customer table have?**

```python
import pandas as pd
from sklearn.preprocessing import StandardScaler
from sklearn.cluster import KMeans

pd.set_option("display.width", 120)
pd.set_option("display.max_columns", None)
df = pd.read_csv("data/patna_orders_full.csv")
customers = df.groupby("customer_id").agg(
    frequency=("order_id", "count"),
    total_spend=("order_value", "sum"),
    avg_order_value=("order_value", "mean"),
    avg_items=("item_count", "mean"),
    avg_discount=("discount_amount", "mean"),
    avg_distance_km=("distance_km", "mean"),
).round(1)
print(df.shape, "->", customers.shape)
print(customers.head(3))
```

**Output**

```
(120, 13) -> (23, 6)
             frequency  total_spend  avg_order_value  avg_items  avg_discount  avg_distance_km
customer_id                                                                                   
CUST100              3        875.0            291.7        1.7          41.3             11.5
CUST101              8       3753.0            469.1        3.0          47.8             13.4
CUST103              7       2818.0            402.6        2.9          17.0             15.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5–6** Display options so every column prints.
- **Line 8–15** One row per `customer_id`: how often they order, what they spend, basket size, average discount, and average distance.
- **Line 16** 120 orders become 23 customers.

### <font color='green'>Extending it: scale, then cluster</font>

**Predict before running: Which column would dominate the distances if we didn't scale?**

```python
features = ["frequency", "total_spend", "avg_order_value", "avg_items", "avg_discount"]
print(customers[features].std().round(1))
```

**Output**

```
frequency             5.4
total_spend        3130.3
avg_order_value     266.6
avg_items             1.1
avg_discount         29.5
dtype: float64
```

```python
scaler = StandardScaler()
X = scaler.fit_transform(customers[features])
kmeans = KMeans(n_clusters=3, n_init=10, random_state=42)
customers["segment"] = kmeans.fit_predict(X)
print(customers["segment"].value_counts().sort_index())
```

**Output**

```
segment
0    17
1     3
2     3
Name: count, dtype: int64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** `StandardScaler` gives every feature mean 0 and standard deviation 1, so ₹3,130 of spread and 1.1 items of spread count equally.
- **Line 3** **k-means**: choose k centres, assign each customer to the nearest centre, move each centre to the average of its customers, and repeat until nothing changes. `n_init=10` tries 10 starting positions and keeps the best; `random_state=42` makes it repeatable.
- **Line 4** `fit_predict` fits the model and returns a cluster label for every row, stored as a new column.

> <font color='green'>**Result**</font> Three groups: 17, 3 and 3 customers. Whether k = 3 is right is Topic 3's question.

> <font color="red">**🎯 Instructor Note**</font> Show what happens without scaling. Run this yourself; learners only watch.

```python
raw = KMeans(n_clusters=3, n_init=10, random_state=42).fit_predict(customers[features])
print(customers.assign(raw=raw).groupby("raw")["total_spend"].agg(["count", "min", "max"]))
```

**Output**

```
     count     min      max
raw                        
0       15   218.0   2090.0
1        3  8518.0  11666.0
2        5  2594.0   5642.0
```

> <font color='green'>**Result**</font> Unscaled, the clusters are just total-spend bands: low, middle and high, with no overlap. The other four features barely mattered, because their numbers are tiny next to rupees.

> <font color='#b45309'>**Common mistake**</font> Fitting k-means on raw columns, or leaving out `random_state`. The first lets one large-unit column decide everything; the second gives different clusters on every run.

### <font color='green'>Student try</font> `6 min`

Cluster the same 23 customers on a different feature set: `try_features = ["frequency", "total_spend", "avg_distance_km", "avg_discount"]`. Scale them, fit k-means with k = 3, `n_init=10` and `random_state=42`, store the labels in `customers["try_segment"]`, and print the cluster sizes.

> <font color="red">**🎯 Instructor Note**</font> This checks UNSUP-003: marked on the features being scaled before fitting and on a stated `random_state`. New variable names keep `X` and `segment` intact for later cells. Solution:

```python
try_features = ["frequency", "total_spend", "avg_distance_km", "avg_discount"]
X_try = StandardScaler().fit_transform(customers[try_features])
try_kmeans = KMeans(n_clusters=3, n_init=10, random_state=42)
customers["try_segment"] = try_kmeans.fit_predict(X_try)
print(customers["try_segment"].value_counts().sort_index())
```

**Output**

```
try_segment
0    14
1     4
2     5
Name: count, dtype: int64
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why scale features before k-means?

**Options:**
- A) k-means only accepts numbers between 0 and 1
- B) k-means uses distances, so a feature with large units would dominate
- C) Scaling removes outliers
- D) Scaling picks k automatically

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: k-means accepts any numbers; that's exactly the danger.
- **B)** Correct: unscaled, rupees outweigh item counts, as the demo showed.
- **C)** Wrong: standardising shifts and rescales; outliers remain.
- **D)** Wrong: k is still our choice (Topic 3).

---

## <font color='blue'>Topic 3: How Many Groups? A Declared Elbow Rule</font> `20 min`

> **UNSUP-004 · Level 5.** Every learner tabulates inertia and per-step drops for k = 2 to 8, declares a fraction **before** reading them, and picks k by that rule.

> <font color='purple'>**More clusters always fit tighter. So where do we stop, without just picking the number we like?**</font>

### <font color='green'>Example: inertia and the drops</font>

**Predict before running: Will inertia ever go up as k grows?**

```python
inertia = {}
for k in range(1, 9):
    inertia[k] = KMeans(n_clusters=k, n_init=10, random_state=42).fit(X).inertia_
elbow = pd.DataFrame({"inertia": inertia}).round(1)
elbow["drop"] = -elbow["inertia"].diff().round(1)
elbow["drop_vs_previous"] = (elbow["drop"] / elbow["drop"].shift(1)).round(2)
print(elbow)
```

**Output**

```
   inertia  drop  drop_vs_previous
1    115.0   NaN               NaN
2     68.8  46.2               NaN
3     41.1  27.7              0.60
4     27.9  13.2              0.48
5     20.5   7.4              0.56
6     15.4   5.1              0.69
7     12.2   3.2              0.63
8      9.3   2.9              0.91
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** **Inertia**: the total squared distance from each customer to its cluster centre. Lower means tighter clusters.
- **Line 5** `drop`: how much inertia fell by adding one more cluster.
- **Line 6** `drop_vs_previous`: this step's drop as a fraction of the step before. Going from 3 to 4 clusters bought only 0.48 of what going from 2 to 3 bought.

```python
import matplotlib.pyplot as plt

plt.figure(figsize=(6, 4))
plt.plot(elbow.index, elbow["inertia"], marker="o")
plt.axvline(3, color="#dc2626", linestyle="--")
plt.title("Elbow: inertia by number of clusters")
plt.xlabel("k (number of clusters)")
plt.ylabel("Inertia")
plt.show()
```

<p align="center"><img src="images/01_elbow.png" alt="Elbow plot of inertia against k from 1 to 8, falling steeply to k equals 3 and flattening after, with a dashed line at k equals 3" width="550"></p>

### <font color='green'>Extending it: the rule, declared first</font>

> <font color="red">**🎯 Instructor Note**</font> Say the rule **out loud before running**: "We stop adding clusters when one more cluster gives less than half the improvement of the last one." Write `FRACTION = 0.5` on screen first. The point is that the rule is fixed before anyone reads the curve.

```python
FRACTION = 0.5
chosen_k = None
for k in range(3, 9):
    if elbow.loc[k, "drop"] < FRACTION * elbow.loc[k - 1, "drop"]:
        chosen_k = k - 1
        break
print("chosen k:", chosen_k)
```

**Output**

```
chosen k: 3
```

> <font color='green'>**Result**</font> Going from 3 to 4 clusters cut inertia by 13.2, less than half of the 27.7 gained from 2 to 3. So the 4th cluster isn't worth it under our rule: **k = 3**.

> <font color='#b45309'>**Common mistake**</font> Looking at the curve first, deciding "it looks like 4", then choosing a fraction that gives 4. With a different fraction (say 0.4) this same table gives a different k. That's fine, as long as the fraction was stated first and the report says what it was.

### <font color='green'>Student try</font> `7 min`

For your `X_try` feature set from Topic 2: build the same inertia table for k = 1 to 8. Then **write your fraction in a comment first** (use 0.5), apply the rule, and justify your k in one sentence citing two numbers from the table.

> <font color="red">**🎯 Instructor Note**</font> This checks UNSUP-004: marked on the pick following the declared fraction. Solution:

```python
try_inertia = {k: KMeans(n_clusters=k, n_init=10, random_state=42).fit(X_try).inertia_ for k in range(1, 9)}
try_elbow = pd.DataFrame({"inertia": try_inertia}).round(1)
try_elbow["drop"] = -try_elbow["inertia"].diff().round(1)
try_elbow["drop_vs_previous"] = (try_elbow["drop"] / try_elbow["drop"].shift(1)).round(2)
print(try_elbow.head(5))
FRACTION = 0.5
for k in range(3, 9):
    if try_elbow.loc[k, "drop"] < FRACTION * try_elbow.loc[k - 1, "drop"]:
        print("chosen k:", k - 1)
        break
```

**Output**

```
   inertia  drop  drop_vs_previous
1     92.0   NaN               NaN
2     58.3  33.7               NaN
3     36.6  21.7              0.64
4     27.7   8.9              0.41
5     21.0   6.7              0.75
chosen k: 3
```

> <font color="red">**🎯 Instructor Note**</font> A strong justification: "With a declared fraction of 0.5, k = 3: going to 4 clusters drops inertia by only 8.9, which is 0.41 of the 21.7 gained going to 3." Reject "k = 3 because the curve bends there" with no rule, and reject any answer where the fraction was chosen after reading the table.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why not just pick the k with the lowest inertia?

**Options:**
- A) The lowest inertia is always at k = 2
- B) Inertia keeps falling as k grows, reaching 0 when every customer is its own cluster
- C) Lowest inertia means the worst clusters
- D) scikit-learn doesn't report inertia for large k

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: inertia falls as k rises, so the lowest is at the largest k.
- **B)** Correct: with 23 clusters for 23 customers, inertia is 0, and the "segments" are useless.
- **C)** Wrong: lower inertia means tighter clusters, just not always useful ones.
- **D)** Wrong: inertia is available for any k.

---

## <font color='blue'>Topic 4: Name the Segments</font> `12 min`

> **UNSUP-010 · Level 2.** Learners must be able to read each cluster's average values and name the segment in one line of business language that follows the numbers.

> <font color='purple'>**Marketing won't run a campaign for "cluster 1". Who are these people?**</font>

**Predict before running: Which segment will have the highest average discount?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only read. These group averages are the cluster **centroids** in the original units (rupees, orders, items), which is easier to read than `kmeans.cluster_centers_` in scaled units.

```python
profile = customers.groupby("segment")[features].mean().round(1)
profile["customers"] = customers["segment"].value_counts().sort_index()
print(profile)
```

**Output**

```
         frequency  total_spend  avg_order_value  avg_items  avg_discount  customers
segment                                                                             
0              3.4       1393.6            400.1        2.2          27.3         17
1              4.7       5352.0           1001.6        4.8          97.5          3
2             16.3       7863.7            519.1        2.4          26.8          3
```

### <font color='green'>Say it in two sentences</font>

| Segment | What the numbers say | Business name | Campaign idea |
|:-:|:--|:--|:--|
| 0 | About 3 orders, ₹400 baskets, ordinary discount; 17 customers | **Occasional** | A "come back" offer to raise order frequency |
| 1 | ₹1,000 baskets of about 5 items, ₹97 average discount | **Big-basket deal seekers** | Family-pack bundles, not deeper discounts |
| 2 | About 16 orders each, highest total spend, ordinary discount | **Loyal regulars** | Loyalty perks; no coupon needed |

> <font color='green'>**The explanation learners should be able to give**</font> Each cluster centre is the average customer of that group, so I read which features are unusually high or low compared with the other groups. Segment 1, for example, has baskets twice the size of the others and the highest discounts, so it's "big-basket deal seekers", a name that comes from the numbers, not from a guess.

> <font color="red">**🎯 Instructor Note**</font> Room check: run `print(customers.groupby("try_segment")[try_features].mean().round(1))` and ask 2 or 3 learners to name each `try_segment` in one line. Expected: 0 = occasional, farther away (15.2 km); 1 = loyal high spenders (14.2 orders, ₹8,814); 2 = nearby discount-driven (10.0 km, ₹65 discount).

```python
try_profile = customers.groupby("try_segment")[try_features].mean().round(1)
print(try_profile)
```

**Output**

```
             frequency  total_spend  avg_distance_km  avg_discount
try_segment                                                       
0                  3.6       1550.1             15.2          25.6
1                 14.2       8814.2             14.6          38.6
2                  2.6       1276.0             10.0          65.0
```

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A segment's centroid shows 1.2 orders, ₹250 average order and ₹60 average discount. Which name follows the numbers best?

**Options:**
- A) Loyal high spenders
- B) One-time bargain hunters
- C) Big-basket families
- D) Premium diners

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: about 1 order isn't loyal, and ₹250 isn't high.
- **B)** Correct: barely one order each, small baskets, a large discount.
- **C)** Wrong: ₹250 baskets aren't big.
- **D)** Wrong: low order value and high discount don't fit "premium".

---

## <font color='blue'>Topic 5: Squeeze Five Features into Two with PCA</font> `16 min`

> **UNSUP-026 · Level 3.** Every learner reduces a standardised feature set to a stated number of components and shows the shape before and after.

> <font color='purple'>**Our segments live in 5 dimensions. Can we draw them on a flat chart without losing the story?**</font>

### <font color='green'>Example: 5 features → 2 components</font>

**Predict before running: What will the new shape be?**

```python
from sklearn.decomposition import PCA

pca = PCA(n_components=2)
X_2d = pca.fit_transform(X)
print(X.shape, "->", X_2d.shape)
print(pca.explained_variance_ratio_.round(3))
```

**Output**

```
(23, 5) -> (23, 2)
[0.562 0.305]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** **PCA** (principal component analysis) builds new axes, called **components**, that are combinations of the original features. The first points where the customers differ most; the second, where they differ most in what's left.
- **Line 4** Uses `X`, already standardised in Topic 2. 5 columns become 2.
- **Line 6** The first component keeps 56.2% of the variation in the data, and the second 30.5%.

```python
plt.figure(figsize=(6, 4))
for seg, name in [(0, "Occasional"), (1, "Big-basket deal seekers"), (2, "Loyal regulars")]:
    pts = X_2d[customers["segment"] == seg]
    plt.scatter(pts[:, 0], pts[:, 1], label=name)
plt.xlabel("PC1")
plt.ylabel("PC2")
plt.title("23 customers on two principal components")
plt.legend()
plt.show()
```

<p align="center"><img src="images/02_pca_segments.png" alt="Scatter plot of 23 customers on PC1 and PC2: Occasional customers bunched on the left, Big-basket deal seekers to the lower right, Loyal regulars to the upper right" width="550"></p>

> <font color='green'>**Result**</font> On just two axes, the three segments from Topic 2 sit apart: occasional customers bunched on the left, deal seekers to the lower right, regulars to the upper right. The clustering wasn't arbitrary.

> <font color='#b45309'>**Common mistake**</font> Running PCA on unscaled columns. Like k-means, PCA follows variance, so `total_spend` (spread ₹3,130) would become PC1 on its own.

> **Brief mention (1 min).** Each component is a weighted mix of the original features (`pca.components_`). Reading those weights is beyond today's LO.

### <font color='green'>Student try</font> `5 min`

Reduce your standardised `X_try` (4 features) to 2 components. Print the shape before and after, and the total variation the 2 components keep.

> <font color="red">**🎯 Instructor Note**</font> This checks UNSUP-026: marked on standardised inputs (`X_try` is already scaled) and the requested width. Solution:

```python
pca_try = PCA(n_components=2)
X_try_2d = pca_try.fit_transform(X_try)
print(X_try.shape, "->", X_try_2d.shape)
print(round(pca_try.explained_variance_ratio_.sum(), 3))
```

**Output**

```
(23, 4) -> (23, 2)
0.816
```

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** After `PCA(n_components=2).fit_transform(X)` on a (23, 5) matrix, what is the result's shape?

**Options:**
- A) (23, 5)
- B) (2, 5)
- C) (23, 2)
- D) (5, 2)

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: that's the input shape.
- **B)** Wrong: that's the shape of `pca.components_`, the weights.
- **C)** Correct: still 23 customers, now with 2 columns.
- **D)** Wrong: rows stay as customers.

---

## <font color='blue'>Topic 6: How Many Components to Keep?</font> `14 min`

> **UNSUP-027 · Level 5.** Every learner declares a cumulative-variance threshold **before** reading the curve, then picks the smallest number of components that reaches it.

> <font color='purple'>**Two components kept 86.7%. Is that enough? And who decides "enough"?**</font>

### <font color='green'>Example: cumulative explained variance</font>

> <font color="red">**🎯 Instructor Note**</font> Declare it first: "For a chart that marketing will read, we accept components that keep at least 85% of the variation." Type `THRESHOLD = 0.85` before running.

**Predict before running: How many of the 5 components are needed to reach 85%?**

```python
full_pca = PCA().fit(X)
cumulative = full_pca.explained_variance_ratio_.cumsum().round(3)
print(cumulative)
THRESHOLD = 0.85
n_components = int((cumulative >= THRESHOLD).argmax()) + 1
print("components needed:", n_components)
```

**Output**

```
[0.562 0.867 0.969 0.996 1.   ]
components needed: 2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `PCA()` with no `n_components` keeps all 5, so we can see the whole curve.
- **Line 2** `.cumsum()` adds the ratios: 1 component keeps 56.2%, 2 keep 86.7%, 3 keep 96.9%.
- **Line 5** `argmax()` finds the first position where the threshold is reached; `+ 1` turns the position into a count.

> <font color='green'>**Result**</font> At an 85% threshold, **2 components** are enough (86.7%). Had we declared 95%, the answer would be 3. The threshold depends on the use: a chart can tolerate more loss than features fed into a model.

> <font color='#b45309'>**Common mistake**</font> Choosing the threshold after seeing the curve ("86.7%? Then 85% is fine"). Decide it from the purpose first, then read the curve.

### <font color='green'>Student try</font> `6 min`

The data team will feed your `X_try` components into a model and wants **at least 90%** of the variation kept. Declare the threshold in a variable first, print the cumulative curve, and pick the number of components. Then write one sentence justifying it with the curve's numbers.

> <font color="red">**🎯 Instructor Note**</font> This checks UNSUP-027: marked on the threshold being declared before the pick. Solution:

```python
try_cumulative = PCA().fit(X_try).explained_variance_ratio_.cumsum().round(3)
print(try_cumulative)
THRESHOLD = 0.90
print("components needed:", int((try_cumulative >= THRESHOLD).argmax()) + 1)
```

**Output**

```
[0.452 0.816 0.967 1.   ]
components needed: 3
```

> <font color="red">**🎯 Instructor Note**</font> A strong justification: "With a declared 90% threshold, 2 components keep only 81.6%, which falls short, while 3 keep 96.7%, so 3 is the smallest count that passes." Reject "2, because it's easier to plot": that changes the rule after the fact.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** The cumulative explained variance is [0.40, 0.68, 0.84, 0.93, 1.00], and the declared threshold is 0.80. How many components?

**Options:**
- A) 2
- B) 3
- C) 4
- D) 5

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: 0.68 is below 0.80.
- **B)** Correct: 0.84 is the first value at or above 0.80.
- **C)** Wrong: 4 passes, but 3 is the smallest count that does.
- **D)** Wrong: keeping all components reduces nothing.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: without labels, how do we find the customer groups, decide how many, and describe each for marketing? We answer it using each topic once.

> <font color='purple'>**1. What kind of problem is it, and how do we group? (Topics 1 and 2)**</font>

Unsupervised: there's no label. Five per-customer features, scaled, then k-means with `random_state=42`.

> <font color='purple'>**2. How many groups, and who are they? (Topics 3 and 4)**</font>

Three, by the declared rule (the 4th cluster's drop, 13.2, was below half of 27.7): occasional, big-basket deal seekers, and loyal regulars.

> <font color='purple'>**3. Can marketing see it on one chart? (Topics 5 and 6)**</font>

Yes: 2 components keep 86.7%, above the declared 85%, and the segments separate on the chart.

```python
names = {0: "Occasional", 1: "Big-basket deal seekers", 2: "Loyal regulars"}
customers["segment_name"] = customers["segment"].map(names)
summary = customers.groupby("segment_name").agg(
    customers=("frequency", "count"),
    orders=("frequency", "sum"),
    revenue=("total_spend", "sum"),
).sort_values("revenue", ascending=False)
summary["revenue_share"] = (summary["revenue"] / summary["revenue"].sum()).round(2)
print(summary)
```

**Output**

```
                         customers  orders  revenue  revenue_share
segment_name                                                      
Occasional                      17      57  23692.0           0.37
Loyal regulars                   3      49  23591.0           0.37
Big-basket deal seekers          3      14  16056.0           0.25
```

### <font color='green'>Outcome</font>

| Segment | Customers | Revenue share | Profile | Campaign instead of one 20% coupon |
|:--|:-:|:-:|:--|:--|
| Occasional | 17 | 37% | About 3 orders, ₹400 baskets | A "second order" offer to lift frequency |
| Loyal regulars | 3 | 37% | About 16 orders each | Loyalty perks; a coupon would give away margin |
| Big-basket deal seekers | 3 | 25% | ₹1,000 baskets, ₹97 average discount | Bundles and family packs |

> <font color='green'>**Therefore,**</font> 23 customers fall into 3 segments, chosen by a rule declared before reading the curve. Just 3 loyal regulars bring in as much revenue as 17 occasional customers, so one coupon for everyone would be wasted on them. Marketing can now run three targeted campaigns, and show the split on one 2-D chart that keeps 86.7% of the information.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was 3, by the 0.5-fraction rule. Remind learners that a different declared fraction could give a different k; what matters is stating it.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Supervised, unsupervised or reinforcement (MLFOUND-002) | 2 | Label → supervised; no label → unsupervised; rewards from actions → reinforcement |
| k-means on scaled data (UNSUP-003) | 3 | `StandardScaler`, then `KMeans(n_clusters=k, n_init=10, random_state=42)`; unscaled = rupees decide everything |
| Choose k by a declared rule (UNSUP-004) | 5 | Tabulate inertia drops; declare the fraction first; stop when the next drop falls below it |
| Name segments from centroids (UNSUP-010) | 2 | Read each cluster's averages in real units; the name must follow the numbers |
| PCA to stated components (UNSUP-026) | 3 | `PCA(n_components=2).fit_transform(X_scaled)`: (23, 5) → (23, 2) |
| Choose components by variance (UNSUP-027) | 5 | Declare a threshold from the purpose; keep the smallest count whose cumulative variance reaches it |
| **Practical value** | | Three targeted campaigns in place of one blanket coupon, with every choice backed by a stated rule |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
