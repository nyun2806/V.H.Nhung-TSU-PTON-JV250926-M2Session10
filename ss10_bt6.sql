CREATE DATABASE ss10_bt6;
USE ss10_bt6;

CREATE TABLE products (
productID INT PRIMARY KEY AUTO_INCREMENT,
productName VARCHAR(100),
quantity INT 
 );

 CREATE TABLE cart_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT, 
    quantity INT,   
    FOREIGN KEY (product_id) REFERENCES products(productID)
);

DELIMITER $$

CREATE TRIGGER before_cart_add
BEFORE INSERT ON cart_items
FOR EACH ROW
BEGIN
    DECLARE stock_quantity INT;

    SELECT quantity INTO stock_quantity 
    FROM products 
    WHERE productID = NEW.product_id;

    IF NEW.quantity > stock_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Số lượng hàng trong kho không đủ';
    END IF;
END $$

DELIMITER ;

INSERT INTO products (productName, quantity) VALUES ('iPhone 15', 5);

INSERT INTO cart_items (product_id, quantity) VALUES (1, 2);

INSERT INTO cart_items (product_id, quantity) VALUES (1, 10);
