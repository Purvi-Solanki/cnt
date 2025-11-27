CREATE DATABASE TRIGGER_PRACTICE;

USE TRIGGER_PRACTICE;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATE,
    Amount DECIMAL(10,2)
);

CREATE TABLE Orders_Archive (
    OrderID INT,
    CustomerName VARCHAR(100),
    OrderDate DATE,
    Amount DECIMAL(10,2),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Insert some test data
INSERT INTO Orders (CustomerName, OrderDate, Amount)
VALUES 
('Purvi', '2025-07-07', 100.50),
('Tanishka', '2025-09-023', 550.00);

DELIMITER $$

CREATE TRIGGER after_order_delete
AFTER DELETE ON Orders
FOR EACH ROW
BEGIN
    INSERT INTO Orders_Archive (OrderID, CustomerName, OrderDate, Amount)
    VALUES (OLD.OrderID, OLD.CustomerName, OLD.OrderDate, OLD.Amount);
END$$

DELIMITER ;


-- Delete a row
DELETE FROM Orders WHERE OrderID = 1;
;

-- Check the archive table
SELECT * FROM Orders_Archive;
