CREATE TABLE Customers
(
    customerID        INT PRIMARY KEY UNIQUE AUTO_INCREMENT,
    customerFirstName VARCHAR(255),
    customerLastName  VARCHAR(255),
    customerStreet    VARCHAR(255),
    customerCity      VARCHAR(255),
    customerState     VARCHAR(255),
    customerPhone     VARCHAR(12)
);

CREATE TABLE Manufacturers
(
    manufacturerID INT PRIMARY KEY UNIQUE AUTO_INCREMENT,
    manufacturer   VARCHAR(255)
);

CREATE TABLE Products
(
    productID      INT PRIMARY KEY UNIQUE AUTO_INCREMENT,
    productName    VARCHAR(255),
    productPrice   DECIMAL(18, 2),
    productStock   INT NOT NULL DEFAULT 0,
    manufacturerID INT,
    orderQty       INT,
    FOREIGN KEY (manufacturerID) REFERENCES Manufacturers (manufacturerID)
);

CREATE TABLE Status
(
    statusID INT PRIMARY KEY UNIQUE AUTO_INCREMENT,
    status   VARCHAR(255)
);

CREATE TABLE Orders
(
    orderID      INT PRIMARY KEY UNIQUE AUTO_INCREMENT,
    customerID   INT,
    customerName VARCHAR(255),
    productID    INT,
    statusID     INT,
    orderQty     INT NOT NULL DEFAULT 0,
    orderDate    DATE,
    FOREIGN KEY (customerID) REFERENCES Customers (customerID),
    FOREIGN KEY (productID) REFERENCES Products (productID),
    FOREIGN KEY (statusID) REFERENCES Status (statusID)
);
