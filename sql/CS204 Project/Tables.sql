CREATE TABLE Client
(
    clientID        INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    clientFirstName VARCHAR(255),
    clientLastName  VARCHAR(255),
    clientDOB       INTEGER,
    occupation      VARCHAR(255),
    INDEX (clientID, clientFirstName, clientLastName, clientDOB, occupation)
);

CREATE TABLE Author
(
    authorID INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    authorFirstName VARCHAR(255),
    authorLastName VARCHAR(255),
    authorNationality VARCHAR(255),
    INDEX (authorID, authorFirstName, authorLastName, authorNationality)
);

CREATE TABLE Book
(
    bookID INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    bookTitle VARCHAR(255),
    bookAuthor INTEGER,
    genre VARCHAR(255),
    INDEX (bookID, bookTitle, bookAuthor, genre),
    FOREIGN KEY (bookAuthor) REFERENCES Author(authorID)
);

CREATE TABLE Borrower
(
    borrowID INTEGER PRIMARY KEY UNIQUE AUTO_INCREMENT,
    clientID INTEGER,
    bookID INTEGER,
    borrowDate DATE,
    INDEX (borrowID, clientID, bookID, borrowDate),
    FOREIGN KEY (clientID) REFERENCES Client(clientID),
    FOREIGN KEY (bookID) REFERENCES Book(bookID)
);

