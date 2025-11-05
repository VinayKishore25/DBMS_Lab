-- Create tables
CREATE TABLE departments (
  dept_id NUMBER PRIMARY KEY,
  dept_name VARCHAR2(100) NOT NULL
);

CREATE TABLE employees (
  emp_id NUMBER PRIMARY KEY,
  emp_name VARCHAR2(100),
  dept_id NUMBER,
  salary NUMBER(10,2),
  hire_date DATE,
  CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Alter table: add column and modify datatype
ALTER TABLE employees ADD (email VARCHAR2(100));
ALTER TABLE employees MODIFY (email VARCHAR2(150));

-- Add constraint
ALTER TABLE employees ADD CONSTRAINT chk_salary CHECK (salary >= 0);

-- Create view
CREATE OR REPLACE VIEW v_emp_dept AS
SELECT e.emp_id, e.emp_name, d.dept_name, e.salary
FROM employees e JOIN departments d ON e.dept_id = d.dept_id;

-- Drop constraint, column, view, and table examples
-- ALTER TABLE employees DROP CONSTRAINT chk_salary;
-- ALTER TABLE employees DROP COLUMN email;
-- DROP VIEW v_emp_dept;
-- DROP TABLE employees;
-- DROP TABLE departments;
