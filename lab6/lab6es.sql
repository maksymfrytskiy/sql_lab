USE electronics_store;

SELECT LPAD(employee_id, 5, '0') AS 'Employee ID',
       CONCAT_WS(' ', last_name, first_name) AS 'Full name',
       CONCAT(LOWER(first_name), '.', LOWER(last_name),
              '@electronics-store.com') AS 'Email'
FROM employee;


SELECT first_name AS 'First name',
       last_name AS 'Last name',
       DATE_FORMAT(employment_date, '%d %M %Y') AS 'Date of hiring',
       FORMAT(DATEDIFF(CURDATE(), employment_date) / 365.25, 1) AS 'Length of service',
       TIMESTAMPDIFF(YEAR, employment_date, CURDATE()) AS 'Years of service'
FROM employee;


SELECT 'Count of all employees' AS 'Bonus eligible',
       COUNT(*) AS 'Count of employees'
FROM employee

UNION

SELECT 'Count of employees who received bonus',
       COUNT(*)
FROM employee
WHERE bonus IS NOT NULL;

SELECT MIN(rate) AS 'Lowest salary',
       MAX(rate) AS 'Highest salary',
       FORMAT(AVG(bonus), 2) AS 'Average Bonus by Employee',
       FORMAT(SUM(bonus) / COUNT(*), 2) AS 'Average Bonus by Company'
FROM employee;


SELECT COUNT(*) AS 'Count of Stores',
       COUNT(DISTINCT city) AS 'Count of Cities'
FROM store;

SELECT position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY position;

SELECT store_id AS 'Store ID',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY store_id;

SELECT store_id AS 'Store ID',
       position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY store_id, position
ORDER BY COUNT(*) DESC;



SELECT s.store_name AS 'Store',
       e.position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee AS e
JOIN store AS s
ON e.store_id = s.store_id
GROUP BY s.store_id, s.store_name, e.position
HAVING COUNT(*) > 1;

SELECT s.store_name AS 'Store',
       e.position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee AS e
JOIN store AS s
ON e.store_id = s.store_id
WHERE s.city = 'Lviv'
GROUP BY s.store_id, s.store_name, e.position
HAVING COUNT(*) = 1
ORDER BY s.store_name;

SELECT s.store_name AS 'Store',
       e.first_name,
       e.last_name,
       e.position,
       COUNT(o.orders_id) AS 'Count of Sales'
FROM employee AS e
JOIN store AS s
ON e.store_id = s.store_id
JOIN orders AS o
ON e.employee_id = o.employee_id
GROUP BY s.store_name, e.employee_id,
         e.first_name, e.last_name, e.position
HAVING COUNT(o.orders_id) > 10
ORDER BY COUNT(o.orders_id) DESC;


SELECT LPAD(p.product_id, 4, '0') AS 'Product ID',
       CONCAT(s.supplier_name, ' :: ',
              TRIM(SUBSTRING_INDEX(p.product_name, '/', 1))) AS 'Product Name',
       UPPER(c.category_name) AS 'Category'
FROM product AS p
JOIN supplier AS s
ON p.supplier_id = s.supplier_id
JOIN category AS c
ON p.category_id = c.category_id
ORDER BY s.supplier_name;



SELECT LPAD(MONTH(o.order_datetime), 2, '0') AS 'Month',
       SUM(oi.amount * oi.unit_price) AS 'Total revenue',
       CONCAT('Quater ', QUARTER(o.order_datetime),
              ' - ', YEAR(o.order_datetime)) AS 'Sales Period'
FROM orders AS o
JOIN order_item AS oi
ON o.orders_id = oi.orders_id
GROUP BY 1, 3
ORDER BY MIN(o.order_datetime);


SELECT p.product_id,
       p.product_name,
       SUM(oi.amount * oi.unit_price) AS 'Total revenue'
FROM product AS p
JOIN order_item AS oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.amount * oi.unit_price) > 50000
ORDER BY SUM(oi.amount * oi.unit_price) DESC;

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(oi.amount * oi.unit_price) AS 'Total revenue'
FROM customer AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
JOIN order_item AS oi
ON o.orders_id = oi.orders_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY SUM(oi.amount * oi.unit_price) DESC
LIMIT 10;