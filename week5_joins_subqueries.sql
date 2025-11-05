-- JOINs
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

SELECT e.emp_name, NVL(d.dept_name,'Unassigned') AS dept_name
FROM employees e LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- Correlated subquery: find employees earning above avg salary of their department
SELECT e.emp_id, e.emp_name, e.salary
FROM employees e
WHERE e.salary > (
  SELECT AVG(salary) FROM employees x WHERE x.dept_id = e.dept_id
);

-- EXISTS example
SELECT d.dept_id, d.dept_name
FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id);
