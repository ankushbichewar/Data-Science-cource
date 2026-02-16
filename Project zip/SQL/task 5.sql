-- Task 5: Delivery Agent Performance

use flipkart_project;

select * from delivery_agents;

-- Rank agents (per route) by on-time delivery percentage  

WITH s AS (
  SELECT Route_ID, Agent_ID,
         100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*) AS OnTime_Pct
  FROM orders
  GROUP BY Route_ID, Agent_ID
)
SELECT Route_ID, Agent_ID, ROUND(OnTime_Pct,2) AS OnTime_Pct,
       DENSE_RANK() OVER (PARTITION BY Route_ID ORDER BY OnTime_Pct DESC) AS Agent_Rank
FROM s;

-- Find agents with on-time % < 80%. 

SELECT Agent_ID, ROUND(100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*),2) AS OnTime_Pct
FROM orders
GROUP BY Agent_ID
HAVING OnTime_Pct < 80;

-- Compare average speed of top 5 vs bottom 5 agents using subqueries. 

WITH perf AS (
  SELECT Agent_ID,
         100.0*SUM(CASE WHEN Delay_Days<=0 THEN 1 END)/COUNT(*) AS OnTime_Pct
  FROM orders
  GROUP BY Agent_ID
),
ranked AS (
  SELECT d.Agent_ID, d.Avg_Speed_KMPH,
         DENSE_RANK() OVER (ORDER BY p.OnTime_Pct DESC) AS r_hi,
         DENSE_RANK() OVER (ORDER BY p.OnTime_Pct ASC)  AS r_lo
  FROM delivery_agents d
  JOIN perf p USING(Agent_ID)
)
SELECT 'Top5' AS GroupName, ROUND(AVG(Avg_Speed_KMPH),2) AS Avg_Speed
FROM ranked WHERE r_hi <= 5
UNION ALL
SELECT 'Bottom5', ROUND(AVG(Avg_Speed_KMPH),2)
FROM ranked WHERE r_lo <= 5;

