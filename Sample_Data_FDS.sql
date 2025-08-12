DROP DATABASE IF EXISTS food_delivery_service;

CREATE DATABASE food_delivery_service;

USE food_delivery_service;

CREATE TABLE Profile (
    ProfileID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    ProfileID INT,
    FOREIGN KEY (ProfileID) REFERENCES Profile(ProfileID)
);

CREATE TABLE Driver (
    DriverID INT PRIMARY KEY,
    Status VARCHAR(20),
    ProfileID INT,
    FOREIGN KEY (ProfileID) REFERENCES Profile(ProfileID)
);

CREATE TABLE Restaurant (
    RestaurantID INT PRIMARY KEY,
    Address VARCHAR(80),
    ProfileID INT,
    FOREIGN KEY (ProfileID) REFERENCES Profile(ProfileID)
);

CREATE TABLE DeliveryAddress (
    Address VARCHAR(80),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE PaymentMethod (
    PaymentInfo VARCHAR(80),
    BillingAddress VARCHAR(80),
    CustomerID INT, -- NULL if it is a Driver payout Bank Account
    DriverID INT, -- NULL if it is a Customer Payment Method
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID)
);

CREATE TABLE CuisineCategories (
    Category VARCHAR(20),
    RestaurantID INT,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID)
);

CREATE TABLE MenuItem (
    ItemID INT PRIMARY KEY,
    Name VARCHAR(50),
    Description VARCHAR(200),
    Availability VARCHAR(20),
    Price DECIMAL(5, 2),
    RestaurantID INT,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CurrentLocation VARCHAR(40), -- Location coordinates
    SpecialInstructions VARCHAR(100),
    PaymentStatus VARCHAR(20),
    DeliveryStatus VARCHAR(20),
    Subtotal DECIMAL(6, 2),
    DeliveryFees DECIMAL(5, 2),
    Taxes DECIMAL(5, 2),
    TimeEstimate INT, -- In minutes
    CreatedAt DATETIME,
    CustomerID INT,
    DriverID INT,
    RestaurantID INT,
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID)
);

CREATE TABLE OrderSelection (
    OrderID INT,
    ItemID INT,
    Quantity INT,
    Price DECIMAL(6, 2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ItemID) REFERENCES MenuItem(ItemID)
);

