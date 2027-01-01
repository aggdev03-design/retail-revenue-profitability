/* ============================================================
   ANALYSIS 3 — CATEGORY PROFITABILITY
   STEP 1: CONNECT PRODUCTS WITH TRANSACTIONS
   ============================================================

   BUSINESS QUESTION:

   We want to connect each transaction with the category
   of the product that was purchased.

   products table:
       ProductID
       Category

   order_items table:
       ProductID
       Sales
       Profit

   ProductID is common to both tables.

   This step only connects the information.
   It does NOT calculate totals yet.
   ============================================================ */

SELECT

    /* Category comes from products */
    p.Category,

    /* Individual transaction sales */
    oi.Sales,

    /* Individual transaction profit */
    oi.Profit

FROM products AS p

/* Connect products with their transactions */
JOIN order_items AS oi

    ON p.ProductID = oi.ProductID;