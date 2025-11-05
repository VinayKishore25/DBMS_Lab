-- Sample SELECT queries
SELECT * FROM employees;
SELECT emp_name, salary FROM employees WHERE salary > 50000 ORDER BY salary DESC;

-- INSERT examples
INSERT INTO departments(dept_id, dept_name) VALUES (10, 'Finance');
INSERT INTO employees(emp_id, emp_name, dept_id, salary, hire_date) 
VALUES (101, 'Alice', 10, 60000, TO_DATE('2020-03-01','YYYY-MM-DD'));

-- Multi-row insert (INSERT ALL for Oracle)
INSERT ALL
  INTO employees(emp_id, emp_name, dept_id, salary, hire_date) VALUES (102,'Bob',10,45000,TO_DATE('2019-06-10','YYYY-MM-DD'))
  INTO employees(emp_id, emp_name, dept_id, salary, hire_date) VALUES (103,'Carol',NULL,35000,TO_DATE('2021-01-15','YYYY-MM-DD'))
SELECT * FROM dual;

-- UPDATE example
UPDATE employees SET salary = salary * 1.05 WHERE hire_date < ADD_MONTHS(SYSDATE, -12);

-- DELETE example
DELETE FROM employees WHERE emp_id = 103;

-- SELECT to verify
SELECT emp_id, emp_name, dept_id, salary FROM employees;
