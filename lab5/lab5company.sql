USE company;

SELECT employee_id AS 'Manager ID',
       last_name AS 'Manager Last Name',
       first_name AS 'Manager First Name',
       position AS 'Manager Title',
       employment_date AS 'Manager Hire Date'
FROM employee AS Managers
WHERE position IN ('CEO', 'Manager');



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       e.employment_date AS 'Hire Date',
       e.manager_id AS 'Employee Manager ID',
       m.employee_id AS 'Manager ID',
       m.last_name AS 'Manager Last Name',
       m.first_name AS 'Manager First Name',
       m.position AS 'Manager Title',
       m.employment_date AS 'Manager Hire Date'
FROM employee AS e, employee AS m
WHERE e.manager_id = m.employee_id;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       e.department_id AS 'Employee Department ID',
       d.department_id AS 'Department ID',
       d.department_name AS 'Department Name'
FROM employee AS e, department AS d
WHERE e.department_id = d.department_id;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       i.employee_id AS 'Invoice Employee ID',
       i.invoice_id AS 'Invoice',
       i.transaction_moment AS 'Transaction moment'
FROM employee AS e
INNER JOIN invoice AS i
ON e.employee_id = i.employee_id
ORDER BY i.transaction_moment;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       i.employee_id AS 'Invoice Employee ID',
       i.invoice_id AS 'Invoice',
       i.transaction_moment AS 'Transaction moment'
FROM employee AS e
NATURAL JOIN invoice AS i
ORDER BY i.transaction_moment;


SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       i.employee_id AS 'Invoice Employee ID',
       i.invoice_id AS 'Invoice',
       i.customer_id AS 'Invoice Customer ID',
       i.transaction_moment AS 'Transaction moment',
       c.customer_id AS 'Customer ID',
       c.last_name AS 'Customer Last Name',
       c.first_name AS 'Customer First Name'
FROM employee AS e
NATURAL JOIN invoice AS i
JOIN customer AS c USING (customer_id)
ORDER BY i.transaction_moment;

SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       i.invoice_id AS 'Invoice',
       i.customer_id AS 'Invoice Customer ID',
       i.transaction_moment AS 'Transaction moment',
       c.customer_id AS 'Customer ID',
       c.last_name AS 'Customer Last Name',
       c.first_name AS 'Customer First Name'
FROM employee AS e
NATURAL JOIN invoice AS i
LEFT JOIN customer AS c USING (customer_id)
WHERE c.customer_id IS NULL
ORDER BY i.transaction_moment;


SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Position',
       e.manager_id AS 'Employee Manager ID',
       e.department_id AS 'Employee Department ID',
       m.employee_id AS 'Manager ID',
       m.last_name AS 'Manager Last Name',
       m.first_name AS 'Manager First Name',
       m.position AS 'Manager Position',
       m.department_id AS 'Manager Department ID',
       d.department_id AS 'Department ID',
       d.department_name AS 'Department Name',
       d.city AS 'Department City'
FROM department AS d
RIGHT JOIN employee AS e
ON e.department_id = d.department_id
LEFT JOIN employee AS m
ON e.manager_id = m.employee_id;


SELECT employee_id, last_name, first_name, position,
       'Can consult' AS Consultation
FROM employee
WHERE position LIKE '%Consultant%'

UNION

SELECT employee_id, last_name, first_name, position,
       'Cannot consult' AS Consultation
FROM employee
WHERE position NOT LIKE '%Consultant%'
OR position IS NULL

ORDER BY employee_id;



SELECT o.orders_id AS 'Orders ID',
       p.product_name AS 'Product name',
       p.category AS 'Product category',
       i.invoice_id AS 'Invoice ID',
       i.transaction_moment AS 'Transaction moment',
       c.last_name AS 'Customer last name',
       c.first_name AS 'Customer first name'
FROM orders AS o
JOIN product AS p
ON o.product_id = p.product_id
JOIN invoice AS i
ON o.invoice_id = i.invoice_id
LEFT JOIN customer AS c
ON i.customer_id = c.customer_id
ORDER BY o.orders_id;



SELECT o.orders_id AS 'Orders ID',
       p.product_name AS 'Product name',
       p.category AS 'Product category',
       i.invoice_id AS 'Invoice ID',
       i.transaction_moment AS 'Transaction moment',
       c.last_name AS 'Customer last name',
       c.first_name AS 'Customer first name',
       e.first_name AS 'Employee first name',
       e.last_name AS 'Employee last name'
FROM orders AS o
JOIN product AS p ON o.product_id = p.product_id
JOIN invoice AS i ON o.invoice_id = i.invoice_id
JOIN employee AS e ON i.employee_id = e.employee_id
JOIN department AS d ON e.department_id = d.department_id
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
WHERE d.department_name = 'Mercury'
AND i.transaction_moment >= '2023-07-01'
AND i.transaction_moment < '2023-10-02'
ORDER BY o.orders_id;



SELECT c.customer_id AS 'Customer ID',
       c.last_name AS 'Last Name',
       c.first_name AS 'First Name',
       i.invoice_id AS 'Invoice ID',
       i.transaction_moment AS 'Transaction Moment'
FROM customer AS c
LEFT JOIN invoice AS i
ON c.customer_id = i.customer_id

UNION

SELECT c.customer_id,
       c.last_name,
       c.first_name,
       i.invoice_id,
       i.transaction_moment
FROM customer AS c
RIGHT JOIN invoice AS i
ON c.customer_id = i.customer_id

ORDER BY `Invoice ID`;