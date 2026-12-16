USE electronics_store;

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
       e.store_id AS 'Employee Store ID',
       s.store_id AS 'Store ID',
       s.store_name AS 'Store Name'
FROM employee AS e, store AS s
WHERE e.store_id = s.store_id;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       o.employee_id AS 'Order Employee ID',
       o.orders_id AS 'Order ID',
       o.order_datetime AS 'Transaction moment'
FROM employee AS e
INNER JOIN orders AS o
ON e.employee_id = o.employee_id
ORDER BY o.order_datetime;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       o.employee_id AS 'Order Employee ID',
       o.orders_id AS 'Order ID',
       o.order_datetime AS 'Transaction moment'
FROM employee AS e
NATURAL JOIN orders AS o
ORDER BY o.order_datetime;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Title',
       o.employee_id AS 'Order Employee ID',
       o.orders_id AS 'Order ID',
       o.customer_id AS 'Order Customer ID',
       o.order_datetime AS 'Transaction moment',
       c.customer_id AS 'Customer ID',
       c.last_name AS 'Customer Last Name',
       c.first_name AS 'Customer First Name'
FROM employee AS e
JOIN orders AS o ON e.employee_id = o.employee_id
JOIN customer AS c ON o.customer_id = c.customer_id
ORDER BY o.order_datetime;



SELECT o.orders_id AS 'Order ID',
       o.order_datetime AS 'Transaction moment',
       c.first_name AS 'Customer First Name',
       c.last_name AS 'Customer Last Name',
       e.employee_id AS 'Employee ID',
       e.first_name AS 'Employee First Name',
       e.last_name AS 'Employee Last Name'
FROM orders AS o
JOIN customer AS c ON o.customer_id = c.customer_id
LEFT JOIN employee AS e ON o.employee_id = e.employee_id
WHERE e.employee_id IS NULL;



SELECT e.employee_id AS 'Employee ID',
       e.last_name AS 'Employee Last Name',
       e.first_name AS 'Employee First Name',
       e.position AS 'Employee Position',
       e.manager_id AS 'Employee Manager ID',
       e.store_id AS 'Employee Store ID',
       m.employee_id AS 'Manager ID',
       m.last_name AS 'Manager Last Name',
       m.first_name AS 'Manager First Name',
       m.position AS 'Manager Position',
       m.store_id AS 'Manager Store ID',
       s.store_id AS 'Store ID',
       s.store_name AS 'Store Name',
       s.city AS 'Store City'
FROM store AS s
RIGHT JOIN employee AS e
ON e.store_id = s.store_id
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

ORDER BY employee_id;



SELECT o.orders_id AS 'Orders ID',
       p.product_name AS 'Product name',
       cat.category_name AS 'Product category',
       o.order_datetime AS 'Transaction moment',
       c.last_name AS 'Customer last name',
       c.first_name AS 'Customer first name'
FROM order_item AS oi
JOIN orders AS o ON oi.orders_id = o.orders_id
JOIN product AS p ON oi.product_id = p.product_id
JOIN category AS cat ON p.category_id = cat.category_id
JOIN customer AS c ON o.customer_id = c.customer_id
ORDER BY o.orders_id;



SELECT o.orders_id AS 'Orders ID',
       p.product_name AS 'Product name',
       cat.category_name AS 'Product category',
       o.order_datetime AS 'Transaction moment',
       c.last_name AS 'Customer last name',
       c.first_name AS 'Customer first name',
       e.first_name AS 'Employee first name',
       e.last_name AS 'Employee last name'
FROM order_item AS oi
JOIN orders AS o ON oi.orders_id = o.orders_id
JOIN product AS p ON oi.product_id = p.product_id
JOIN category AS cat ON p.category_id = cat.category_id
JOIN customer AS c ON o.customer_id = c.customer_id
JOIN employee AS e ON o.employee_id = e.employee_id
JOIN store AS s ON e.store_id = s.store_id
WHERE s.store_name = 'TechnoStore'
AND o.order_datetime >= '2026-12-01'
AND o.order_datetime < '2026-12-07'
ORDER BY o.orders_id;



SELECT c.customer_id AS 'Customer ID',
       c.last_name AS 'Last Name',
       c.first_name AS 'First Name',
       o.orders_id AS 'Order ID',
       o.order_datetime AS 'Transaction Moment'
FROM customer AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id

UNION

SELECT c.customer_id,
       c.last_name,
       c.first_name,
       o.orders_id,
       o.order_datetime
FROM customer AS c
RIGHT JOIN orders AS o
ON c.customer_id = o.customer_id

ORDER BY `Order ID`;