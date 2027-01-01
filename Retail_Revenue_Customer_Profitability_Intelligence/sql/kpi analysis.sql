/* ============================================================
   ANALYSIS 1 — EXECUTIVE KPIs
   ============================================================

   BUSINESS QUESTION:

   How is the business performing overall?

   We want to calculate the major business KPIs:

       1. Total Orders
       2. Total Customers
       3. Total Revenue
       4. Total Profit
       5. Profit Margin
       6. Average Order Value
       7. Average Shipping Days
       8. Return Rate

   TABLES USED:

       orders
           → OrderID
           → CustomerID

       order_items
           → Sales
           → Profit
           → ShippingDays
           → Returned

   CONNECTION:

       orders.OrderID
              ↓
       order_items.OrderID

   ============================================================ */


/* ------------------------------------------------------------
   STEP 1 — CONNECT ORDERS WITH ORDER ITEMS
   ------------------------------------------------------------

   We need customer/order information from 'orders'
   and financial/transaction information from 'order_items'.

   OrderID exists in both tables, so we JOIN them.
   ------------------------------------------------------------ */

SELECT

    o.OrderID,
    o.CustomerID,
    oi.Sales,
    oi.Profit,
    oi.ShippingDays,
    oi.Returned

FROM orders AS o

JOIN order_items AS oi

    ON o.OrderID = oi.OrderID;


/* ------------------------------------------------------------
   STEP 2 — CALCULATE EXECUTIVE KPIs
   ------------------------------------------------------------

   Now that the tables are connected, we calculate
   the overall business KPIs.

   IMPORTANT:

   There is NO GROUP BY here because we want
   one overall business-level result.
   ------------------------------------------------------------ */

SELECT

    /* Total number of unique orders */
    COUNT(DISTINCT o.OrderID) AS Total_Orders,

    /* Total number of unique customers */
    COUNT(DISTINCT o.CustomerID) AS Total_Customers,

    /* Total revenue */
    ROUND(
        SUM(oi.Sales),
        2
    ) AS Total_Revenue,

    /* Total profit */
    ROUND(
        SUM(oi.Profit),
        2
    ) AS Total_Profit,

    /*
       Profit Margin:

       Profit / Revenue × 100
    */
    ROUND(
        SUM(oi.Profit)
        /
        SUM(oi.Sales)
        * 100,
        2
    ) AS Profit_Margin,

    /*
       Average Order Value:

       Total Revenue / Number of Orders
    */
    ROUND(
        SUM(oi.Sales)
        /
        COUNT(DISTINCT o.OrderID),
        2
    ) AS Average_Order_Value,

    /*
       Average number of days required for shipping.
    */
    ROUND(
        AVG(oi.ShippingDays),
        2
    ) AS Avg_Shipping_Days,

    /*
       Return Rate:

       Count returned transaction rows
       and divide by total transaction rows.

       CASE WHEN:
       Returned = Yes → count 1
       Otherwise      → count 0
    */
    ROUND(
        SUM(
            CASE
                WHEN oi.Returned = 'Yes' THEN 1
                ELSE 0
            END
        )
        /
        COUNT(*)
        * 100,
        2
    ) AS Return_Rate

FROM orders AS o

JOIN order_items AS oi

    ON o.OrderID = oi.OrderID;