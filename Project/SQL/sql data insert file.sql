CREATE DATABASE flipkart_project;
USE flipkart_project;

CREATE TABLE orders(
  Order_ID        VARCHAR(50) PRIMARY KEY,
  Warehouse_ID    VARCHAR(50),
  Route_ID        VARCHAR(50),
  Agent_ID        VARCHAR(50),
  Order_Date      DATE,
  Expected_Delivery_Date DATE,
  Actual_Delivery_Date   DATE,
  Status          VARCHAR(30),
  Order_Value     DECIMAL(12,2)
);

-- ROUTES
CREATE TABLE routes(
  Route_ID        VARCHAR(50) PRIMARY KEY,
  Start_Location  VARCHAR(100),
  End_Location    VARCHAR(100),
  Distance_KM     DECIMAL(10,2),
  Travel_Time_Min INT,
  Traffic_Delay_Min INT
);

-- WAREHOUSES
CREATE TABLE warehouses(
  Warehouse_ID     VARCHAR(50) PRIMARY KEY,
  Warehouse_Name   VARCHAR(100),
  City             VARCHAR(100),
  Processing_Capacity INT,
  Avg_Processing_Time_Min INT
);

-- DELIVERY AGENTS
CREATE TABLE delivery_agents(
  Agent_ID        VARCHAR(50) PRIMARY KEY,
  Agent_Name      VARCHAR(100),
  Route_ID        VARCHAR(50),
  Avg_Speed_KMPH  DECIMAL(6,2),
  Delivery_Efficiency_Pct DECIMAL(5,2),
  Years_Experience DECIMAL(4,1)
);

-- SHIPMENT TRACKING
CREATE TABLE shipment_tracking(
  Shipment_ID     VARCHAR(50),
  Order_ID        VARCHAR(50),
  Route_ID        VARCHAR(50),
  Checkpoint_Name VARCHAR(100),
  Checkpoint_Time DATETIME,
  Delay_Reason    VARCHAR(100)
);

ALTER TABLE shipment_tracking
ADD COLUMN Delay_Minutes INT AFTER Delay_Reason;

SELECT * from shipment_tracking;

DESCRIBE shipment_tracking;

ALTER TABLE shipment_tracking
DROP COLUMN Checkpoint_Name;

ALTER TABLE shipment_tracking
CHANGE COLUMN Route_ID Checkpoint_Name VARCHAR(100);

SELECT * from warehouses;


