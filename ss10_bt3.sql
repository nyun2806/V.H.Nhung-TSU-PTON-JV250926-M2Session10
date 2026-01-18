CREATE DATABASE ss10_bt3;
USE ss10_bt3;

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
CREATE TRIGGER BeforeInsertProduct
BEFORE INSERT ON products
FOR EACH ROW
BEGIN
    IF NEW.quantity < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Số lượng sản phẩm thêm mới không được nhỏ hơn 0!';
    END IF;
END $$
DELIMITER ;

INSERT INTO Products (name, quantity)
 VALUES("Iphone 20", -10);
