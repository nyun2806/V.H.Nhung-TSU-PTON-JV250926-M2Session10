CREATE DATABASE ss10_bt1;
USE ss10_bt1;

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

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    
    IF OLD.quantity <> NEW.quantity THEN
        INSERT INTO inventoryChanges (productID, oldQuantity, newQuantity, changeDate)
        VALUES (OLD.productID, OLD.quantity, NEW.quantity, NOW());
    END IF;
END $$

DELIMITER ;

INSERT INTO products (productName, quantity) VALUES ('iPhone 15', 10);

UPDATE products SET quantity = 8 WHERE productID = 1;

SELECT * FROM inventoryChanges;