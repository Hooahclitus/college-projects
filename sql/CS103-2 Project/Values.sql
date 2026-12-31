INSERT INTO Manufacturers
VALUES (1, 'Revell'),
       (2, 'Red Start Diecast');

INSERT INTO Products
VALUES (1, 'Lionel Freight Car', 10.00, 19, NULL, 10),
       (2, 'Tomcat F-14', 39.99, 2, 1, NULL),
       (3, '1957 Corvette Convertible', 56.75, 1, 1, 5),
       (4, 'The USS Constitution Ship', 99.99, 2, 2, NULL);

INSERT INTO Status
VALUES (1, 'shipped'),
       (2, 'processing'),
       (3, 'cancelled');

INSERT INTO Customers
VALUES (1, 'Jane', 'Eyre', '123 North South St', NULL, NULL, '715-555-1212'),
       (2, 'Sherlock', 'Holmes', '221B Baker St', NULL, NULL, '800-555-1212'),
       (3, 'Edgar Allen', 'Poe', NULL, 'Boston', 'MA', '800-999-1547'),
       (4, 'Dave', 'Thomas', NULL, NULL, NULL, NULL);

INSERT INTO Orders
VALUES (1, 4, 'Dave Thomas', NULL, 3, 0, '2019.12.15'),
       (2, 4, 'Dave Thomas', NULL, 1, 3, '1919.10.13'),
       (3, 1, 'Jane Eyre', NULL, 2, 5, NULL),
       (5, 2, 'Sherlock Holmes', NULL, 1, 12, '2020.1.31'),
       (6, 3, 'Edgar Allen Poe', NULL, 1, 1, '2020.2.15');

ALTER TABLE Products
DROP COLUMN orderQty;

ALTER TABLE Orders
DROP COLUMN customerName;
