-- Task 4: Warehouse Performance

select * from warehouses;

-- Find the top 3 warehouses with the highest average processing time.

SELECT Warehouse_ID, Warehouse_Name, Avg_Processing_Time_Min
FROM warehouses
ORDER BY Avg_Processing_Time_Min DESC
LIMIT 3;

-- Calculate total vs. delayed shipments for each warehouse. 

SELECT o.Warehouse_ID,
       COUNT(*) AS Total_Shipments,
       SUM(CASE WHEN o.Delay_Days>0 THEN 1 ELSE 0 END) AS Delayed_Shipments
FROM orders o
GROUP BY o.Warehouse_ID;

-- Use CTEs to find bottleneck warehouses where processing time > global average. 

WITH g AS (
  SELECT AVG(Avg_Processing_Time_Min) AS gavg FROM warehouses
)
SELECT w.*
FROM warehouses w, g
WHERE w.Avg_Processing_Time_Min > g.gavg;

-- Rank warehouses based on on-time delivery percentage. 

SELECT
  o.Warehouse_ID,
  ROUND(100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*),2) AS OnTime_Pct,
  DENSE_RANK() OVER (ORDER BY ROUND(100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*),2) DESC) AS Rank_OnTime
FROM orders o
GROUP BY o.Warehouse_ID;


