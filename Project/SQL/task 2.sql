
-- Task 2

use flipkart_project;

-- Calculate delivery delay (in days) for each order 

ALTER TABLE orders ADD COLUMN Delay_Days INT;

UPDATE orders
SET Delay_Days = DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date);

-- Find Top 10 delayed routes based on average delay days. 

SELECT o.Route_ID, r.Start_Location, r.End_Location,
       ROUND(AVG(GREATEST(Delay_Days,0)),2) AS Avg_Delay_Days
FROM orders o
JOIN routes r USING(Route_ID)
GROUP BY o.Route_ID, r.Start_Location, r.End_Location
ORDER BY Avg_Delay_Days DESC
LIMIT 10;

-- Use window functions to rank all orders by delay within each warehouse

SELECT
  o.Warehouse_ID, o.Order_ID, o.Delay_Days,
  DENSE_RANK() OVER (PARTITION BY o.Warehouse_ID ORDER BY o.Delay_Days DESC) AS Delay_Rank
FROM orders o;
