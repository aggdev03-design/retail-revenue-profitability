USE retail_intelligence;

-- Q1: Monthly revenue, profit and MoM growth
WITH m AS (
    SELECT DATE_FORMAT(o.OrderDate,'%Y-%m') month,
           SUM(oi.Sales) sales, SUM(oi.Profit) profit
    FROM orders o JOIN order_items oi ON o.OrderID=oi.OrderID
    GROUP BY DATE_FORMAT(o.OrderDate,'%Y-%m')
)
SELECT month, sales, profit,
       ROUND((sales-LAG(sales) OVER(ORDER BY month))
             /NULLIF(LAG(sales) OVER(ORDER BY month),0)*100,2) mom_growth_pct
FROM m ORDER BY month;

-- Q2: Rank products by profit within each category
SELECT p.Category,p.ProductName,SUM(oi.Profit) profit,
       DENSE_RANK() OVER(PARTITION BY p.Category ORDER BY SUM(oi.Profit) DESC) category_rank
FROM products p JOIN order_items oi ON p.ProductID=oi.ProductID
GROUP BY p.Category,p.ProductName;

-- Q3: Revenue vs profitability matrix
SELECT p.ProductName,p.Category,SUM(oi.Sales) sales,SUM(oi.Profit) profit,
       ROUND(SUM(oi.Profit)/NULLIF(SUM(oi.Sales),0)*100,2) margin_pct
FROM products p JOIN order_items oi ON p.ProductID=oi.ProductID
GROUP BY p.ProductName,p.Category
ORDER BY sales DESC;

-- Q4: Discount-band profitability
SELECT
 CASE WHEN Discount=0 THEN '0%'
      WHEN Discount<=0.10 THEN '5-10%'
      WHEN Discount<=0.20 THEN '15-20%'
      ELSE '25%+' END discount_band,
 SUM(Sales) sales,SUM(Profit) profit,
 ROUND(SUM(Profit)/NULLIF(SUM(Sales),0)*100,2) margin_pct
FROM order_items
GROUP BY discount_band
ORDER BY margin_pct DESC;

-- Q5: Top customers by profit contribution
WITH cp AS (
 SELECT CustomerID,SUM(Profit) profit FROM orders o
 JOIN order_items oi ON o.OrderID=oi.OrderID GROUP BY CustomerID
),
ranked AS (
 SELECT *, SUM(profit) OVER() total_profit,
        SUM(profit) OVER(ORDER BY profit DESC ROWS UNBOUNDED PRECEDING) cumulative_profit
 FROM cp
)
SELECT CustomerID,profit,
 ROUND(profit/NULLIF(total_profit,0)*100,2) contribution_pct,
 ROUND(cumulative_profit/NULLIF(total_profit,0)*100,2) cumulative_pct
FROM ranked ORDER BY profit DESC;

-- Q6: Repeat purchase rate
WITH c AS (
 SELECT CustomerID,COUNT(DISTINCT OrderID) orders
 FROM orders GROUP BY CustomerID
)
SELECT ROUND(AVG(orders>1)*100,2) repeat_customer_rate_pct FROM c;

-- Q7: Return rate and shipping relationship
SELECT ShippingDays,
       COUNT(*) items,
       ROUND(AVG(Returned='Yes')*100,2) return_rate_pct
FROM order_items
GROUP BY ShippingDays ORDER BY ShippingDays;

-- Q8: Regional/channel performance
SELECT c.Region,o.Channel,SUM(oi.Sales) sales,SUM(oi.Profit) profit,
       ROUND(SUM(oi.Profit)/NULLIF(SUM(oi.Sales),0)*100,2) margin_pct,
       ROUND(AVG(oi.ShippingDays),2) avg_shipping_days
FROM orders o
JOIN customers c ON o.CustomerID=c.CustomerID
JOIN order_items oi ON o.OrderID=oi.OrderID
GROUP BY c.Region,o.Channel;

-- Q9: Customers at risk
SELECT CustomerID,Recency,Frequency,Monetary,RFMSegment
FROM customers
WHERE RFMSegment='At Risk'
ORDER BY Monetary DESC;

-- Q10: 80/20 product contribution
WITH p AS (
 SELECT ProductID,SUM(Sales) sales FROM order_items GROUP BY ProductID
),
r AS (
 SELECT *,SUM(sales) OVER() total_sales,
        SUM(sales) OVER(ORDER BY sales DESC ROWS UNBOUNDED PRECEDING) cumulative_sales
 FROM p
)
SELECT ProductID,sales,
       ROUND(cumulative_sales/NULLIF(total_sales,0)*100,2) cumulative_sales_pct
FROM r ORDER BY sales DESC;