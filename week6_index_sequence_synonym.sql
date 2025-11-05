-- Create an index to speed queries on salary
CREATE INDEX idx_emp_salary ON employees(salary);

-- Create a sequence for emp_id generation (Oracle)
CREATE SEQUENCE emp_seq START WITH 200 INCREMENT BY 1 NOCACHE NOCYCLE;

-- Use sequence in insert
INSERT INTO employees(emp_id, emp_name, dept_id, salary, hire_date)
VALUES (emp_seq.NEXTVAL, 'Dave', 10, 52000, SYSDATE);

-- Create a synonym for employees (public or private)
CREATE SYNONYM emp FOR employees;

-- Drop examples
-- DROP INDEX idx_emp_salary;
-- DROP SEQUENCE emp_seq;
-- DROP SYNONYM emp;
