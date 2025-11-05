-- Simple view (already created earlier as v_emp_dept)
CREATE OR REPLACE VIEW v_high_salary AS
SELECT emp_id, emp_name, salary FROM employees WHERE salary > 50000;

-- Updatable view example (must satisfy rules for updatable view)
CREATE OR REPLACE VIEW v_emp_simple AS
SELECT emp_id, emp_name, dept_id FROM employees;

-- Use the view
SELECT * FROM v_high_salary;

-- With CHECK OPTION to enforce updates through view must satisfy view condition
CREATE OR REPLACE VIEW v_high_salary_check AS
SELECT emp_id, emp_name, salary FROM employees WHERE salary > 50000
WITH CHECK OPTION;
