CREATE DATABASE ss10_bt2;
USE ss10_bt2;

CREATE TABLE products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(100) NOT NULL,
    quantity INT NOT NULL
);

CREATE TABLE inventoryChanges (
    changeID INT PRIMARY KEY AUTO_INCREMENT,
    productID INT,
    oldQuantity INT,
    newQuantity INT,
    changeDate DATETIME,
    FOREIGN KEY (productID) REFERENCES products(productID)
);

DELIMITER $$

CREATE TRIGGER BeforeProductDelete
BEFORE DELETE ON products
FOR EACH ROW
BEGIN
    IF OLD.quantity > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không thể xóa sản phẩm có số lượng lớn hơn 10!';
    END IF;
END $$
DELIMITER ;

INSERT INTO products (productName, quantity) VALUES ('iPhone 16', 20), ('Ốp lưng', 5);

DELETE FROM products WHERE productName = 'Ốp lưng';   
DELETE FROM products WHERE productName = 'iPhone 16'; 