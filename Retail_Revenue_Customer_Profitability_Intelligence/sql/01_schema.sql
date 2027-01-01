CREATE DATABASE IF NOT EXISTS retail_intelligence;
USE retail_intelligence;

CREATE TABLE customers (
    CustomerID VARCHAR(20) PRIMARY KEY,
    Segment VARCHAR(30),
    Region VARCHAR(20),
    SignupDate DATE,
    Recency INT,
    Frequency INT,
    Monetary DECIMAL(14,2),
    RFM_Score INT,
    RFMSegment VARCHAR(30)
);

CREATE TABLE products (
    ProductID VARCHAR(20) PRIMARY KEY,
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    ProductName VARCHAR(100),
    ListPrice DECIMAL(12,2)
);

CREATE TABLE orders (
    OrderID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE,
    CustomerID VARCHAR(20),
    Channel VARCHAR(30),
    PaymentMethod VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

CREATE TABLE order_items (
    OrderItemID VARCHAR(20) PRIMARY KEY,
    OrderID VARCHAR(20),
    ProductID VARCHAR(20),
    Quantity INT,
    UnitPrice DECIMAL(12,2),
    Discount DECIMAL(5,2),
    Sales DECIMAL(14,2),
    Cost DECIMAL(14,2),
    Profit DECIMAL(14,2),
    ShippingDays INT,
    Returned VARCHAR(5),
    FOREIGN KEY (OrderID) REFERENCES orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);