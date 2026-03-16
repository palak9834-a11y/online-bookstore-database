
-- Online Bookstore Management System
-- SQL DDL Assignment Script

-- SECTION A: TABLE CREATION

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50),
    DOB DATE
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100) UNIQUE
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200) UNIQUE,
    AuthorID INT,
    CategoryID INT,
    Price DECIMAL(10,2) CHECK (Price > 0),
    Stock INT CHECK (Stock >= 0),
    PublishedYear YEAR
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(255)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE OrderDetails (
    OrderID INT,
    BookID INT,
    Quantity INT CHECK (Quantity > 0),
    Price DECIMAL(10,2) CHECK (Price > 0.01),
    PRIMARY KEY (OrderID, BookID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    Method VARCHAR(20) DEFAULT 'Cash'
);

CREATE TABLE DeliveryAgents (
    AgentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(15) UNIQUE,
    Region VARCHAR(10) DEFAULT 'North'
);

-- SECTION B: FOREIGN KEYS

ALTER TABLE Books
ADD FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID);

ALTER TABLE Books
ADD FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID);

ALTER TABLE Orders
ADD FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE OrderDetails
ADD FOREIGN KEY (OrderID) REFERENCES Orders(OrderID);

ALTER TABLE OrderDetails
ADD FOREIGN KEY (BookID) REFERENCES Books(BookID);

ALTER TABLE Payments
ADD FOREIGN KEY (OrderID) REFERENCES Orders(OrderID);

-- SECTION C: ALTER TABLE OPERATIONS

ALTER TABLE Books ADD ISBN VARCHAR(20);
ALTER TABLE Books ADD CONSTRAINT unique_isbn UNIQUE (ISBN);
ALTER TABLE Books MODIFY Stock TINYINT;
ALTER TABLE Books RENAME COLUMN PublishedYear TO YearPublished;

ALTER TABLE Customers ADD DateOfBirth DATE;

-- SECTION D: DELIVERY TEAM CHANGES

RENAME TABLE DeliveryAgents TO DeliveryTeam;
ALTER TABLE DeliveryTeam RENAME COLUMN Region TO AssignedRegion;

-- SECTION E: ORDER DETAILS MODIFICATION

ALTER TABLE OrderDetails ADD Discount DECIMAL(5,2) DEFAULT 0;

-- SECTION F: VIEW CREATION

CREATE VIEW TopSellingBooks AS
SELECT b.BookID, b.Title, SUM(o.Quantity) AS TotalSold
FROM Books b
JOIN OrderDetails o ON b.BookID = o.BookID
GROUP BY b.BookID, b.Title;

-- SECTION G: ADDITIONAL TABLES

CREATE TABLE ReturnRequests (
    ReturnID INT PRIMARY KEY,
    OrderID INT,
    Reason VARCHAR(255),
    Status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE Wishlists (
    CustomerID INT,
    BookID INT,
    PRIMARY KEY (CustomerID, BookID)
);

-- Rename examples
RENAME TABLE Wishlists TO CustomerWishlists;
RENAME TABLE CustomerWishlists TO Wishlists;

-- Example truncate
TRUNCATE TABLE Payments;

-- Example drop
DROP TABLE IF EXISTS DeliveryTeam;

-- CHECK TABLES
SHOW TABLES;
