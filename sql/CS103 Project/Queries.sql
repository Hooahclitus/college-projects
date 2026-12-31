# From the joins of the Employee, Office, Device_Type, and Device_Version tables on the Borrow table
# Select the ID values for each field for the given table.
SELECT DT.tblID, DV.tblID, E.employeeID, B.borrowID, O.tblID
FROM Borrow B
         LEFT JOIN Employee E ON B.employeeFirstName = E.employeeFirstName
         LEFT JOIN Office O ON B.location = O.officeName
         JOIN Device_Type DT ON B.deviceType = DT.deviceType
         JOIN Device_Version DV ON B.deviceVersion = DV.deviceVersion;

# Query 1 - A specific device for a specific user
SELECT deviceType AS 'Device Type', CONCAT(employeeFirstName, ' ', employeeLastName) AS 'Employee Name'
FROM Device_Type DT
         JOIN Borrow B ON DT.tblID = B.deviceTypeID
         JOIN Employee E ON E.employeeID = B.employeeID
WHERE B.employeeID = 52;

# Query 2 - A device from a specific location
SELECT deviceType AS 'Device Type', officeName AS 'Device Location'
FROM Device_Type DT
         JOIN Borrow B ON DT.tblID = B.deviceTypeID
         JOIN Office O ON O.tblID = B.locationID
WHERE officeName = 'Office 2'
ORDER BY deviceType
LIMIT 1;

# Query 3 - All users who have tablets
SELECT DISTINCT CONCAT(employeeFirstName, ' ', employeeLastName) AS 'Employee Name'
FROM Device_Type DT
         JOIN Borrow B ON DT.tblID = B.deviceTypeID
         JOIN Employee E ON E.employeeID = B.employeeID
WHERE deviceType = 'Tablet'
GROUP BY `Employee Name`
ORDER BY `Employee Name`;

# Query 4 - All users with multiple devices
SELECT COUNT(B.employeeID) AS 'Borrow Count', CONCAT(employeeFirstName, ' ', employeeLastName) AS 'Employee Name'
FROM Device_Type DT
         JOIN Borrow B ON DT.tblID = B.deviceTypeID
         JOIN Employee E ON E.employeeID = B.employeeID
GROUP BY `Employee Name`
HAVING `Borrow Count` >= 2
ORDER BY `Borrow Count` DESC;

# Query 5 - Any Support Agent users with multiple devices
SELECT COUNT(B.employeeID)                              AS 'Borrow Count',
       CONCAT(employeeFirstName, ' ', employeeLastName) AS 'Employee Name',
       role                                             AS Role
FROM Device_Type DT
         JOIN Borrow B ON DT.tblID = B.deviceTypeID
         JOIN Employee E ON E.employeeID = B.employeeID
WHERE role = 'Support Agent'
GROUP BY `Employee Name`
HAVING `Borrow Count` >= 2
ORDER BY `Borrow Count` DESC;








