# DONE
# Query 1 - Display all contents of the Client table
# Selects the entire Client table using a wildcard.
SELECT * FROM Client;


# DONE
# Query 2 - First names, last names, ages and occupations of all clients
# Selects and concats the first and last client names, as well as the birth date, and occupation from the Clients table
# giving the result of the concat the alias Name.
SELECT CONCAT(clientFirstName, ' ', clientLastName) AS Name,
       # The client date of birth is used to calculate the client age and the result is given the alias Age.
       YEAR(CURDATE()) - clientDOB                  AS Age,
       Occupation
FROM Client
# Orders the result by Name, giving all the names, ages, and occupations of all clients within the Client table.
ORDER BY Name;


# DONE
# Query 3 - First and last names of clients that borrowed books in March 2018
# Selects and concats the first and last client names from the join of the Client and Borrower table, giving the result
# the alias Name.
SELECT CONCAT(clientFirstName, ' ', clientLastName) AS Name
FROM Client C
         JOIN Borrower B ON C.clientID = B.clientID
# Filters the result yielding only records where the borrow date is March 2018.
WHERE YEAR(borrowDate) = 2018
  AND MONTH(borrowDate) = 3
# Orders the result by Name, giving the names of clients that borrowed books within the specified date range.
ORDER BY Name;


# DONE
# Query 4 - First and last names of the top 5 authors clients borrowed in 2017
# Selects and concats the first and last author names from the join of the Author, Book, and Borrower table, giving the
# result the alias Author.
SELECT CONCAT(authorFirstName, ' ', authorLastName) AS Author
FROM Author A
         JOIN Book B ON A.authorID = B.bookAuthor
         JOIN Borrower B2 ON B.bookID = B2.bookID
# Filters the result yielding only records where the borrow year is 2017.
WHERE YEAR(borrowDate) = 2017
# Groups the result by Author.
GROUP BY Author
# Orders the result by the number of like occurrences of an author in descending order.
ORDER BY COUNT(Author) DESC
# Limits the result to the top five author names within the specified date range.
LIMIT 5;


# DONE
# Query 5 - Least 5 author nationalities clients borrowed during the years 2015-2017
# Selects the author nationality from the join of the Author, Book, and Borrower table, giving the result the
# alias Author Nationality.
SELECT authorNationality AS 'Author Nationality'
FROM Author A
         JOIN Book B ON A.authorID = B.bookAuthor
         JOIN Borrower B2 ON B.bookID = B2.bookID
# Filters the result yielding only records where the borrow year is between 2015 and 2017.
WHERE YEAR(borrowDate) >= 2015
  AND YEAR(borrowDate) <= 2017
# Groups the result by Author Nationality.
GROUP BY 1
# Orders the result by the number of like occurrences of a nationality in ascending order.
ORDER BY COUNT(1)
# Limits the result to the least five author nationalities borrowed by clients within the specified date range.
LIMIT 5;


# DONE
# Query 6 - The book that was most borrowed during the years 2015-2017
# Selects the book title from the join of the Book and Borrower table giving the result the alias Book Title.
SELECT bookTitle AS 'Book Title'
FROM Book B
         JOIN Borrower B2 ON B.bookID = B2.bookID
# Filters the result yielding only records where the borrow year is between 2015 and 2017.
WHERE YEAR(borrowDate) >= 2015
  AND YEAR(borrowDate) <= 2017
# Groups the result by Book Title.
GROUP BY 1
# Orders the result by the number of like occurrences of a book title in descending order.
ORDER BY COUNT(1) DESC
# Limits the result of the select statement to the top most borrowed book within the specified date range.
LIMIT 1;


# DONE
# Query 7 - Top borrowed genres for clients born in years 1970-1980
# Selects the genre from the join of the Book, Borrower, and Client table.
SELECT Genre
FROM Book B
         JOIN Borrower B2 ON B.bookID = B2.bookID
         JOIN Client C ON C.clientID = B2.clientID
# Filters the result yielding only records where the clients date of birth is between 1970 and 1980.
WHERE clientDOB >= 1970
  AND clientDOB <= 1980
# Groups the result by Genre.
GROUP BY Genre
# Orders the result by the number of like occurrences of a genre in descending order.
ORDER BY COUNT(Genre) DESC
# Limits the result to the top five most borrowed genres by clients within the specified date range.
LIMIT 5;


# DONE
# Query 8 - Top 5 occupations that borrowed the most in 2016
# Selects the client occupation from the join of the Client and Borrower table.
SELECT Occupation
FROM Client C
         JOIN Borrower B ON C.clientID = B.clientID
# Filters the result yielding only records where the borrow year is 2016.
WHERE YEAR(borrowDate) = 2016
# Groups the result by Occupation.
GROUP BY Occupation
# Orders the result by the number of like occurrences of an occupation in descending order.
ORDER BY COUNT(Occupation) DESC
# Limits the result to the top five occupations that borrowed the most within the specified date range.
LIMIT 5;


