-- ================================= hookup
-- EASYTRAVEL DATABASE (8 TABLE VERSION)
-- =================================

-- Drop tables (safe order)
DROP TABLE IF EXISTS feedback CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS booking_services CASCADE;
DROP TABLE IF EXISTS bookings CASCADE;
DROP TABLE IF EXISTS services CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS roles CASCADE;

-- ===============================
-- ROLES
-- ===============================
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);

-- ===============================
-- USERS
-- ===============================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (role_id) REFERENCES roles(role_id)
);

-- ===============================
-- CUSTOMERS
-- ===============================
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    loyalty_points INT DEFAULT 0,

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- ===============================
-- SERVICES (Flights, Hotels, Taxi, Add-ons)
-- ===============================
CREATE TABLE services (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_type VARCHAR(50) NOT NULL, 
    -- Flight, Accommodation, Taxi, Add-On
    location VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2)
);

-- ===============================
-- BOOKINGS
-- ===============================
CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_price DECIMAL(10,2),
    status VARCHAR(50),

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ===============================
-- BOOKING SERVICES (Many-to-Many)
-- ===============================
CREATE TABLE booking_services (
    booking_id INT,
    service_id INT,

    PRIMARY KEY (booking_id, service_id),

    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- ===============================
-- PAYMENTS
-- ===============================
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INT NOT NULL,
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),

    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- ===============================
-- FEEDBACK
-- ===============================
CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    booking_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,

    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);