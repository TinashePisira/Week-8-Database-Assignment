 E-commerce Database Schema
--
-- This script creates a complete relational database for a simple e-commerce store.
-- It includes tables for customers, products, orders, and a junction table for
-- the many-to-many relationship between orders and products.
--

-- Create the database
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- --------------------------------------------------------
-- Table: Customers
-- Description: Stores customer information.
-- Constraints:
--   - PRIMARY KEY: CustomerID
--   - UNIQUE: Email (ensures each email is unique)
-- --------------------------------------------------------
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

-- --------------------------------------------------------
-- Table: CustomerAddresses
-- Description: Stores customer shipping addresses.
-- This table demonstrates a ONE-TO-ONE relationship with the Customers table.
-- Constraints:
--   - PRIMARY KEY: AddressID
--   - FOREIGN KEY: CustomerID (links to the Customers table)
--   - UNIQUE: CustomerID (ensures each customer has at most one address record)
-- --------------------------------------------------------
CREATE TABLE CustomerAddresses (
    AddressID INT AUTO_INCREMENT PRIMARY KEY,
    Street VARCHAR(255) NOT NULL,
    City VARCHAR(100) NOT NULL,
    PostalCode VARCHAR(20) NOT NULL,
    Country VARCHAR(100) NOT NULL,
    CustomerID INT NOT NULL UNIQUE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- --------------------------------------------------------
-- Table: Products
-- Description: Stores product information.
-- Constraints:
--   - PRIMARY KEY: ProductID
--   - NOT NULL: Name, Price, Stock
--   - CHECK: Price cannot be negative
-- --------------------------------------------------------
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2) NOT NULL CHECK (Price >= 0),
    Stock INT NOT NULL DEFAULT 0
);

-- --------------------------------------------------------
-- Table: Orders
-- Description: Stores order details.
-- This table demonstrates a ONE-TO-MANY relationship with the Customers table.
-- Constraints:
--   - PRIMARY KEY: OrderID
--   - FOREIGN KEY: CustomerID (links to the Customers table)
-- --------------------------------------------------------
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    TotalPrice DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- --------------------------------------------------------
-- Table: OrderItems
-- Description: A junction table for the MANY-TO-MANY relationship between
-- Orders and Products. This table stores the specific products included in each order.
-- Constraints:
--   - PRIMARY KEY: A composite key of OrderID and ProductID to ensure uniqueness
--   - FOREIGN KEY: OrderID (links to the Orders table)
--   - FOREIGN KEY: ProductID (links to the Products table)
-- --------------------------------------------------------
CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    PricePerItem DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (OrderItemID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE RESTRICT
);

--
-- End of SQL Schema