# DONE
# Query 9 - Average number of borrowed books by job title
# Selects the occupation of clients and totalBorrows from the nested select statement.
# The sum of totalBorrows and the number of like occurrences of an occupation are used to produce the average number
# of borrowed books rounded to two decimal places, the result of which is given the alias Average Borrows.
SELECT Occupation, ROUND(SUM(totalBorrows) / COUNT(occupation), 2) AS 'Average Borrows'
FROM (
         # Selects the occupation of clients and the count of the number of like occurrences of an occupation from the
         # join of the Client and Borrower table. The count is given the alias of totalBorrows.
         SELECT occupation, COUNT(occupation) AS totalBorrows
         FROM Client C
                  JOIN Borrower B ON C.clientID = B.clientID
         # Groups the result by clientID.
         GROUP BY C.clientID
         # Orders the grouping by occupation giving the table the alias Tbl_A.
         ORDER BY occupation) AS Tbl_A
# Groups the result by Occupation, giving the average number of borrowed books by job title.
GROUP BY Occupation;


# DONE
# Query 10 - Create a VIEW and display the titles that were borrowed by at least 20% of clients
# Creates a view with the name Query10_View.
CREATE VIEW Query10_View AS
# Selects the book titles from the join of the Book and Borrower table giving the result alias Book Title.
SELECT bookTitle AS 'Book Title'
FROM Book B
         JOIN Borrower B2 ON B.bookID = B2.bookID
# Groups the result by bookTitle.
GROUP BY bookTitle
# Filters the grouping so that the number of like occurrences of a client ID are at least 20% or greater than the
# total number of clients.
HAVING COUNT(clientID) >= 20 / 100 * MAX(clientID)
# Orders the result by the number of like occurrences of a client ID in descending order.
ORDER BY COUNT(clientID) DESC;


# DONE
# Query 11 - The top month of borrows in 2017
# Selects the months clients borrowed from the Borrower table converting the month number into the month name using
# the MONTHNAME function and giving the result the alias Month.
SELECT MONTHNAME(borrowDate) AS Month
FROM Borrower
# Filters the result yielding only records where the borrow year is 2017.
WHERE YEAR(borrowDate) = 2017
# Groups the result by Month.
GROUP BY Month
# Orders the result by the number of like occurrences of each month in descending order.
ORDER BY COUNT(borrowDate) DESC
# Limits the result to the top month of borrows within the specified date range.
LIMIT 1;


# DONE
# Query 12 - Average number of borrows by age
# Selects the clientAge giving the result the alias Age and borrowCount from the nested select statement.
# The sum of borrowCount and the number of like occurrences of a clients age are used to produce the average number
# of borrowed books rounded to two decimal places, the result of which is given the alias Average Borrows.
SELECT clientAge AS Age, ROUND(SUM(borrowCount) / COUNT(clientAge), 2) AS 'Average Borrows'
FROM (
         # Selects the birth date and the borrowID from the join of the Borrower and Client table giving the result of
         # the number of like occurrences of the borrowID the alias borrowCount.
         # The client date of birth is used to calculate the client age and the result is given the alias clientAge.
         SELECT YEAR(CURDATE()) - clientDOB AS clientAge,
                COUNT(borrowID)             AS borrowCount
         FROM Borrower B
                  JOIN Client C ON C.clientID = B.clientID
         # Groups the result by clientID.
         GROUP BY C.clientID
         # Orders the result by clientAge in descending order giving the table the alias Tbl_A.
         ORDER BY clientAge DESC) AS Tbl_A
# Groups the result by Age giving the average number of borrows by age.
GROUP BY Age;


# DONE
# Query 13 - The oldest and the youngest clients of the library
# Selects and concats the first and last client names, as well as the birth date from the Clients table giving the
# result of the concat the alias Name.
SELECT CONCAT(clientFirstName, ' ', clientLastName) AS Name,
       # The client date of birth is used to calculate the client age and the result is given the alias Age.
       YEAR(CURDATE()) - clientDOB                  AS Age
FROM Client
# Filters the result yielding only records where the clients date of birth is equal to the maximum clientDOB value or
# the minimum clientDOB value from the Client table.
WHERE clientDOB = (SELECT MAX(clientDOB) FROM Client)
   OR clientDOB = (SELECT MIN(clientDOB) FROM Client)
# Orders the result by Age, giving the names of the oldest and youngest clients in within the Clients table in
# descending order.
ORDER BY Age DESC;


# DONE
# Query 14 - First and last names of authors that wrote books in more than one genre
# Selects and concats the first and last author names from the join of the Author and Book table giving the result the
# alias Author.
SELECT CONCAT(authorFirstName, ' ', authorLastName) AS Author
FROM Author A
         JOIN Book B ON A.authorID = B.bookAuthor
# Groups the result by Author.
GROUP BY Author
# Filters the grouping so that the number of genres that an author has written books in is greater than one.
HAVING COUNT(Author) > 1
# Orders the result by the number of different genres an author has written books in, giving the first and last names
# of authors that wrote books in more than one genre.
ORDER BY COUNT(authorID) DESC;



