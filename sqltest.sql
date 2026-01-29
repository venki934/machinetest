CREATE DATABASE sqltest;
use sqltest;
CREATE TABLE customer (custid INT PRIMARY KEY,custname VARCHAR(255),age INT,place VARCHAR(255));
INSERT INTO customer(custid,custname,age,place)VALUES
(1,'adhu',4,'kottayam'),
(2,'rithu',8,'chennai'),
(3,'pavi',20,'eroor'),
(4,'paru',25,'chennai'),
(5,'pammu',25,'kottayam');

SELECT age, COUNT(*) AS count
FROM customer
GROUP BY age
HAVING COUNT(*) > 1;



CREATE TABLE orders(orderid INT,product VARCHAR(255),price INT,custid INT,FOREIGN KEY (custid) REFERENCES customer(custid));
INSERT INTO orders(orderid,product,price,custid)
VALUES(20,'phone',2000,1),
(30,'laptop',4000,2),
(40,'AC',7000,3),
(50,'TV',6000,4),
(60,'CAR',9000,5),
(70,'WASHINGMACHINE',5000,5),
(80,'WATCH',7000,3);

SELECT 
    c.custname,
    o.product
FROM customer c
JOIN orders o ON c.custid = o.custid;



SELECT 
    c.custid,
    c.custname
FROM customer c
LEFT JOIN orders o ON c.custid = o.custid
WHERE o.orderid IS NULL;
