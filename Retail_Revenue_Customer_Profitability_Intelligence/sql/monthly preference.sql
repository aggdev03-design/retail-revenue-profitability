/* ============================================================
   ANALYSIS 2 — MONTHLY PERFORMANCE
   ============================================================

   BUSINESS QUESTION:

   How does business performance change over time?

   We want:

       1. Monthly Revenue
       2. Monthly Profit
       3. Month-over-Month Revenue Growth

   NEW SQL CONCEPTS:

       DATE_FORMAT()
       GROUP BY
       CTE (WITH)
       LAG()
       Window Functions

   ============================================================ */


/* ------------------------------------------------------------
   STEP 1 — CALCULATE MONTHLY REVENUE AND PROFIT
   ------------------------------------------------------------

   DATE_FORMAT converts the order date into:

       YYYY-MM

   Example:

       2024-01-15
            ↓
       2024-01

   GROUP BY then combines all transactions
   belonging to the same month.
   ------------------------------------------------------------ */

WITH monthly_sales AS (

    SELECT

        /*
           Convert OrderDate into Year-Month.

           Example:

           2024-01-15 → 2024-01
        */
        DATE_FORMAT(
            o.OrderDate,
            '%Y-%m'
        ) AS Month,

        /*
           Add all sales for the month.
        */
        SUM(oi.Sales) AS Revenue,

        /*
           Add all profit for the month.
        */
        SUM(oi.Profit) AS Profit

    FROM orders AS o

    JOIN order_items AS oi

        ON o.OrderID = oi.OrderID

    /*
       Create one group for every month.
    */
    GROUP BY
        DATE_FORMAT(
            o.OrderDate,
            '%Y-%m'
        )
)


/* ------------------------------------------------------------
   STEP 2 — CALCULATE MONTH-OVER-MONTH GROWTH
   ------------------------------------------------------------

   LAG() allows us to look at the previous month's
   revenue.

   Formula:

       Current Month Revenue
       -
       Previous Month Revenue
       -------------------------------- × 100
       Previous Month Revenue
   ------------------------------------------------------------ */

SELECT

    /* Month */
    Month,

    /* Monthly revenue */
    ROUND(
        Revenue,
        2
    ) AS Revenue,

    /* Monthly profit */
    ROUND(
        Profit,
        2
    ) AS Profit,

    /*
       Month-over-Month Revenue Growth.

       LAG(Revenue) gives us the previous month's revenue.
    */
    ROUND(
        (
            Revenue
            -
            LAG(Revenue) OVER (
                ORDER BY Month
            )
        )
        /
        NULLIF(
            LAG(Revenue) OVER (
                ORDER BY Month
            ),
            0
        )
        * 100,
        2
    ) AS MoM_Growth

FROM monthly_sales

/* Display months chronologically */
ORDER BY Month;