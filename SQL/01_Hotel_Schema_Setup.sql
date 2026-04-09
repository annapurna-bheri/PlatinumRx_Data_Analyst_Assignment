
DROP DATABASE IF EXISTS platinumrx;
CREATE DATABASE platinumrx;
USE platinumrx;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

-- BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

-- BOOKING COMMERCIALS TABLE
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users VALUES
('u1', 'John Doe', '9999999999', 'john@example.com', 'Address1'),
('u2', 'Jane Smith', '8888888888', 'jane@example.com', 'Address2'),
('u3', 'Alice Brown', '7777777777', 'alice@example.com', 'Address3');

-- BOOKINGS
INSERT INTO bookings VALUES
('b1', '2021-10-05 09:00:00', '101', 'u1'),
('b2', '2021-10-20 14:00:00', '102', 'u2'),
('b3', '2021-11-10 10:00:00', '103', 'u1'),
('b4', '2021-11-15 12:00:00', '104', 'u3');

INSERT INTO items VALUES
('i1', 'Tawa Paratha', 20),
('i2', 'Mix Veg', 80),
('i3', 'Paneer Butter Masala', 150);

-- BOOKING COMMERCIALS
INSERT INTO booking_commercials VALUES
('c1', 'b1', 'bill1', '2021-10-05 10:00:00', 'i1', 2),
('c2', 'b1', 'bill1', '2021-10-05 10:00:00', 'i2', 1),

('c3', 'b2', 'bill2', '2021-10-20 15:00:00', 'i3', 3),

('c4', 'b3', 'bill3', '2021-11-10 11:00:00', 'i1', 5),
('c5', 'b3', 'bill3', '2021-11-10 11:00:00', 'i2', 2),

('c6', 'b4', 'bill4', '2021-11-15 13:00:00', 'i3', 4);



SELECT * FROM users;
SELECT * FROM bookings;
SELECT * FROM items;
SELECT * FROM booking_commercials;