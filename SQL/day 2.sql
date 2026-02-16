CREATE DATABASE IF NOT EXISTS 1_AUG;
USE 1_AUG;

show tables;


show tables;

SELECT * FROM STUDENT;

drop table STUDENT;

show tables;

CREATE TABLE STUDENT (
    S_ID INT,
    S_NAME VARCHAR(30),
    S_MARKS FLOAT
);

INSERT INTO STUDENT VALUES
(107, 'Lin', 64),
(108, 'Tim', 75);

show tables;

select * from STUDENT;

-- update the table 

update  STUDENT set S_MARKS= 68 where S_ID = 104  limit 1;

select avg(S_MARKS) from STUDENT;

-- DELETE funtion removes information from the table based on condition

select * from STUDENT;

delete from STUDENT where S_ID= 107 limit 1;



INSERT INTO STUDENT VALUES
(101, 'Lin', 64),
(102, 'sam', 78),
(103, 'Lue', 54),
(104, 'taj', 74),
(105, 'ram', 90),
(110, 'RAJ', 35);

-- offset will skip the rows as the number defined and eastablishied the startir

select * from STUDENT LIMIT 3 offset 2; 

use world;

select * from city;

-- task : all city ending with land 

select * from city where name like '%land' ;

-- task : to extract the city having total 5 character in name

select * from city where name like '_____';

-- all city havingb third charector as T 

select * from city where name like '__T%' ;

use 1_aug ;

select * from airline_data;

-- task to get the all flights that having source is 'Delhi', 'Channai', 'kolkata','Mumbai'

-- IN : accessingb the values in collection

select * from airline_data where source in ('Delhi', 'Chennai', 'kolkata','Mumbai');

-- task : flights which are departing from all the airports except banglore channai
-- NOT IN 

select * from airline_data where source not in ('Bangalore' , 'Chennai');

select avg(fare) as Mean_fare from airline_data;

select count(*) as total_flights from airline_data;

-- unique values from the column 

select distinct(airline) from airline_data;

select * from airline_data;

SELECT MAX(fare) AS max_fare FROM airline_data;


