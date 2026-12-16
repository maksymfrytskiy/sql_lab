
CREATE DATABASE IF NOT EXISTS company;
USE company;

CREATE TABLE department (
    department_id INT NOT NULL PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    city VARCHAR(30) NOT NULL DEFAULT 'Lviv',
    street VARCHAR(50) DEFAULT NULL,
    building_no INT DEFAULT NULL
);

CREATE TABLE employee (
    employee_id INT NOT NULL PRIMARY KEY,
    user_name VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    position VARCHAR(30) DEFAULT NULL,
    employment_date DATE NOT NULL,
    department_id INT DEFAULT NULL,
    manager_id INT DEFAULT NULL,
    rate FLOAT NOT NULL,
    bonus FLOAT DEFAULT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (manager_id) REFERENCES employee(employee_id)
);

CREATE TABLE customer (
    customer_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    genger VARCHAR(1) NOT NULL,
    birth_date DATE NOT NULL,
    phone_number BIGINT NOT NULL,
    email VARCHAR(50) NOT NULL,
    discount INT DEFAULT NULL
);

CREATE TABLE product (
    product_id INT NOT NULL PRIMARY KEY,
    product_name VARCHAR(40) NOT NULL,
    product_description VARCHAR(150) NOT NULL,
    category VARCHAR(15) NOT NULL,
    manufacture VARCHAR(30) NOT NULL,
    product_type VARCHAR(15) NOT NULL,
    amount INT NOT NULL,
    price FLOAT NOT NULL
);

CREATE TABLE invoice (
    invoice_id BIGINT NOT NULL PRIMARY KEY,
    employee_id INT DEFAULT NULL,
    customer_id INT DEFAULT NULL,
    payment_method INT NOT NULL,
    transaction_moment DATETIME NOT NULL,
    status VARCHAR(10) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE orders (
    orders_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    invoice_id BIGINT NOT NULL,
    order_datetime DATETIME NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);
