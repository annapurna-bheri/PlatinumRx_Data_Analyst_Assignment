-- =========================================
-- CLINIC DATABASE SETUP (CLEAN)
-- =========================================

USE platinumrx;

-- =========================================
-- DROP TABLES (SAFE RESET)
-- =========================================
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

-- =========================================
-- TABLE CREATION
-- =========================================

-- CLINICS TABLE
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

-- CUSTOMER TABLE
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

-- CLINIC SALES TABLE
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- EXPENSES TABLE
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- =========================================
-- INSERT SAMPLE DATA
-- =========================================

-- CLINICS
INSERT INTO clinics VALUES
('c1', 'City Care', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Health Plus', 'Mumbai', 'Maharashtra', 'India'),
('c3', 'Wellness Hub', 'Hyderabad', 'Telangana', 'India');

-- CUSTOMERS
INSERT INTO customer VALUES
('u1', 'John Doe', '9999999999'),
('u2', 'Jane Smith', '8888888888'),
('u3', 'Alice Brown', '7777777777');

-- CLINIC SALES
INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 2000, '2021-01-10 10:00:00', 'online'),
('o2', 'u2', 'c2', 5000, '2021-01-15 12:00:00', 'offline'),
('o3', 'u1', 'c1', 3000, '2021-02-05 09:30:00', 'online'),
('o4', 'u3', 'c3', 4000, '2021-02-20 14:00:00', 'online'),
('o5', 'u2', 'c2', 2500, '2021-03-10 11:00:00', 'offline');

-- EXPENSES
INSERT INTO expenses VALUES
('e1', 'c1', 'Equipment', 1000, '2021-01-12 08:00:00'),
('e2', 'c2', 'Maintenance', 2000, '2021-01-18 09:00:00'),
('e3', 'c1', 'Supplies', 1500, '2021-02-10 10:00:00'),
('e4', 'c3', 'Staff Salary', 2000, '2021-02-25 11:00:00'),
('e5', 'c2', 'Utilities', 1200, '2021-03-15 12:00:00');

-- =========================================
-- VERIFY DATA
-- =========================================

SELECT * FROM clinics;
SELECT * FROM customer;
SELECT * FROM clinic_sales;
SELECT * FROM expenses;