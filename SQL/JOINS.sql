
use 1_aug;
create table customer_id (c_id int , c_name varchar(30), c_age int );

-- add column m_id int 

alter table customer_id add column m_id int;

insert into customer_id value(101,'Henry',34,3),(102,'Jack',27,2),
(103,'Yeti',45,3),(104,'Alex',41,'1'),(105,'kin',31,6);

select * from customer_id;

create table movie_d (m_id int, m_name varchar(40), screen_id int );

insert into movie_d values(1,'Final Destination',6),(2,'Demon Slayer',4),
(3,'Titanic',1),(4,'John Wick',2),(5,'Dhol',5),(6,'Ohana',3);

select * from movie_d;

-- extract the movies book by customer

-- INNER JOIN

SELECT 
    c.c_id, c.c_name, m.m_name
FROM
    customer_d c
        INNER JOIN
    movie_d m ON c.m_id = m.m_id;
    
update customer_d set c_id= 106 where c_name='kin';

-- LEFT JOIN

select 
    c.c_id, c.c_name, m.m_name
FROM
    customer_d c
        left JOIN
    movie_d m ON c.m_id = m.m_id;
 
 -- RIGHT JOIN
 
select 
    c.c_id, c.c_name, m.m_name
FROM
    customer_d c
        right JOIN
    movie_d m ON c.m_id = m.m_id;
    
-- cross join

select * from customer_d cross join movie_d ;

 