-- Task 6: Shipment Tracking Analytics 

select * from shipment_tracking;

-- For each order, list the last checkpoint and time.

SELECT t.Order_ID, t.Checkpoint_Name, t.Checkpoint_Time
FROM shipment_tracking t
JOIN (
  SELECT Order_ID, MAX(Checkpoint_Time) AS last_time
  FROM shipment_tracking
  GROUP BY Order_ID
) m ON t.Order_ID = m.Order_ID AND t.Checkpoint_Time = m.last_time;


-- Find the most common delay reasons (excluding None). 

SELECT Delay_Reason, COUNT(*) AS cnt
FROM shipment_tracking
WHERE Delay_Reason IS NOT NULL AND LOWER(Delay_Reason) <> 'none'
GROUP BY Delay_Reason
ORDER BY cnt DESC;

-- Identify orders with >2 delayed checkpoints  

SELECT Order_ID
FROM shipment_tracking
WHERE Delay_Reason IS NOT NULL AND LOWER(Delay_Reason) <> 'none'
GROUP BY Order_ID
HAVING COUNT(*) > 2;

