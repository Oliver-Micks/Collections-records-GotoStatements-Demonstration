-- ======================================================================================
-- TABLE 1: INYANGE_EMPLOYEES
-- Purpose: Store employee information
-- ======================================================================================

CREATE TABLE inyange_employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    branch VARCHAR2(50)
);

-- ======================================================================================
-- TABLE 2: INYANGE_PRODUCTS
-- Purpose: Store product information
-- ======================================================================================

CREATE TABLE inyange_products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(50),
    category VARCHAR2(30)
);

-- ======================================================================================
-- TABLE 3: INYANGE_SALES
-- Purpose: Record sales transactions
-- ======================================================================================

CREATE TABLE inyange_sales (
    sale_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    product_id NUMBER,
    sale_month VARCHAR2(10),
    amount NUMBER(10,2),
    CONSTRAINT fk_emp FOREIGN KEY (emp_id) REFERENCES inyange_employees(emp_id),
    CONSTRAINT fk_prod FOREIGN KEY (product_id) REFERENCES inyange_products(product_id)
);



-- ======================================================================================
-- INSERTION OF DATA
-- ======================================================================================



-- ======================================================================================
-- INSERT EMPLOYEES DATA
-- ======================================================================================
INSERT INTO inyange_employees VALUES (101, 'Ishimwe Alexis', 'Kigali');
INSERT INTO inyange_employees VALUES (102, 'Marie Uwase', 'Musanze');
INSERT INTO inyange_employees VALUES (103, 'David Mugenzi', 'Huye');

-- ======================================================================================
-- INSERT PRODUCTS DATA
-- ======================================================================================
INSERT INTO inyange_products VALUES (201, 'Inyange Milk', 'Dairy');
INSERT INTO inyange_products VALUES (202, 'Inyange Yogurt', 'Dairy');
INSERT INTO inyange_products VALUES (203, 'Inyange Juice', 'Beverage');

-- ======================================================================================
-- INSERT SALES DATA
-- ======================================================================================
INSERT INTO inyange_sales VALUES (301, 101, 201, 'Jan', 500000);
INSERT INTO inyange_sales VALUES (302, 101, 202, 'Feb', 520000);
INSERT INTO inyange_sales VALUES (303, 101, 203, 'Mar', 480000);

INSERT INTO inyange_sales VALUES (304, 102, 201, 'Jan', 450000);
INSERT INTO inyange_sales VALUES (305, 102, 202, 'Feb', NULL);  -- missing data
INSERT INTO inyange_sales VALUES (306, 102, 203, 'Mar', 470000);

INSERT INTO inyange_sales VALUES (307, 103, 201, 'Jan', 600000);
INSERT INTO inyange_sales VALUES (308, 103, 202, 'Feb', 610000);
INSERT INTO inyange_sales VALUES (309, 103, 203, 'Mar', 590000);

COMMIT;
