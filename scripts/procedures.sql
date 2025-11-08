-- ======================================================================================
-- PROCEDURE 1: calc_sales_varray
-- Demonstrates use of PL/SQL COLLECTION (VARRAY)
-- ======================================================================================

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE calc_sales_varray IS
  -- Declare a VARRAY type for 3 months of sales
  TYPE sales_array IS VARRAY(3) OF NUMBER;
  monthly_sales sales_array := sales_array(500000, 520000, 480000);
  total NUMBER := 0;
  avg_sales NUMBER := 0;
BEGIN
  -- Calculate total and average sales
  FOR i IN 1..monthly_sales.COUNT LOOP
    total := total + monthly_sales(i);
  END LOOP;
  avg_sales := total / monthly_sales.COUNT;
  -- Display results
  DBMS_OUTPUT.PUT_LINE('Total Sales: ' || total);
  DBMS_OUTPUT.PUT_LINE('Average Sales: ' || avg_sales);
END;
/

-- To test
-- EXEC calc_sales_varray;





-- ======================================================================================
-- PROCEDURE 2: show_employee_record
-- Demonstrates use of PL/SQL RECORD
-- ======================================================================================

CREATE OR REPLACE PROCEDURE show_employee_record IS
  -- Define a RECORD type for employee details
  TYPE emp_record IS RECORD (
    id inyange_employees.emp_id%TYPE,
    name inyange_employees.emp_name%TYPE,
    branch inyange_employees.branch%TYPE
  );
  emp emp_record;
BEGIN
  -- Retrieve one employee’s data into the record
  SELECT emp_id, emp_name, branch
  INTO emp.id, emp.name, emp.branch
  FROM inyange_employees
  WHERE emp_id = 101;
  -- Display results
  DBMS_OUTPUT.PUT_LINE('Employee ID: ' || emp.id);
  DBMS_OUTPUT.PUT_LINE('Name: ' || emp.name);
  DBMS_OUTPUT.PUT_LINE('Branch: ' || emp.branch);
END;
/
-- To test
-- EXEC show_employee_record;




-- ======================================================================================
-- PROCEDURE 3: handle_missing_sales
-- Demonstrates use of GOTO to skip invalid or missing data
-- ======================================================================================

CREATE OR REPLACE PROCEDURE handle_missing_sales IS
BEGIN
  FOR rec IN (SELECT sale_month, amount FROM inyange_sales WHERE emp_id = 102) LOOP
    IF rec.amount IS NULL THEN
      GOTO skip_month;  -- Jump to skip section
    END IF;
    DBMS_OUTPUT.PUT_LINE('Month: ' || rec.sale_month || ' - Sales: ' || rec.amount);
    <<skip_month>>
    DBMS_OUTPUT.PUT_LINE('Skipped month ' || rec.sale_month || ' due to missing data.');
  END LOOP;
END;
/
-- To test
-- EXEC handle_missing_sales;