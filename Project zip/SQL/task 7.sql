-- Task 7: Advanced KPI Reporting

-- Calculate KPIs using SQL queries: 

-- Average Delivery Delay per Region (Start_Location). 

SELECT r.Start_Location AS Region,
       ROUND(AVG(GREATEST(o.Delay_Days,0)),2) AS Avg_Delay_Days
FROM orders o
JOIN routes r USING(Route_ID)
GROUP BY r.Start_Location
ORDER BY Avg_Delay_Days DESC;  

-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100. 

SELECT ROUND(100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*),2) AS OnTime_Delivery_Pct
FROM orders;

-- Average Traffic Delay per Route. 

SELECT Route_ID, ROUND(AVG(Traffic_Delay_Min),2) AS Avg_Traffic_Delay_Min
FROM routes
GROUP BY Route_ID
ORDER BY Avg_Traffic_Delay_Min DESC;
