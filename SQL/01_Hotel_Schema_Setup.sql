-- STEP 1: DROP existing tables (clean start)
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS items;

-- STEP 2: CREATE tables
CREATE TABLE users (
    user_id TEXT,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id TEXT,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

CREATE TABLE booking_commercials (
    id TEXT,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL
);

CREATE TABLE items (
    item_id TEXT,
    item_name TEXT,
    item_rate REAL
);

-- STEP 3: INSERT sample data
INSERT INTO users VALUES 
('u1','John','9999999999','john@mail.com','Address1'),
('u2','Alice','8888888888','alice@mail.com','Address2');

INSERT INTO bookings VALUES 
('b1','2021-11-10','101','u1'),
('b2','2021-10-05','102','u2');

INSERT INTO items VALUES 
('i1','Food',100),
('i2','Drinks',200);

INSERT INTO booking_commercials VALUES 
('c1','b1','bill1','2021-11-10','i1',5),
('c2','b2','bill2','2021-10-05','i2',6);