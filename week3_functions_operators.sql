-- String functions
SELECT emp_name, UPPER(emp_name) AS name_upper, SUBSTR(emp_name,1,3) AS prefix FROM employees;

-- Numeric functions
SELECT emp_id, salary, ROUND(salary,0) AS rounded, MOD(emp_id, 2) AS emp_parity FROM employees;

-- Date functions
SELECT emp_id, hire_date, SYSDATE AS today, ADD_MONTHS(hire_date, 6) AS six_months_later FROM employees;

-- Conversion functions
SELECT TO_CHAR(hire_date, 'DD-MON-YYYY') AS hire_str, TO_DATE('2022-01-01','YYYY-MM-DD') AS dt FROM dual;

-- Operators (arithmetic, comparison, logical)
SELECT emp_id FROM employees WHERE salary BETWEEN 40000 AND 70000 AND (dept_id = 10 OR dept_id IS NULL);

-- LIKE and IN
SELECT emp_id FROM employees WHERE emp_name LIKE 'A%' OR dept_id IN (10,20);
