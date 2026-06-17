-- Window functions

-- 1. monthly revenue + running total + MoM growth
--    tried this with a self-join first, window functions are way cleaner
WITH monthly AS (
    SELECT
        DATE_FORMAT(OrderDate, '%Y-%m') AS month,
        ROUND(SUM(line_revenue), 2) AS revenue
    FROM vw_order_revenue
    GROUP BY month
)
SELECT
    month,
    revenue,
    ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS running_total,
    ROUND(
        100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month), 1
    ) AS mom_growth_pct
FROM monthly
ORDER BY month;


-- 2. rank sales reps by revenue
SELECT
    employee_name,
    num_orders,
    total_sales,
    RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM vw_employee_sales
ORDER BY sales_rank;


-- 3. top 3 products per category
--    PARTITION BY resets the rank for each category, no need to run it separately per category
WITH product_revenue AS (
    SELECT
        p.ProductID,
        p.ProductName,
        c.CategoryName,
        ROUND(SUM(v.line_revenue), 2) AS revenue
    FROM vw_order_revenue v
    JOIN products p ON v.ProductID = p.ProductID
    JOIN categories c ON p.CategoryID = c.CategoryID
    GROUP BY p.ProductID
),
ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY CategoryName ORDER BY revenue DESC) AS rnk
    FROM product_revenue
)
SELECT CategoryName, ProductName, revenue, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY CategoryName, rnk;


-- 4. days between orders per customer
--    LAG gets the previous order date within each customer's history
SELECT
    CustomerID,
    OrderDate,
    LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS previous_order_date,
    DATEDIFF(
        OrderDate,
        LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)
    ) AS days_since_previous_order
FROM orders
ORDER BY CustomerID, OrderDate;
