-- Normalization assignment for a database course
-- question 1
USE salesdb;

CREATE TABLE CustomerProducts (
   customerId INT,
   customerName VARCHAR(100),
   productName VARCHAR(100),
   PRIMARY KEY (customerId, productName)  -- composite key
);
INSERT INTO CustomerProducts VALUES (101, 'John Doe', 'Laptop');
INSERT INTO CustomerProducts VALUES (101, 'John Doe', 'Mouse');
INSERT INTO CustomerProducts VALUES (102, 'Jane Smith', 'Tablet');
INSERT INTO CustomerProducts VALUES (102, 'Jane Smith', 'Keyboard');
INSERT INTO CustomerProducts VALUES (102, 'Jane Smith', 'Mouse');
INSERT INTO CustomerProducts VALUES (103, 'Emily Clark', 'Phone');

-- question 2

USE salesdb;

-- Drop only our new practice tables (safe reset)
DROP TABLE IF EXISTS Q2_OrderProducts;
DROP TABLE IF EXISTS Q2_Orders;

-- Create Orders table (holds only order info)
CREATE TABLE Q2_Orders (
   OrderID INT PRIMARY KEY,
   CustomerName VARCHAR(100)
);

-- Create OrderProducts table (holds products for each order)
CREATE TABLE Q2_OrderProducts (
   OrderID INT,
   Product VARCHAR(100),
   Quantity INT,
   PRIMARY KEY (OrderID, Product),
   FOREIGN KEY (OrderID) REFERENCES Q2_Orders(OrderID)
);

-- Insert data into Orders
INSERT INTO Q2_Orders VALUES (101, 'John Doe');
INSERT INTO Q2_Orders VALUES (102, 'Jane Smith');
INSERT INTO Q2_Orders VALUES (103, 'Emily Clark');

-- Insert data into OrderProducts
INSERT INTO Q2_OrderProducts VALUES (101, 'Laptop', 2);
INSERT INTO Q2_OrderProducts VALUES (101, 'Mouse', 1);
INSERT INTO Q2_OrderProducts VALUES (102, 'Tablet', 3);
INSERT INTO Q2_OrderProducts VALUES (102, 'Keyboard', 1);
INSERT INTO Q2_OrderProducts VALUES (102, 'Mouse', 2);
INSERT INTO Q2_OrderProducts VALUES (103, 'Phone', 1);




