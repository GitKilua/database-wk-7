-- Use the salesdb database
USE salesdb;

-- Question 1: Achieving 1NF
-- Original table ProductDetail has multiple products in one row.
-- We split the Products column into multiple rows, one product per row.

CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- We insert data by splitting the Products column using UNION ALL and string functions.
-- Since MySQL does not have a built-in split function, we simulate splitting using UNION ALL.

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse');


INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse');


INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(103, 'Emily Clark', 'Phone');

-- Now ProductDetail_1NF is in 1NF: each row has a single product.

-- Question 2: Achieving 2NF
-- Original table OrderDetails has partial dependency: CustomerName depends only on OrderID.
-- To remove partial dependency, split into two tables:
-- 1) Orders(OrderID, CustomerName)
-- 2) OrderItems(OrderID, Product, Quantity)
-- Use the correct database
USE salesdb;

-- Step 1: Create Orderz table
CREATE TABLE Orderz (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Step 2: Populate Orders with distinct OrderID–CustomerName pairs
INSERT INTO Orderz (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 3: Create OrderItems table
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orderz(OrderID)
);

-- Step 4: Populate OrderItems with product and quantity data
INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
-- Now the database is in 2NF:
-- CustomerName depends only on OrderID in Orders table,
-- and Product and Quantity depend on the full composite key (OrderID, Product) in OrderItems.


