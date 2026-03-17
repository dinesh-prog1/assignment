------------------------Create Products table----------------------------
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(255) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL
);

---------------------------- Create Orders table---------------
CREATE TABLE Orders (
    OrderID SERIAL PRIMARY KEY,
    ProductID INT,
    OrderQuantity INT NOT NULL,
    OrderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    OrderStatus VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

--------------------Function to place order-------------------------
CREATE OR REPLACE FUNCTION PlaceOrder(p_ProductID INT, p_OrderQuantity INT) RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    v_stock INT;
    
BEGIN
    SELECT StockQuantity INTO v_stock FROM Products
    WHERE ProductID = p_ProductID;

    IF v_stock IS NULL THEN
        RETURN 'Product not found';
    END IF;

    IF v_stock >= p_OrderQuantity THEN

        INSERT INTO Orders(ProductID, OrderQuantity, OrderStatus)
        VALUES (p_ProductID, p_OrderQuantity, 'Confirmed');

        UPDATE Products SET StockQuantity = StockQuantity - p_OrderQuantity
        WHERE ProductID = p_ProductID;
        RETURN 'Order placed successfully';
    ELSE
        RETURN 'Insufficient stock';
    END IF;
END;
$$;