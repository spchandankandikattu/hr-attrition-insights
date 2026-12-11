-- HR attrition - SQL queries (any SQL engine; table: employees = the IBM HR csv)

-- name: attrition_by_department
SELECT Department, COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END), 1) AS attrition_pct
FROM employees GROUP BY Department ORDER BY attrition_pct DESC;

-- name: role_rank_within_department
SELECT Department, JobRole,
       ROUND(100.0 * AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END), 1) AS attrition_pct,
       RANK() OVER (PARTITION BY Department ORDER BY AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) DESC) AS rnk
FROM employees GROUP BY Department, JobRole;

-- name: overtime_vs_income
SELECT OverTime,
       CASE WHEN MonthlyIncome < 3000 THEN 'a <3k' WHEN MonthlyIncome < 6000 THEN 'b 3-6k'
            WHEN MonthlyIncome < 10000 THEN 'c 6-10k' ELSE 'd 10k+' END AS income_band,
       COUNT(*) AS employees,
       ROUND(100.0 * AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END), 1) AS attrition_pct
FROM employees GROUP BY 1, 2 ORDER BY 1, 2;

-- name: income_vs_role_average
SELECT EmployeeNumber, JobRole, MonthlyIncome,
       ROUND(AVG(MonthlyIncome) OVER (PARTITION BY JobRole)) AS role_avg_income,
       ROUND(100.0 * MonthlyIncome / AVG(MonthlyIncome) OVER (PARTITION BY JobRole) - 100, 1) AS pct_vs_role_avg,
       Attrition
FROM employees ORDER BY pct_vs_role_avg LIMIT 20;
