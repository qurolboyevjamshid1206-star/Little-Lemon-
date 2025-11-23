-- Create the database
CREATE DATABASE IF NOT EXISTS little_lemon;
USE little_lemon;

-- Drop tables if they exist (for re-runs)
DROP TABLE IF EXISTS OrderDeliveryStatus;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS MenuItems;
DROP TABLE IF EXISTS Menus;
DROP TABLE IF EXISTS Customers;

-- Customers table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100)
);

-- Employees table
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50)  NOT NULL,
    Salary DECIMAL(10,2)
);

-- Menu table
CREATE TABLE Menus (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    Cuisine VARCHAR(100) NOT NULL
);

-- MenuItems table
CREATE TABLE MenuItems (
    ItemID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Price DECIMAL(5,2) NOT NULL,
    MenuID INT,
    FOREIGN KEY (MenuID) REFERENCES Menus(MenuID)
);

-- Bookings table
CREATE TABLE Bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT,
    EmployeeID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Orders table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATETIME NOT NULL,
    Quantity INT NOT NULL,
    TotalCost DECIMAL(10,2) NOT NULL,
    BookingID INT,
    MenuItemID INT,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(ItemID)
);

-- OrderDeliveryStatus table (optional but many people include it)
CREATE TABLE OrderDeliveryStatus (
    DeliveryID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    DeliveryDate DATETIME,
    Status VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert sample data
INSERT INTO Customers (FullName, PhoneNumber, Email) VALUES
('John Doe', '1234567890', 'john@example.com'),
('Jane Smith', '0987654321', 'jane@example.com');

INSERT INTO Employees (Name, Role, Salary) VALUES
('Mario Rossi', 'Manager', 70000),
('Luigi Verdi', 'Waiter', 35000);

INSERT INTO Menus (Cuisine) VALUES ('Italian'), ('Greek');

INSERT INTO MenuItems (Name, Type, Price, MenuID) VALUES
('Greek Salad', 'Starters', 8.99, 2),
('Lemon Dessert', 'Desserts', 5.99, 2),    
('Pizza', 'Main Courses', 15.99, 1),
('Pasta', 'Main Courses', 12.99, 1);

INSERT INTO Bookings (BookingDate, TableNumber, CustomerID, EmployeeID) VALUES
('2025-11-25', 5, 1, 1),
('2025-11-26', 3, 2, 2);

INSERT INTO Orders (OrderDate, Quantity, TotalCost, BookingID, MenuItemID) VALUES
('2025-11-25 18:00:00', 2, 31.98, 1, 3),
('2025-11-26 19:30:00', 1, 8.99, 2, 1);
