CREATE DATABASE advance_sql;
USE advance_sql;
-- Q1:What is common Table Expression (CTE) and how 
-- does it improve SQL query readability?
-- A common table Expression is a temporary named 
-- set created using the WITH clause that can be 
-- used within a sql query .It helps breaks complex
-- queries into smaller and more readable parts ,
-- making the query easier to understand ,debug and 
-- maintain

-- Q2:Why are some view updatable while others are 
-- read only?Expalin with an example
-- A view is updatable when it is created from a single
-- table without complex operations like join ,GROUP
-- BY,aggregate function (sum,COUNT),DISTINCT,or
-- subqueries. 
-- A view becomes read only when it contain these 
-- complex operation because the database cannot 
-- clearly determine how to update the original data
-- updatable with example
CREATE VIEW student_view AS
SELECT student_id, name,course
FROM student_performance;
UPDATE student_view
SET name='Rahul'
WHERE student_id=101;
-- Read only view example:
CREATE VIEW course_avg AS
SELECT course,AVG(score) AS avg_score
FROM student_performance
GROUP BY course;
-- this is read only because AVG() and group by are 
-- used
-- Q3:what advantages do stored procedure offer 
-- compared to writing raw sql queries repeatedly?
-- ANSWER:
-- Stored procedure are pre written sql programs 
-- stored in the database that can be excuted 
-- whenever needed .they provide several advantages 
-- over wqriting raw sql queries repeatedly 
-- Advantages:
-- 1. Code Reusability: Write once, use many times
-- 2. Better performance
-- 3: security
-- 4: easy maintainence
-- 5: reduce network traffic
-- example:
-- DELIMITER//
-- CREATE PROCEDURE Get student data ()
-- BEGIN
SELECT* FROM student_performance
-- END//
-- DELIMITER;
-- cALL get studentdata();

-- Q4:What is the purpose of triggers in data base?
-- mention one use where trigger is esential
-- ANSWER: 
-- A trigger is a special database object that 
-- automatically  executes when a specific events 
-- occurs on a table ,such as insert update or delete
-- purpose of triggers
-- 1: Automatically enforce buisness rule
-- 2: Maintain data integrity 
-- 3: Track changes in data (audit logging)
-- 4: Automatically update related tables
-- 5: prevent invalid operation 
-- Example use case where trigger us essential 
-- CREATE TRIGGER salary_audit
-- AFTER update on employees
-- FOR EACH ROW
-- INSERT INTO audit_log(employee_id,old_salary,
-- new_salary);
-- Triggers are useful for automatic actions and 
-- maintaining database consistency
-- Q5: Expalin theneed for data modelling and 
-- normalization when designing a database?
-- Data modelling and normalization are important 
-- when designing a database because they help 
-- organise data properly reduce redundancy 
-- and improve data consistency
-- Dta modelling 
-- data modelling is the proses of defining how data 
-- will be stored ,related ,structured in database
-- it helps in  creating tables relationship key efficiently
-- Need fo data modelling 
-- 1:organise data in structured way 
-- 2: defines relationship between tables
-- 3: improve database design and performance
-- 4: makes data easy to amange and understand
-- Normalization: 
-- Normalization is the process of organising data 
-- multiple related table to reduce duplicate 
-- dat and maintain consistency
-- Need for normalization: 
-- 1: Removes dta redxundancy
-- 2: improves data integrity 
-- 3: prevents update ,insert, and delete anomalies
-- 4: saves storage space
CREATE DATABASE advance_sql;
USE advance_sql;
CREATE TABLE products (
productID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
price DECIMAL(10,2)
);
INSERT INTO products VALUES
(1,'keyboard','electronics', 1200),
(2,'Mouse','Electronics',800),
(3,'chair','Furniture',2500),
(4,'Desk','Furniture',5500);
CREATE TABLE sales (
SaleID INT PRIMARY KEY,
productID INT,
Quantity INT,
SaleDate DATE,
FOREIGN KEY(productID) REFERENCES products(productID)
);
INSERT INTO sales VALUES 
(1,1,4,'2024-01-05'),
(2,2,10,'2024-01-06'),
(3,3,2,'2024-01-10'),
(4,4,1,'2024-01-11');
SELECT*FROM sales;
-- Q6:Write a CTE to calculate the total revenue 
-- for each product (revenue= price *Quantity)
-- and return only products hwre revenue >3000."
-- Rvenue= price*quantity
-- price= 1200
-- quaqntity = 4
-- revenue= 4800
-- 4800>3000
WITH Revenue_CTE AS (
SELECT
p.ProductID,
p.ProductName,
p.Price,
s.Quantity,
(p.price*s.Quantity) AS Revenue
FROM Products p
JOIN Sales s
ON p.ProductID = s.ProductID
)
SELECT*
FROM Revenue_CTE
WHERE Revenue>3000;
-- Q7: Create a view named V_category summary that 
-- shows
CREATE VIEW V_CategorySummary AS
SELECT 
category,
COUNT(*) AS Totalproducts,
AVG(price) AS Averageprice
FROM products
GROUP BY category;
SELECT* FROM V_categorySummary;
-- Q8:Create an updatable view containing productID,
-- product Name, and price. THen update the price
-- of productID = 1 using the view.
CREATE VIEW product_view AS
SELECT
ProductID,
productName,
price
FROM Products;
SELECT*FROM Product_view;
UPDATE product_view
SET price= 1500
WHERE productID =1;
-- Q9:Create a stored procedure thet accepts a 
-- category and return all products belonging to 
-- that category
DELIMITER //

CREATE PROCEDURE GetproductsByCategory(IN cat_name
VARCHAR(50))
BEGIN
SELECT*
FROM products
WHERE category= cat_name;
END//

DELIMITER  ;
CALL Getproductsbycategory('Electronics');
-- Q10:Create an AFTER DELETE trigger on products
-- table archieves deleted product rows into
-- ProductArchieve table
CREATE TABLE ProductArchive(
ProductID INT,
ProductName VARCHAR(100),
Category VARCHAR(50),
price DECIMAL(10,2),
DeletedAt DATETIME
);
DELIMITER //

CREATE TRIGGER AfterProductDelete
AFTER DELETE ON products
FOR EACH ROW
BEGIN
INSERT INTO productArchive
VALUES (
OLD.productID,
OLD.ProductName,
OLD.Category,
OLD.price,
NOW()
);
END //

DELIMITER ;
DELETE FROM Sales
WHERE productID= 2;

DELETE FROM Products
WHERE productID = 2;
SELECT*FROM productArchive;













 















































 















--











-- ANSWER:












 








































-- 