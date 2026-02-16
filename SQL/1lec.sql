CREATE DATABASE 1_AUG;

SHOW DATABASES;

USE 1_AUG;

SHOW TABLES;

CREATE TABLE STUDENT
(S_ID INT,
S_NAME VARCHAR(30),
S_MARKS FLOAT);


SHOW TABLES;

SELECT * FROM STUDENT;

-- CREATE, ALTER, DROP, TRUNCATE (DDL)
-- SELECT, INSERT, UPDATE, DELETE (DML)

INSERT INTO STUDENT VALUES 
(101,'John',98.36),
(102,'Henry',86),
(103,'Jack',78.52);

-- adding a colum
-- alter table table_name and column_name datatype

alter table STUDENT add column s_emil varchar(40);

select * from STUDENT;

-- change the datatype s_marks --> float to int
ALTER TABLE STUDENT MODIFY COLUMN s_marks int;

-- rename the column

alter table STUDENT rename column s_id to student_id;

alter table STUDENT rename column s_name to student_name , rename column s_marks to student_marks;



alter table STUDENT change column student_id student_reg INT;

alter table STUDENT change column student_marks student_overall_marks float;

select * from STUDENT;

-- strucuture of table 

describe STUDENT;

-- drop: Remove all the information including the strucuture of table

create database test_1;
drop database test_1;

-- truncate : it will empty the tabble removing all data keep structure as it is

truncate STUDENT;

select * from STUDENT;

show tables;

select * from airline_data;

-- filtering : extracat the required as per given condition

-- task : to extractb flight operted by air india

select * from airline_data where airline ='Air India' ;

-- flights which are are operted on the fare more than 5000

select * from airline_data where fare < 5500;

select * from airline_data where airline = 'Air India' and fare > 5000 and destination = 'Delhi';

-- sort airline

select * from airline_data order by fare;

use 1_aug;

select airline, max(fare) from airline_data group by airline order by max(fare) desc;

-- extract airline having max fare to greter than 5600
-- having  used to filter results

select airline, max(fare) as highest_fare from airline_data group by airline having highest_fare > 5600;


-- joins combing data from multiple tables as per requrmiment on top of common column

-- primary key --> Unique values and not null information
-- foregin key --> forming the relationship between two tables by pointing to the primary key in another table
