/* ============================================================
   RETAIL REVENUE & PROFITABILITY INTELLIGENCE
   COMPLETE SQL PROJECT

   Tools:
   MySQL

   Dataset:
   5,000 Customers
   85 Products
   30,000 Orders
   43,445 Order Items

   PROJECT FLOW:

   1. Create database
   2. Create tables
   3. Load CSV data
   4. Verify data
   5. Executive KPI analysis
   6. Monthly revenue & profit analysis
   7. Category profitability        <-- NEXT
   8. Product analysis
   9. Customer/RFM analysis
   10. Regional/channel analysis
   11. Discount/return analysis
   ============================================================ */


/* ============================================================
   PART 1 — CREATE DATABASE
   ============================================================ */

/*
CREATE DATABASE creates a new database in MySQL.

IF NOT EXISTS means:
"If the database already exists, don't give me an error."
*/

CREATE DATABASE IF NOT EXISTS retail_intelligence;


/*
USE tells MySQL:

"From now on, work inside retail_intelligence."
*/

USE retail_intelligence;



/* ============================================================
   PART 2 — CREATE TABLES
   ============================================================ */


/* ------------------------------------------------------------
   TABLE 1 — CUSTOMERS

   Stores information about customers.

   One row = one customer.
   ------------------------------------------------------------ */

CREATE TABLE IF NOT EXISTS customers (

    CustomerID VARCHAR(20) PRIMARY KEY,

    Segment VARCHAR(50),

    Region VARCHAR(50),

    SignupDate DATE,

    Recency INT,

    Frequency INT,

    Monetary DECIMAL(12,2),

    RFM_Score INT,

    RFMSegment VARCHAR(50)

);



/* ------------------------------------------------------------
   TABLE 2 — PRODUCTS

   Stores information about products.

   One row = one product.
   ------------------------------------------------------------ */

CREATE TABLE IF NOT EXISTS products (

    ProductID VARCHAR(20) PRIMARY KEY,

    Category VARCHAR(100),

    SubCategory VARCHAR(100),

    ProductName VARCHAR(255),

    ListPrice DECIMAL(12,2)

);



/* ------------------------------------------------------------
   TABLE 3 — ORDERS

   Stores information about orders.

   One row = one order.
   ------------------------------------------------------------ */

CREATE TABLE IF NOT EXISTS orders (

    OrderID VARCHAR(20) PRIMARY KEY,

    OrderDate DATE,

    CustomerID VARCHAR(20),

    Channel VARCHAR(50),

    PaymentMethod VARCHAR(50),

    /*
    CustomerID connects the order to the customer.
    */
    FOREIGN KEY (CustomerID)
        REFERENCES customers(CustomerID)

);



/* ------------------------------------------------------------
   TABLE 4 — ORDER_ITEMS

   Stores the individual products inside each order.

   One order can contain multiple order items.

   Example:

   Order O001
      → Laptop
      → Mouse
      → Keyboard

   Therefore OrderID can appear multiple times here.
   ------------------------------------------------------------ */

CREATE TABLE IF NOT EXISTS order_items (

    OrderItemID VARCHAR(20) PRIMARY KEY,

    OrderID VARCHAR(20),

    ProductID VARCHAR(20),

    Quantity INT,

    UnitPrice DECIMAL(12,2),

    Discount DECIMAL(10,4),

    Sales DECIMAL(12,2),

    Cost DECIMAL(12,2),

    Profit DECIMAL(12,2),

    ShippingDays INT,

    Returned VARCHAR(10),

    /*
    Connect order items to their order.
    */
    FOREIGN KEY (OrderID)
        REFERENCES orders(OrderID),

    /*
    Connect order items to the product.
    */
    FOREIGN KEY (ProductID)
        REFERENCES products(ProductID)

);



/* ============================================================
   PART 3 — VERIFY TABLE CREATION
   ============================================================ */

SHOW TABLES;



/* ============================================================
   PART 4 — ENABLE LOCAL CSV LOADING
   ============================================================

   We used MySQL Workbench's LOCAL INFILE method because
   the Import Wizard was giving foreign-key/truncate issues.

   This command enables local file loading on the server.
   ============================================================ */

SET GLOBAL local_infile = 1;



/* ============================================================
   PART 5 — LOAD CSV DATA
   ============================================================

   IMPORTANT:

   These paths correspond to where YOUR files were located:

   C:/Users/devansh/Desktop/
   Retail_Revenue_Customer_Profitability_Intelligence/data/

   We load in this order:

   1. customers
   2. products
   3. orders
   4. order_items

   WHY?

   Because of the foreign-key relationships.

   orders depends on customers.

   order_items depends on orders and products.
   ============================================================ */


/* ------------------------------------------------------------
   5A — LOAD CUSTOMERS
   ------------------------------------------------------------ */

LOAD DATA LOCAL INFILE
'C:/Users/devansh/Desktop/Retail_Revenue_Customer_Profitability_Intelligence/data/customers.csv'

INTO TABLE customers

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 ROWS

(
    CustomerID,
    Segment,
    Region,
    SignupDate,
    Recency,
    Frequency,
    Monetary,
    RFM_Score,
    RFMSegment
);



/* ------------------------------------------------------------
   5B — LOAD PRODUCTS
   ------------------------------------------------------------ */

LOAD DATA LOCAL INFILE
'C:/Users/devansh/Desktop/Retail_Revenue_Customer_Profitability_Intelligence/data/products.csv'

INTO TABLE products

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 ROWS

(
    ProductID,
    Category,
    SubCategory,
    ProductName,
    ListPrice
);



/* ------------------------------------------------------------
   5C — LOAD ORDERS
   ------------------------------------------------------------ */

LOAD DATA LOCAL INFILE
'C:/Users/devansh/Desktop/Retail_Revenue_Customer_Profitability_Intelligence/data/orders.csv'

INTO TABLE orders

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 ROWS

(
    OrderID,
    OrderDate,
    CustomerID,
    Channel,
    PaymentMethod
);



/* ------------------------------------------------------------
   5D — LOAD ORDER ITEMS
   ------------------------------------------------------------ */

LOAD DATA LOCAL INFILE
'C:/Users/devansh/Desktop/Retail_Revenue_Customer_Profitability_Intelligence/data/order_items.csv'

INTO TABLE order_items

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 ROWS

(
    OrderItemID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    Discount,
    Sales,
    Cost,
    Profit,
    ShippingDays,
    Returned
);



/* ============================================================
   PART 6 — VERIFY DATA LOADING
   ============================================================

   COUNT(*) = count every row in the table.
   ============================================================ */

SELECT
    'Customers' AS Table_Name,
    COUNT(*) AS Row_Count
FROM customers

UNION ALL

SELECT
    'Products',
    COUNT(*)
FROM products

UNION ALL

SELECT
    'Orders',
    COUNT(*)
FROM orders

UNION ALL

SELECT
    'Order Items',
    COUNT(*)
FROM order_items;



/*
EXPECTED RESULTS:

Customers       → 5,000
Products        → 85
Orders          → 30,000
Order Items     → 43,445
*/



/* ============================================================
   PART 7 — BASIC DATA CHECK
   ============================================================ */


/*
Look at a few customers.
*/

SELECT *
FROM customers
LIMIT 5;


/*
Look at a few products.
*/

SELECT *
FROM products
LIMIT 5;


/*
Look at a few orders.
*/

SELECT *
FROM orders
LIMIT 5;


/*
Look at a few order items.
*/

SELECT *
FROM order_items
LIMIT 5;



