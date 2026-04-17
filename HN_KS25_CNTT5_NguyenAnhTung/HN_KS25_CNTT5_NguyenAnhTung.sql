CREATE DATABASE ShopManager;
USE ShopManager;
-- tạo bảng
-- danh mục
CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);
-- Sản phẩm 
CREATE TABLE Products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    price DECIMAL(18,2) NOT NULL CHECK (price > 0),
	stock INT DEFAULT 0 CHECK( stock >= 0) ,
	category_id INT NOT NULL
);
-- thêm khóa ngoại
ALTER TABLE Products
ADD CONSTRAINT fk_Products_Categories
FOREIGN KEY (category_id) REFERENCES Categories(category_id);
-- thêm 
-- thêm danh mục
INSERT INTO Categories (category_name)
VALUES 
('Điện tử'),
('Thời trang');
-- thêm sản phẩm
INSERT INTO Products (product_name, price, stock, category_id)
VALUES 
('iPhone 15',  25000000, 10, 1),
('Samsung S23',  20000000, 5, 1),
('Áo sơ mi nam',  500000, 50, 2),
('Giày thể thao',  1200000, 20, 2);
-- cập nhật iphone 15 lên 26000000
UPDATE Products
SET price = 26000000
WHERE product_id = 1 AND category_id = 1;
-- Xóa 
DELETE FROM Products WHERE product_id = 4;
-- truy vấn lấy tất cả sản phẩm có trong bảng products
SELECT * FROM Products;
-- truy vấn lấy tất cả sản phẩm có  số lượng lớn hơn 15
SELECT * FROM Products 
WHERE stock > 15;
-- lấy danh sách sản phẩm khoảng từ 1,000,000 đến 25,000,000
SELECT * FROM Products
WHERE price >= 1000000 AND price <= 25000000;
-- lấy những sản phẩm mà tên không phải "iPhone 15" và vẫn còn hàng trong kho (stock > 0)
SELECT * FROM Products 
WHERE product_name <> 'iPhone 15' AND stock > 0;
-- Lấy ra các sản phẩm không thuộc danh mục 1 và có giá lớn hơn 500,000
SELECT * FROM Products 
WHERE category_id <> 1 AND price > 500000;




