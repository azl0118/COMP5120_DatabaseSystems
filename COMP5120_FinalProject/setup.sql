-- COMP 5120 bookstore setup: run once on an empty schema

USE azl0118db;

CREATE TABLE db_subject (
    SubjectID INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

INSERT INTO db_subject (SubjectID, CategoryName) VALUES
(1, 'category1'),
(2, 'category2'),
(3, 'category3'),
(4, 'category4'),
(5, 'category5');

CREATE TABLE db_supplier (
    SupplierID INT PRIMARY KEY,
    CompanyName VARCHAR(100) NOT NULL,
    ContactLastName VARCHAR(100),
    ContactFirstName VARCHAR(100),
    Phone VARCHAR(30)
) ENGINE=InnoDB;

INSERT INTO db_supplier (SupplierID, CompanyName, ContactLastName, ContactFirstName, Phone) VALUES
(1, 'supplier1', 'company1', 'company1', '1111111111'),
(2, 'supplier2', 'company2', 'company2', '2222222222'),
(3, 'supplier3', 'company3', 'company3', '3333333333'),
(4, 'supplier4', 'company4', '', '4444444444');

CREATE TABLE db_shipper (
    ShipperID INT PRIMARY KEY,
    ShpperName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

INSERT INTO db_shipper (ShipperID, ShpperName) VALUES
(1, 'shipper1'),
(2, 'shipper2'),
(3, 'shipper3'),
(4, 'shipper4');

CREATE TABLE db_customer (
    CustomerID INT PRIMARY KEY,
    LastName VARCHAR(100),
    FirstName VARCHAR(100),
    Phone VARCHAR(30)
) ENGINE=InnoDB;

INSERT INTO db_customer (CustomerID, LastName, FirstName, Phone) VALUES
(1, 'lastname1', 'firstname1', '334-001-001'),
(2, 'lastname2', 'firstname2', '334-002-002'),
(3, 'lastname3', 'firstname3', '334-003-003'),
(4, 'lastname4', 'firstname4', '334-004-004');

CREATE TABLE db_employee (
    EmployeeID INT PRIMARY KEY,
    LastName VARCHAR(100),
    FirstName VARCHAR(100)
) ENGINE=InnoDB;

INSERT INTO db_employee (EmployeeID, LastName, FirstName) VALUES
(1, 'lastname5', 'firstname5'),
(2, 'lastname6', 'firstname6'),
(3, 'lastname6', 'firstname9');

CREATE TABLE db_book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200),
    UnitPrice DECIMAL(10,2),
    Author VARCHAR(100),
    Quantity INT,
    SupplierID INT,
    SubjectID INT,
    FOREIGN KEY (SupplierID) REFERENCES db_supplier(SupplierID),
    FOREIGN KEY (SubjectID) REFERENCES db_subject(SubjectID)
) ENGINE=InnoDB;

INSERT INTO db_book (BookID, Title, UnitPrice, Author, Quantity, SupplierID, SubjectID) VALUES
(1, 'book1', 12.34, 'author1', 5, 3, 1),
(2, 'book2', 56.78, 'author2', 2, 3, 1),
(3, 'book3', 90.12, 'author3', 10, 2, 1),
(4, 'book4', 34.56, 'author4', 12, 3, 2),
(5, 'book5', 78.90, 'author5', 5, 2, 2),
(6, 'book6', 12.34, 'author6', 30, 1, 3),
(7, 'book7', 56.90, 'author2', 17, 3, 4),
(8, 'book8', 33.44, 'author7', 2, 1, 3);

CREATE TABLE db_order (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    ShippedDate DATE,
    ShipperID INT,
    FOREIGN KEY (CustomerID) REFERENCES db_customer(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES db_employee(EmployeeID),
    FOREIGN KEY (ShipperID) REFERENCES db_shipper(ShipperID)
) ENGINE=InnoDB;

INSERT INTO db_order (OrderID, CustomerID, EmployeeID, OrderDate, ShippedDate, ShipperID) VALUES
(1, 1, 1, '2016-08-01', '2016-08-03', 1),
(2, 1, 2, '2016-08-04', NULL, NULL),
(3, 2, 1, '2016-08-01', '2016-08-04', 2),
(4, 4, 2, '2016-08-04', '2016-08-04', 1),
(5, 1, 1, '2016-08-04', '2016-08-05', 1),
(6, 4, 2, '2016-08-04', '2016-08-05', 1),
(7, 3, 1, '2016-08-04', '2016-08-04', 1);

CREATE TABLE db_order_detail (
    BookID INT,
    OrderID INT,
    Quantity INT,
    PRIMARY KEY (BookID, OrderID),
    FOREIGN KEY (BookID) REFERENCES db_book(BookID),
    FOREIGN KEY (OrderID) REFERENCES db_order(OrderID)
) ENGINE=InnoDB;

INSERT INTO db_order_detail (BookID, OrderID, Quantity) VALUES
(1, 1, 2),
(4, 1, 1),
(6, 2, 2),
(7, 2, 3),
(5, 3, 1),
(3, 4, 2),
(4, 4, 1),
(7, 4, 1),
(1, 5, 1),
(1, 6, 2),
(1, 7, 1);

SHOW TABLES;

SELECT 'db_subject' AS TableName, COUNT(*) AS RowCount FROM db_subject
UNION ALL
SELECT 'db_supplier' AS TableName, COUNT(*) AS RowCount FROM db_supplier
UNION ALL
SELECT 'db_shipper' AS TableName, COUNT(*) AS RowCount FROM db_shipper
UNION ALL
SELECT 'db_customer' AS TableName, COUNT(*) AS RowCount FROM db_customer
UNION ALL
SELECT 'db_employee' AS TableName, COUNT(*) AS RowCount FROM db_employee
UNION ALL
SELECT 'db_book' AS TableName, COUNT(*) AS RowCount FROM db_book
UNION ALL
SELECT 'db_order' AS TableName, COUNT(*) AS RowCount FROM db_order
UNION ALL
SELECT 'db_order_detail' AS TableName, COUNT(*) AS RowCount FROM db_order_detail;