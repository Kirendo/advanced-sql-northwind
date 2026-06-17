-- Views
-- line revenue formula in one place so I don't repeat it in every query

CREATE OR REPLACE VIEW vw_order_revenue AS
SELECT
    od.OrderID,
    o.CustomerID,
    o.EmployeeID,
    o.OrderDate,
    od.ProductID,
    od.Quantity,
    od.UnitPrice,
    od.Discount,
    ROUND(od.UnitPrice * od.Quantity * (1 - od.Discount), 2) AS line_revenue
FROM order_details od
JOIN orders o ON od.OrderID = o.OrderID;


-- rolls up to one row per employee, used in 03_window_functions.sql
CREATE OR REPLACE VIEW vw_employee_sales AS
SELECT
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS employee_name,
    COUNT(DISTINCT v.OrderID) AS num_orders,
    ROUND(SUM(v.line_revenue), 2) AS total_sales
FROM vw_order_revenue v
JOIN employees e ON v.EmployeeID = e.EmployeeID
GROUP BY e.EmployeeID;
