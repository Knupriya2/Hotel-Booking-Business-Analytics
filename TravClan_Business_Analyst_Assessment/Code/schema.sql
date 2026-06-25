CREATE DATABASE IF NOT EXISTS hotel_booking_assessment;
USE hotel_booking_assessment;

-- ==========================
-- CUSTOMERS
-- ==========================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_segment VARCHAR(30),
    customer_signup_date DATE,
    customer_home_city VARCHAR(50),
    customer_loyalty_tier VARCHAR(30)
);

-- ==========================
-- PROPERTIES
-- ==========================

CREATE TABLE Properties (
    property_id INT PRIMARY KEY,
    property_name VARCHAR(150) NOT NULL,
    property_city VARCHAR(50),
    property_type VARCHAR(30),
    property_star_rating INT,
    property_total_rooms INT,
    UNIQUE(property_name, property_city),
    CHECK (property_star_rating BETWEEN 1 AND 5),
    CHECK (property_total_rooms > 0)
);

-- ==========================
-- BOOKINGS
-- ==========================

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,

    customer_id INT,
    property_id INT,

    booking_date DATE,
    checkin_date DATE,
    checkout_date DATE,

    room_type VARCHAR(50),
    num_rooms INT,
    nights INT,

    booking_channel VARCHAR(50),

    adr DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    coupon_code VARCHAR(50),
    total_amount DECIMAL(12,2),

    payment_method VARCHAR(30),

    booking_status VARCHAR(20),

    review_rating DECIMAL(3,1),
    review_date DATE,

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    FOREIGN KEY (property_id)
        REFERENCES Properties(property_id),

    CHECK (checkout_date > checkin_date),

    CHECK (num_rooms > 0),

    CHECK (nights > 0)
)