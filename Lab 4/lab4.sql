USE company;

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


SELECT employee_id, user_name, first_name,
       last_name, position, employment_date
FROM employee
WHERE position = 'Seller'
ORDER BY employment_date ASC;


SELECT employee_id, user_name, first_name,
       last_name, position, employment_date
FROM employee
WHERE (position = 'Seller'
       OR position = 'Consultant')
AND employment_date > '2013-01-01'
ORDER BY employment_date DESC;


SELECT first_name, last_name, position,
       employment_date
FROM employee
WHERE position IN ('Seller', 'Consultant',
                   'Senior Consultant')
AND employment_date > '2013-01-01'
ORDER BY employment_date DESC;
SELECT employee_id, last_name, first_name,
       position, manager_id, department_id
FROM employee
WHERE manager_id IS NULL
   OR department_id IS NOT NULL
ORDER BY manager_id ASC;

SELECT last_name, first_name, position,
       employment_date, bonus
FROM employee
WHERE bonus IS NOT NULL
AND employment_date BETWEEN '2016-01-01'
                        AND '2016-12-31'
ORDER BY last_name ASC;

SELECT last_name, first_name, position,
CASE
    WHEN position = 'Senior Consultant'
        THEN 'Can Sales, Consulting and Lead'
    WHEN position = 'Consultant'
        THEN 'Can Sales and Consulting'
    WHEN position = 'Assistant Consultant'
        THEN 'Can only Consulting'
    WHEN position = 'Seller'
        THEN 'Can only Sale'
    ELSE 'Service Roles'
END AS 'Relation to Customer'
FROM employee
ORDER BY last_name;

SELECT last_name AS 'Last Name',
       first_name AS 'First Name',
       position AS 'Title',
       employment_date AS 'Hire Date'
FROM employee;
SELECT *
FROM customer
ORDER BY last_name ASC;

SELECT DISTINCT manufacture
FROM product
ORDER BY manufacture ASC;

SELECT product_name, manufacture, category,
       product_type, price
FROM product
WHERE manufacture = 'DELL'
ORDER BY product_name ASC;
SELECT first_name, last_name, genger,
       birth_date, phone_number
FROM customer
WHERE genger = 'F'
AND birth_date BETWEEN '1990-01-01'
                   AND '2000-12-31'
ORDER BY last_name ASC;

SELECT *
FROM product
WHERE product_type LIKE '%Notebook%'
AND product_description LIKE '%512%'
AND amount > 0;

SELECT *
FROM product
WHERE (product_type LIKE '%Notebook%'
       OR product_type LIKE '%Desktop%')
AND (product_description LIKE '%512%'
     OR product_description LIKE '%1TB%'
     OR product_description LIKE '%1 TB%'
     OR product_description LIKE '%1024%')
AND amount > 0;

SELECT *
FROM invoice
WHERE customer_id IS NULL;