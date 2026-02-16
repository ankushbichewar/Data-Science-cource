
-- Task 3: Route Optimization Insights 

--  For each route, calculate: 

-- 1. Average delivery time (in days)

use flipkart_project;


SELECT 
    o.Route_ID,
    ROUND(AVG(DATEDIFF(o.Actual_Delivery_Date, o.Order_Date)), 2) AS Avg_Delivery_Time_Days
FROM orders o
GROUP BY o.Route_ID;

-- 2. Average traffic delay. 

SELECT 
    r.Route_ID,
    ROUND(AVG(r.Traffic_Delay_Min), 2) AS Avg_Traffic_Delay_Min
FROM routes r
GROUP BY r.Route_ID;

-- 3. Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min.

SELECT 
    r.Route_ID,
    r.Distance_KM,
    ROUND(r.Distance_KM / NULLIF(AVG(r.Travel_Time_Min), 0), 3) AS Efficiency_Ratio
FROM routes r
GROUP BY r.Route_ID, r.Distance_KM;


-- Identify 3 routes with the worst efficiency ratio. 

SELECT Route_ID, Start_Location, End_Location, 
       ROUND(Distance_KM / NULLIF(Travel_Time_Min,0),3) AS Efficiency
FROM routes
ORDER BY Efficiency ASC
LIMIT 3;

-- Find routes with >20% delayed shipments. 

select * from routes;

SELECT o.Route_ID,
  100.0*SUM(CASE WHEN o.Delay_Days>0 THEN 1 ELSE 0 END)/COUNT(*) AS Delayed_Pct
FROM orders o
GROUP BY o.Route_ID
HAVING Delayed_Pct > 20;

-- Recommend potential routes for optimization. 

WITH bad_eff AS (
  SELECT Route_ID FROM routes
  ORDER BY (Distance_KM/NULLIF(Travel_Time_Min,0)) ASC LIMIT 5
),
high_delay AS (
  SELECT o.Route_ID
  FROM orders o
  GROUP BY o.Route_ID
  HAVING 100.0*SUM(CASE WHEN o.Delay_Days>0 THEN 1 END)/COUNT(*) > 20
)
SELECT r.Route_ID, r.Start_Location, r.End_Location, r.Traffic_Delay_Min
FROM routes r
WHERE r.Route_ID IN (SELECT Route_ID FROM bad_eff UNION SELECT Route_ID FROM high_delay)
ORDER BY r.Traffic_Delay_Min DESC;





