# Advanced SQL: Views, CTEs & Window Functions on Northwind

A focused set of SQL scripts demonstrating views, common table expressions, window functions, and a recursive CTE — built on the classic Northwind sample database (a small specialty-foods wholesaler).

## Why this project

SQL technical screens for analyst roles usually test exactly this layer: can you write a running total, rank something within a group, or walk a self-referencing hierarchy without falling back to a procedural loop. Each script below is a self-contained, runnable answer to one of those questions, with real output included so the logic can be checked without a database connection.

### Entity overview

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    EMPLOYEES ||--o{ ORDERS : handles
    EMPLOYEES ||--o{ EMPLOYEES : "reports to"
    ORDERS ||--o{ ORDER_DETAILS : contains
    PRODUCTS ||--o{ ORDER_DETAILS : "sold as"
    CATEGORIES ||--o{ PRODUCTS : categorizes
    SUPPLIERS ||--o{ PRODUCTS : supplies
```

## What's in `/sql`

| File | Demonstrates |
|---|---|
| `01_views.sql` | `vw_order_revenue`, `vw_employee_sales` — reusable building blocks for everything below |
| `02_cte_examples.sql` | Non-recursive CTE: customers with an above-average order value |
| `03_window_functions.sql` | Running totals, MoM growth (`LAG`), ranking (`RANK`), top-N-per-group (`ROW_NUMBER` + `PARTITION BY`), customer order recency |
| `04_recursive_cte_org_chart.sql` | Recursive CTE walking the employee → manager hierarchy |

## Key findings

Based on Northwind's 830 orders (Jul 1996 – May 1998, the last month is partial):

- **Total revenue grew from ~€28k/month at launch to a peak of ~€124k/month** by April 1998 — a roughly 4.5x increase over the order history, with visible month-to-month volatility (e.g. -37% in Feb 1997 after a strong January, then +64% in Dec 1997).
- **Sales are concentrated in a few reps**: Margaret Peacock (~€232k) and Janet Leverling (~€203k) outsell the lowest performer, Steven Buchanan (~€69k), by more than 3x.
- **22 of 89 customers (25%)** have an average order value above the company-wide average of ~€1,524 — useful as a starting list for account-management prioritisation.
- **Customers order again after a median of 34 days** (mean is pulled up to ~59 days by a long tail of infrequent buyers) — a reasonable basis for a "haven't ordered in N days" re-engagement trigger.
- The reporting chain is shallow: **Andrew Fuller (VP Sales)** sits at the top with 5 people reporting directly to him, and only one of those — Steven Buchanan — has his own direct reports (3 of them) — a flat structure, not a deep hierarchy.

## Reproducing

See `data/README.md` for where to get the Northwind dump. Run `01_views.sql` first, then the rest in any order.