CREATE TABLE OrderHistory (
    CustomerID INT,
    OrderID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Inserting sample data
INSERT INTO Profile (ProfileID, Name, Email, Phone) VALUES
(0, 'Alex', 'alex@email.com', '1234567890'),
(1, 'Austin', 'austin@email.com', '2223334444'),
(2, 'Jacky', 'jacky@email.com', '3334445555'),
(3, 'John', 'john@email.com', '5556667777'),
(4, 'Mary', 'mary@email.com', '8889990000'),
(5, 'Mark', 'mark@email.com', '1234567890'),
(6, 'Bob', 'bob@email.com', '2223334444'),
(7, 'Brian', 'brian@email.com', '3334445555'),
(8, 'Steven', 'STEVEN@email.com', '5556667777'),
(9, 'Tom', 'Tom@email.com', '8889990000'),
(10, 'McDonalds', 'mcdonald@mcdonald.com', '4444444444'),
(11, 'Burger King', 'king@burgerking.com', '5555555555'),
(12, 'Dennys', 'denny@dennys.com', '2222222222'),
(13, 'Halal Guys', 'guy@halal.com', '5675677654'),
(14, 'Chipotle', 'chip@chipotle.com', '6786788877');

INSERT INTO Customer (CustomerID, ProfileID) VALUES
(100, 0),
(101, 1),
(102, 2),
(103, 3),
(104, 4);

INSERT INTO Driver (DriverID, Status, ProfileID) VALUES
(200, 'AVAILABLE', 5),
(201, 'BUSY', 6),
(202, 'AVAILABLE', 7),
(203, 'BUSY', 8),
(204, 'BUSY', 9);

INSERT INTO Restaurant (RestaurantID, Address, ProfileID) VALUES
(300, '123 HAPPY BLVD NYC', 10),
(301, '456 BURGER ST NYC', 11),
(302, '10 FOOD AVE NYC', 12),
(303, '99 MAIN ST NYC', 13),
(304, '76 HUNTER AVE NYC', 14);

INSERT INTO DeliveryAddress (Address, CustomerID) VALUES
('123 HUNTER AVE NYC', 100),
('456 HUNTER AVE NYC', 100),
('789 HUNTER AVE NYC', 101),
('3 WALL ST NYC', 102),
('2 BROADWAY NYC', 103),
('67 CANAL ST NYC', 104);

INSERT INTO PaymentMethod (PaymentInfo, BillingAddress, CustomerID, DriverID) VALUES
('12345341', '123 HUNTER AVE NYC', 100, NULL),
('12347423', '789 HUNTER AVE NYC', 101, NULL),
('55575665', '22 2ND ST NYC', NULL, 200),
('24353558', '33 3RD ST NYC', NULL, 201),
('98754289', '44 4TH ST NYC', NULL, 202);

INSERT INTO CuisineCategories (Category, RestaurantID) VALUES 
('American', 300), 	-- McDonalds
('Fast Food', 300),	-- McDonalds
('Burger', 300),	-- McDonalds
('Burger', 301), 	-- Burger King 
('Breakfast', 302),	-- Dennys 
('Rice', 303), 		-- Halal Guys
('Mexican', 304); 	-- Chipotle

INSERT INTO MenuItem (ItemID, Name, Description, Availability, Price, RestaurantID) VALUES
(400, '20 Piece Nuggets', '20 pieces of nuggets', 'AVAILABLE', 10.98, 300),
(401, 'Whopper', 'burger with vegetables', 'NOT AVAILABLE', 4.35, 301),
(402, 'Pancakes', '1 cake cooked in a pan', 'AVAILABLE', 1.99, 302),
(403, 'Chicken Over Rice', 'chicken on top of rice', 'AVAILABLE', 5.55, 303),
(404, 'Nachos', 'fried tortilla chips', 'NOT AVAILABLE', 6.50, 304);

INSERT INTO Orders (OrderID, CurrentLocation, SpecialInstructions, PaymentStatus, DeliveryStatus, Subtotal, DeliveryFees, Taxes, TimeEstimate, CreatedAt, CustomerID, DriverID, RestaurantID) VALUES
-- Order 1: Alex orders nuggets from McDonalds, delivered by Driver 200
(500, '40.7128,-74.0060', 'Extra sauce', 'Paid', 'Delivered', 10.98, 2.00, 0.88, 0, '2025-02-04', 100, 200, 300),
-- Order 2: Austin orders pancakes from Dennys, delivered by Driver 201
(501, '40.7306,-73.9352', 'No syrup', 'Paid', 'Delivered', 1.99, 1.50, 0.12, 0, '2025-04-18', 101, 201, 302),
-- Order 3: Jacky orders chicken over rice from Halal Guys, Driver 202
(502, '40.7580,-73.9855', 'Spicy', 'Pending', 'Preparing', 5.55, 2.00, 0.45, 25, '2025-05-04', 102, 202, 303),
-- Order 4: John orders whopper, Driver 203
(503, '40.7488,-73.9680', 'Extra lettuce', 'Refunded', 'Cancelled', 4.35, 1.50, 0.35, 15, '2025-06-14', 103, 203, 301),
-- Order 5: Mary orders nachos from Chipotle, Driver 204
(504, '40.7300,-74.0000', 'No cheese', 'Pending', 'Out for delivery', 6.50, 2.50, 0.50, 18, '2025-06-19', 104, 204, 304);

INSERT INTO OrderSelection (OrderID, ItemID, Quantity, Price) VALUES
(500, 400, 1, 10.98),  -- Alex ordered 20pc Nuggets
(501, 402, 1, 1.00),   -- Austin ordered Pancakes
(502, 403, 1, 5.00),   -- Jacky ordered Chicken Over Rice
(503, 401, 1, 4.00),   -- John ordered Whopper
(504, 404, 1, 6.00);   -- Mary ordered Nachos

INSERT INTO OrderHistory (CustomerID, OrderID) VALUES
(100, 500),
(101, 501),
(102, 502),
(103, 503),
(104, 504);