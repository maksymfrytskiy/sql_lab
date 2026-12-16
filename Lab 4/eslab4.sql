USE electronics_store;

INSERT INTO store
(store_id, store_name, store_type, city, street, building_no)
VALUES
(1, 'TechnoStore', 'Supermarket', 'Lviv', 'Shevchenka', 15),
(2, 'ElectroMarket', 'Supermarket', 'Lviv', 'Stryiska', 45),
(3, 'DigitalStore', 'Shop', 'Kyiv', 'Khreshchatyk', 20);

INSERT INTO category
(category_id, category_name, category_description)
VALUES
(1, 'Laptops', 'Portable computers'),
(2, 'Smartphones', 'Mobile phones'),
(3, 'Desktop computers', 'Personal computers'),
(4, 'TV', 'Televisions'),
(5, 'Accessories', 'Computer accessories');

INSERT INTO supplier
(supplier_id, supplier_name, country, phone_number, email)
VALUES
(1, 'Dell', 'USA', '0501111111', 'dell@example.com'),
(2, 'Samsung', 'South Korea', '0502222222', 'samsung@example.com'),
(3, 'Lenovo', 'China', '0503333333', 'lenovo@example.com'),
(4, 'Apple', 'USA', '0504444444', 'apple@example.com'),
(5, 'Asus', 'Taiwan', '0505555555', 'asus@example.com');
INSERT INTO employee
(employee_id, user_name, first_name, last_name,
position, employment_date, store_id, manager_id, rate, bonus)
VALUES
(1, 'ivanp', 'Ivan', 'Petrenko', 'Manager', '2012-03-15', 1, NULL, 25000, NULL),
(2, 'olenk', 'Olena', 'Koval', 'Seller', '2016-05-10', 1, 1, 18000, 2000),
(3, 'andriym', 'Andriy', 'Melnyk', 'Consultant', '2018-09-12', 1, 1, 19000, 1500),
(4, 'mariab', 'Maria', 'Bondar', 'Senior Consultant', '2016-07-20', 2, 1, 22000, 3000),
(5, 'olegs', 'Oleg', 'Shevchenko', 'Seller', '2020-02-11', 2, 1, 18000, NULL),
(6, 'annat', 'Anna', 'Tkachenko', 'Consultant', '2015-04-18', 3, 1, 19000, 1000),
(7, 'romanl', 'Roman', 'Lysenko', 'Assistant Consultant', '2023-06-01', 3, 1, 15000, NULL),
(8, 'irinas', 'Irina', 'Savchuk', 'Seller', '2022-08-15', 3, 1, 18000, 1200);

INSERT INTO customer
(customer_id, first_name, last_name, gender,
birth_date, phone_number, email, city, discount)
VALUES
(1, 'Anna', 'Koval', 'F', '1995-04-12', '0670000001', 'anna@example.com', 'Lviv', 5),
(2, 'Ivan', 'Bondar', 'M', '1988-07-20', '0670000002', 'ivan@example.com', 'Kyiv', NULL),
(3, 'Maria', 'Melnyk', 'F', '1998-03-15', '0670000003', 'maria@example.com', 'Lviv', 10),
(4, 'Oleg', 'Petrenko', 'M', '2001-11-10', '0670000004', 'oleg@example.com', 'Lviv', NULL),
(5, 'Olena', 'Savchuk', 'F', '1992-06-25', '0670000005', 'olena@example.com', 'Kyiv', 5),
(6, 'Andriy', 'Lysenko', 'M', '1997-09-18', '0670000006', 'andriy@example.com', 'Lviv', NULL);

INSERT INTO product
(product_id, product_name, product_description,
category_id, supplier_id, unit, amount, price)
VALUES
(1, 'Dell Inspiron 15', 'Laptop SSD 512 GB', 1, 1, 'pcs', 15, 28000),
(2, 'Dell Latitude 5540', 'Laptop SSD 1 TB', 1, 1, 'pcs', 8, 42000),
(3, 'Lenovo IdeaPad 3', 'Laptop SSD 512 GB', 1, 3, 'pcs', 20, 25000),
(4, 'Asus VivoBook 15', 'Laptop SSD 512 GB', 1, 5, 'pcs', 12, 27000),
(5, 'Apple MacBook Air', 'Laptop SSD 256 GB', 1, 4, 'pcs', 6, 45000),
(6, 'Samsung Galaxy S24', 'Smartphone 256 GB', 2, 2, 'pcs', 25, 32000),
(7, 'Apple iPhone 15', 'Smartphone 128 GB', 2, 4, 'pcs', 10, 35000),
(8, 'Dell OptiPlex', 'Desktop SSD 512 GB', 3, 1, 'pcs', 7, 30000),
(9, 'Lenovo ThinkCentre', 'Desktop SSD 1 TB', 3, 3, 'pcs', 5, 34000),
(10, 'Samsung Smart TV', '55 inch 4K TV', 4, 2, 'pcs', 9, 22000),
(11, 'Asus Mouse', 'Wireless mouse', 5, 5, 'pcs', 40, 850),
(12, 'Dell XPS 15', 'Laptop SSD 512 GB', 1, 1, 'pcs', 0, 55000);

INSERT INTO orders
(orders_id, customer_id, employee_id, store_id,
order_channel, order_status, payment_type, order_datetime)
VALUES
(1, 1, 2, 1, 'Offline', 'Completed', 'Card', '2026-12-01 10:30:00'),
(2, 2, 3, 1, 'Online', 'Completed', 'Card', '2026-12-02 12:00:00'),
(3, 3, 4, 2, 'Offline', 'Completed', 'Cash', '2026-12-03 14:20:00'),
(4, 4, 5, 2, 'Offline', 'Completed', 'Card', '2026-12-04 15:10:00'),
(5, 5, 6, 3, 'Online', 'Pending', 'Card', '2026-12-05 11:00:00'),
(6, 6, 8, 3, 'Offline', 'Completed', 'Cash', '2026-12-06 16:30:00');

INSERT INTO order_item
(orders_id, product_id, amount, unit_price)
VALUES
(1, 1, 1, 28000),
(1, 11, 2, 850),
(2, 6, 1, 32000),
(3, 3, 1, 25000),
(3, 11, 1, 850),
(4, 8, 1, 30000),
(5, 7, 1, 35000),
(6, 10, 1, 22000);