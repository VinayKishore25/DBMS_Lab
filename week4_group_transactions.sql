-- Group By / Having / Order By
SELECT dept_id, COUNT(*) AS emp_count, ROUND(AVG(salary),2) AS avg_sal
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 0
ORDER BY avg_sal DESC;

-- Transaction control: example session
-- Begin a set of changes
SAVEPOINT sp_before_raise;

UPDATE employees SET salary = salary + 1000 WHERE emp_id = 101;

-- If tests pass:
-- COMMIT;

-- If need to rollback to savepoint:
-- ROLLBACK TO sp_before_raise;

-- To rollback full transaction:
-- ROLLBACK;
