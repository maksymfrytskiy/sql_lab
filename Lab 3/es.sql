CREATE TABLE IF NOT EXISTS `store` (
	`store_id` int AUTO_INCREMENT NOT NULL,
	`store_name` varchar(50) NOT NULL,
	`store_type` varchar(30) NOT NULL,
	`city` varchar(30) NOT NULL,
	`street` varchar(50) NOT NULL,
	`building_no` varchar(10),
	PRIMARY KEY (`store_id`)
);
CREATE TABLE IF NOT EXISTS `employee` (
	`employee_id` int AUTO_INCREMENT NOT NULL,
	`user_name` varchar(30) NOT NULL,
	`first_name` varchar(30) NOT NULL,
	`last_name` varchar(30) NOT NULL,
	`position` varchar(30) NOT NULL,
	`employment_date` date NOT NULL,
	`store_id` int NOT NULL,
	`manager_id` int,
	`rate` decimal(10,2) NOT NULL,
	`bonus` decimal(10,2),
	PRIMARY KEY (`employee_id`)
);
CREATE TABLE IF NOT EXISTS `customer` (
	`customer_id` int AUTO_INCREMENT NOT NULL,
	`first_name` varchar(30) NOT NULL,
	`last_name` varchar(30) NOT NULL,
	`gender` varchar(1) NOT NULL,
	`birth_date` date NOT NULL,
	`phone_number` varchar(20) NOT NULL,
	`email` varchar(50) NOT NULL,
	`city` varchar(30) NOT NULL,
	`discount` int,
	PRIMARY KEY (`customer_id`)
);
CREATE TABLE IF NOT EXISTS `category` (
	`category_id` int AUTO_INCREMENT NOT NULL,
	`category_name` varchar(50) NOT NULL,
	`description` varchar(255),
	PRIMARY KEY (`category_id`)
);
CREATE TABLE IF NOT EXISTS `supplier` (
	`supplier_id` int AUTO_INCREMENT NOT NULL,
	`supplier_name` varchar(50) NOT NULL,
	`country` varchar(30) NOT NULL,
	`phone_number` varchar(20) NOT NULL,
	`email` varchar(50) NOT NULL,
	PRIMARY KEY (`supplier_id`)
);
CREATE TABLE IF NOT EXISTS `product` (
	`product_id` int AUTO_INCREMENT NOT NULL,
	`product_name` varchar(100) NOT NULL,
	`product_description` varchar(255) NOT NULL,
	`category_id` int NOT NULL,
	`supplier_id` int NOT NULL,
	`unit` varchar(15) NOT NULL,
	`amount` int NOT NULL,
	`price` decimal(10,2) NOT NULL,
	PRIMARY KEY (`product_id`)
);
CREATE TABLE IF NOT EXISTS `orders` (
	`orders_id` int AUTO_INCREMENT NOT NULL,
	`customer_id` int NOT NULL,
	`employee_id` int,
	`store_id` int NOT NULL,
	`order_channel` varchar(20) NOT NULL,
	`payment_type` varchar(20) NOT NULL,
	`order_status` varchar(20) NOT NULL,
	PRIMARY KEY (`orders_id`)
);
CREATE TABLE IF NOT EXISTS `order_item` (
	`orders_id` int NOT NULL,
	`product_id` int NOT NULL,
	`amount` int NOT NULL,
	`unit_price` decimal(10,2) NOT NULL,
	PRIMARY KEY (`orders_id`, `product_id`)
);
ALTER TABLE `employee` ADD CONSTRAINT `employee_fk_store_id` FOREIGN KEY (store_id) REFERENCES store (store_id);
ALTER TABLE `employee` ADD CONSTRAINT `employee_fk_manager_id` FOREIGN KEY (manager_id) REFERENCES employee (employee_id);
ALTER TABLE `product` ADD CONSTRAINT `product_fk_category_id` FOREIGN KEY (category_id) REFERENCES category (category_id);
ALTER TABLE `product` ADD CONSTRAINT `product_fk_supplier_id` FOREIGN KEY (supplier_id) REFERENCES supplier (supplier_id);
ALTER TABLE `orders` ADD CONSTRAINT `orders_fk_customer_id` FOREIGN KEY (customer_id) REFERENCES customer (customer_id);
ALTER TABLE `orders` ADD CONSTRAINT `orders_fk_employee_id` FOREIGN KEY (employee_id) REFERENCES employee (employee_id);
ALTER TABLE `orders` ADD CONSTRAINT `orders_fk_store_id` FOREIGN KEY (store_id) REFERENCES store (store_id);
ALTER TABLE `order_item` ADD CONSTRAINT `order_item_fk_orders_id` FOREIGN KEY (orders_id) REFERENCES orders (orders_id);
ALTER TABLE `order_item` ADD CONSTRAINT `order_item_fk_product_id` FOREIGN KEY (product_id) REFERENCES product (product_id);