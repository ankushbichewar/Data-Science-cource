-- task one

use flipkart_project;

-- Remove duplicate Order_IDs

DELETE o FROM orders o
JOIN (
  SELECT Order_ID, MAX(Actual_Delivery_Date) AS keep_date
  FROM orders
  GROUP BY Order_ID
) k ON o.Order_ID = k.Order_ID
WHERE o.Actual_Delivery_Date <> k.keep_date;

-- Replace null Traffic_Delay_Min with the average delay for that route.

UPDATE routes r
JOIN (
  SELECT Route_ID, ROUND(AVG(Traffic_Delay_Min)) AS avg_delay
  FROM routes
  WHERE Traffic_Delay_Min IS NOT NULL
  GROUP BY Route_ID
) a ON r.Route_ID = a.Route_ID
SET r.Traffic_Delay_Min = a.avg_delay
WHERE r.Traffic_Delay_Min IS NULL;


-- Convert all date columns into YYYY-MM-DD format using SQL functions. 

UPDATE orders
SET Order_Date = STR_TO_DATE(Order_Date, '%d/%m/%Y'); 

-- Ensure that no Actual_Delivery_Date is before Order_Date (flag such records)

ALTER TABLE orders ADD COLUMN Invalid_Date_Flag TINYINT DEFAULT 0;

UPDATE orders
SET Invalid_Date_Flag = (Actual_Delivery_Date < Order_Date);

-- here we take Actual_Delivery_Date < Order_Date means flag 0 

select * from orders;




