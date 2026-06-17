-- Recursive CTE: employee org chart
-- ReportsTo references another row in the same table (manager is also an employee)
-- recursive CTE walks down level by level from the top

WITH RECURSIVE org_chart AS (
    -- anchor: whoever has no manager
    SELECT
        EmployeeID,
        FirstName || ' ' || LastName AS employee_name,
        ReportsTo,
        0 AS level
    FROM employees
    WHERE ReportsTo IS NULL

    UNION ALL

    -- recursive step: everyone who reports to someone already in the chart
    SELECT
        e.EmployeeID,
        e.FirstName || ' ' || e.LastName,
        e.ReportsTo,
        oc.level + 1
    FROM employees e
    JOIN org_chart oc ON e.ReportsTo = oc.EmployeeID
)
SELECT
    level,
    REPEAT('  ', level) || employee_name AS employee_name_indented,
    EmployeeID,
    ReportsTo AS manager_id
FROM org_chart
ORDER BY level, employee_name;
