-- CTEs
-- which customers have an above-average order value?
-- good starting point for figuring out who to prioritize

WITH order_totals AS (
    SELECT
        OrderID,
        CustomerID,
        SUM(line_revenue) AS order_value
    FROM vw_order_revenue
    GROUP BY OrderID
),
customer_avg AS (
    SELECT
        CustomerID,
        COUNT(*) AS num_orders,
        ROUND(AVG(order_value), 2) AS avg_order_value
    FROM order_totals
    GROUP BY CustomerID
),
company_avg AS (
    SELECT AVG(order_value) AS avg_order_value FROM order_totals
)
SELECT
    ca.CustomerID,
    cu.CompanyName,
    ca.num_orders,
    ca.avg_order_value
FROM customer_avg ca
JOIN customers cu ON ca.CustomerID = cu.CustomerID
JOIN company_avg co
WHERE ca.avg_order_value > co.avg_order_value
ORDER BY ca.avg_order_value DESC;
