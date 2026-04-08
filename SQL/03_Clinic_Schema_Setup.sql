-- STEP 1: DROP tables (clean start)
DROP TABLE IF EXISTS clinics;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS expenses;

-- STEP 2: CREATE tables
CREATE TABLE clinics (
    cid TEXT,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

CREATE TABLE customer (
    uid TEXT,
    name TEXT,
    mobile TEXT
);

CREATE TABLE clinic_sales (
    oid TEXT,
    uid TEXT,
    cid TEXT,
    amount REAL,
    datetime TEXT,
    sales_channel TEXT
);

CREATE TABLE expenses (
    eid TEXT,
    cid TEXT,
    description TEXT,
    amount REAL,
    datetime TEXT
);

-- STEP 3: INSERT sample data
INSERT INTO clinics VALUES 
('c1','Clinic1','Hyderabad','Telangana','India'),
('c2','Clinic2','Vijayawada','AP','India');

INSERT INTO customer VALUES 
('u1','John','9999999999'),
('u2','Alice','8888888888');

INSERT INTO clinic_sales VALUES 
('o1','u1','c1',2000,'2021-05-10','online'),
('o2','u2','c2',3000,'2021-05-12','offline');

INSERT INTO expenses VALUES 
('e1','c1','supplies',500,'2021-05-10'),
('e2','c2','rent',1000,'2021-05-12');