CREATE DATABASE  ShopManager;
USE ShopManager;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(255)
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
	product_name VARCHAR(255),
	price DECIMAL(18, 2),
	stock INT,
	category_id INT,
	FOREIGN KEY category_id  references Categories (category_id)
);

INSERT INTO Categories (category_name)
VALUES
	('Điện tử'),
    ('Thời trang');

INSERT INTO Products (product_name, price, stock, category_id)
VALUES 
	('IPhone 15', 25000000, 10, 1),
    ('Samsung 23', 20000000, 5, 1),
    ('Áo sơ mi nam', 500000, 50, 2),
    ('Giày thể thao', 1200000, 20, 2);
    
UPDATE Products
SET price = 26000000
WHERE product_name = 'IPhone 15';

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products
WHERE stock > 15;




    
	

	

