-- =================================
-- INSERT DATA FOR EASYTRAVEL (8 TABLE VERSION)
-- =================================


-- ===============================
-- ROLES
-- ===============================
INSERT INTO roles (role_name) VALUES
('ADMIN'),
('TRAVEL_AGENT'),
('CUSTOMER');


-- ===============================
-- USERS
-- ===============================
INSERT INTO users (username, password, email, role_id) VALUES
('admin1','pass','admin1@mail.com',1),
('agent1','pass','agent1@mail.com',2),
('cust1','pass','cust1@mail.com',3),
('cust2','pass','cust2@mail.com',3),
('cust3','pass','cust3@mail.com',3),
('cust4','pass','cust4@mail.com',3),
('cust5','pass','cust5@mail.com',3),
('cust6','pass','cust6@mail.com',3);


-- ===============================
-- CUSTOMERS
-- ===============================
INSERT INTO customers (user_id, first_name, last_name, phone, loyalty_points) VALUES
(3,'John','Smith','111111',120),
(4,'Anna','Brown','222222',250),
(5,'Carlos','Lopez','333333',180),
(6,'Maria','Garcia','444444',300),
(7,'Lucas','Martin','555555',60),
(8,'Sara','White','666666',420);


-- ===============================
-- SERVICES
-- ===============================
INSERT INTO services (service_name, service_type, location, description, price) VALUES

-- Flights
('Barcelona to Paris Flight','Flight','Paris','Economy flight BCN → Paris',150),
('Barcelona to Rome Flight','Flight','Rome','Economy flight BCN → Rome',110),
('Barcelona to London Flight','Flight','London','Business flight BCN → London',320),

-- Accommodation
('Paris Hotel Stay','Accommodation','Paris','4 star hotel with breakfast',200),
('Rome Resort Stay','Accommodation','Rome','Resort with pool',260),
('London City Hotel','Accommodation','London','Central hotel with wifi',180),

-- Taxi
('Private Airport Taxi','Taxi','Paris','Private airport transfer',60),
('Shared Airport Taxi','Taxi','Rome','Shared transfer',30),

-- Add-Ons
('Extra Baggage','Add-On','Flight','Additional luggage allowance',40),
('Guided City Tour','Add-On','City','Guided sightseeing tour',75),
('Adventure Activity','Add-On','Mountain','Outdoor adventure package',140);


-- ===============================
-- BOOKINGS
-- ===============================
INSERT INTO bookings (customer_id, total_price, status) VALUES
(1,410,'CONFIRMED'),
(2,400,'CONFIRMED'),
(3,620,'PENDING'),
(4,520,'CONFIRMED'),
(5,250,'CANCELLED'),
(6,700,'CONFIRMED'),
(1,350,'CONFIRMED'),
(2,480,'PENDING');


-- ===============================
-- BOOKING SERVICES
-- ===============================
INSERT INTO booking_services VALUES
(1,1),
(1,4),
(1,7),

(2,2),
(2,5),
(2,8),

(3,3),
(3,6),
(3,9),

(4,1),
(4,6),
(4,10),

(5,2),
(5,8),

(6,3),
(6,5),
(6,11),

(7,1),
(7,9),

(8,2),
(8,4),
(8,10);


-- ===============================
-- PAYMENTS
-- ===============================
INSERT INTO payments (booking_id, payment_method, amount) VALUES
(1,'Credit Card',410),
(2,'Bank Transfer',400),
(4,'Credit Card',520),
(6,'Loyalty Points',700),
(7,'Credit Card',350);


-- ===============================
-- FEEDBACK
-- ===============================
INSERT INTO feedback (booking_id, rating, comments) VALUES
(1,5,'Amazing holiday'),
(2,4,'Very enjoyable trip'),
(4,3,'Hotel was okay'),
(6,5,'Fantastic experience'),
(7,4,'Nice flight service');