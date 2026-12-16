USE company;

SELECT LPAD(employee_id, 5, '0') AS 'Employee ID',
       CONCAT_WS(' ', last_name, first_name) AS 'Full name',
       CONCAT(LOWER(first_name), '.', LOWER(last_name),
              '@company.com') AS 'Email'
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



SELECT COUNT(*) AS 'Count of Offices',
       COUNT(DISTINCT city) AS 'Count of Cities'
FROM department;

SELECT position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY position;

SELECT department_id AS 'Department ID',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY department_id;

SELECT department_id AS 'Department ID',
       position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee
GROUP BY department_id, position
ORDER BY COUNT(*) DESC;


SELECT d.department_name AS 'Department',
       e.position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee AS e
JOIN department AS d
ON e.department_id = d.department_id
WHERE e.position LIKE '%Seller%'
OR e.position LIKE '%Consultant%'
GROUP BY d.department_name, e.position
HAVING COUNT(*) > 0;

SELECT d.department_name AS 'Department',
       e.position AS 'Position',
       COUNT(*) AS 'Count of Employees'
FROM employee AS e
JOIN department AS d
ON e.department_id = d.department_id
WHERE d.city = 'Lviv'
GROUP BY d.department_name, e.position
HAVING COUNT(*) = 1;

SELECT d.department_name AS 'Department',
       e.first_name,
       e.last_name,
       e.position,
       COUNT(i.invoice_id) AS 'Count of Sales'
FROM employee AS e
JOIN department AS d
ON e.department_id = d.department_id
JOIN invoice AS i
ON e.employee_id = i.employee_id
GROUP BY d.department_name, e.employee_id,
         e.first_name, e.last_name, e.position
HAVING COUNT(i.invoice_id) > 10;



SELECT LPAD(product_id, 4, '0') AS 'Product ID',
       CONCAT(manufacture, ' :: ',
              TRIM(SUBSTRING_INDEX(product_name, '/', 1))) AS 'Product Name',
       UPPER(CONCAT(product_type, ' - ', category)) AS 'Category'
FROM product
ORDER BY manufacture;



SELECT LPAD(MONTH(i.transaction_moment), 2, '0') AS 'Month',
       SUM(o.quantity * p.price) AS 'Total revenue',
       CONCAT('Quater ', QUARTER(i.transaction_moment),
              ' - ', YEAR(i.transaction_moment)) AS 'Sales Period'
FROM invoice AS i
JOIN orders AS o
ON i.invoice_id = o.invoice_id
JOIN product AS p
ON o.product_id = p.product_id
GROUP BY 1, 3
ORDER BY MIN(i.transaction_moment);


SELECT p.product_id,
       p.product_name,
       SUM(o.quantity * p.price) AS 'Total revenue'
FROM product AS p
JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.quantity * p.price) > 50000
ORDER BY SUM(o.quantity * p.price) DESC;

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(o.quantity * p.price) AS 'Total revenue'
FROM customer AS c
JOIN invoice AS i
ON c.customer_id = i.customer_id
JOIN orders AS o
ON i.invoice_id = o.invoice_id
JOIN product AS p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY SUM(o.quantity * p.price) DESC
LIMIT 10;