CREATE TABLE Office
(
    tblID      INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    officeName VARCHAR(255),
    capacity   INTEGER,
    networkID  INTEGER
);

CREATE TABLE Employee
(
    tblID             INTEGER UNIQUE AUTO_INCREMENT,
    employeeFirstName VARCHAR(255),
    employeeLastName  VARCHAR(255),
    employeeID        INTEGER PRIMARY KEY,
    role              VARCHAR(255)
);

CREATE TABLE Device_Type
(
    tblID      INTEGER UNIQUE PRIMARY KEY AUTO_INCREMENT,
    deviceType VARCHAR(255)
);

CREATE TABLE Device_Version
(
    tblID         INTEGER UNIQUE PRIMARY KEY AUTO_INCREMENT,
    deviceVersion VARCHAR(255)
);

CREATE TABLE Borrow_Initial
(
    tblID             INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    deviceType        VARCHAR(255),
    deviceVersion     VARCHAR(255),
    employeeFirstName VARCHAR(255),
    employeeLastName  VARCHAR(255),
    borrowID          INTEGER,
    location          VARCHAR(255)
);

CREATE TABLE Borrow
(
    tblID           INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    deviceTypeID    INTEGER,
    deviceVersionID INTEGER,
    employeeID      INTEGER,
    borrowID        INTEGER,
    locationID      INTEGER,
    FOREIGN KEY (deviceTypeID) REFERENCES Device_Type (tblID),
    FOREIGN KEY (deviceVersionID) REFERENCES Device_Version (tblID),
    FOREIGN KEY (employeeID) REFERENCES Employee (employeeID),
    FOREIGN KEY (locationID) REFERENCES Office (tblID)
);










