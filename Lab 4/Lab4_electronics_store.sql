USE electronics_store;

SELECT * FROM employee;

SELECT employee_id, user_name, first_name,
       last_name, position
FROM employee;

SELECT employee_id, user_name, first_name,
       last_name, position
FROM employee
ORDER BY employee_id
LIMIT 7;

SELECT DISTINCT position
FROM employee;

SELECT DISTINCT position
FROM employee
ORDER BY position ASC;

SELECT DISTINCT position
FROM employee
ORDER BY position DESC;


SELECT * FROM employee
WHERE position = 'Seller'
ORDER BY employment_date ASC;

SELECT * FROM employee
WHERE position IN ('Seller', 'Consultant')
AND employment_date > '2013-01-01'
ORDER BY employment_date DESC;

SELECT * FROM employee
WHERE position IN ('Seller', 'Consultant', 'Senior Consultant')
AND employment_date > '2013-01-01'
ORDER BY employment_date DESC;

SELECT * FROM employee
WHERE manager_id IS NULL OR store_id IS NOT NULL;

SELECT * FROM employee
WHERE bonus IS NOT NULL
AND YEAR(employment_date) = 2016;



SELECT first_name, last_name, position,
CASE
    WHEN position = 'Manager' THEN 'Management'
    WHEN position = 'Seller' THEN 'Sales'
    WHEN position LIKE '%Consultant%' THEN 'Consulting'
    ELSE 'Other'
END AS position_group
FROM employee;

SELECT employee_id AS ID,
       first_name AS Name,
       last_name AS Surname,
       position AS Job
FROM employee;



SELECT * FROM customer
ORDER BY last_name ASC;

SELECT DISTINCT supplier_name
FROM supplier
ORDER BY supplier_name ASC;

SELECT product_name, category_id, supplier_id, price
FROM product
WHERE product_name LIKE 'Dell%'
ORDER BY product_name ASC;

SELECT * FROM customer
WHERE gender = 'F'
AND birth_date BETWEEN '1990-01-01' AND '2000-12-31';



SELECT * FROM product
WHERE category_id = 1
AND product_description LIKE '%512 GB%'
AND amount > 0;

SELECT * FROM product
WHERE category_id IN (1, 3)
AND (product_description LIKE '%512 GB%'
OR product_description LIKE '%1 TB%')
AND amount > 0;

SELECT * FROM orders
WHERE employee_id IS NULL;