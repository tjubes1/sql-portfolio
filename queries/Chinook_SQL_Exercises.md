# Chinook SQL Exercises

Practice set for DBeaver's sample database (Chinook, a fictional music store). Covers every topic from the Introduction to SQL course.

**How to use this:** Read each prompt, write the query yourself in DBeaver, run it, then compare with the answers file. Save your own queries in `queries/` with a comment at the top for each exercise. Try to get it right before you check.

**Tables:** Album, Artist, Customer, Employee, Genre, Invoice, InvoiceLine, MediaType, Playlist, PlaylistTrack, Track.

**Key columns:** Album(AlbumId, Title, ArtistId) | Artist(ArtistId, Name) | Customer(CustomerId, FirstName, LastName, Company, City, State, Country, SupportRepId ...) | Employee(EmployeeId, LastName, FirstName, Title, ReportsTo ...) | Genre(GenreId, Name) | Invoice(InvoiceId, CustomerId, InvoiceDate, BillingCountry, Total ...) | InvoiceLine(InvoiceLineId, InvoiceId, TrackId, UnitPrice, Quantity) | Track(TrackId, Name, AlbumId, MediaTypeId, GenreId, Composer, Milliseconds, Bytes, UnitPrice)

**Note:** If a column name differs in your copy, expand the table in DBeaver to check it. RIGHT JOIN and FULL OUTER JOIN need SQLite 3.39 or newer.

---


## Section 1: Writing Queries (SELECT, WHERE, BETWEEN, IN, NULL)

**1.1** List every column and every row from the Genre table.
SELECT *
FROM Genre;

**1.2** Show only FirstName, LastName, and Country for every customer.
SELECT FirstName, LastName, Country
FROM Customer

**1.3** Find all customers from Brazil.
*Hint: Text values go in single quotes.*
SELECT FirstName, LastName
FROM Customer
WHERE Country = 'Brazil';

**1.4** Find customers who are in the USA with the state CA, OR who are in Canada. Show FirstName, LastName, Country, State.
*Hint: Use parentheses so AND and OR group the way you intend.*
SELECT FirstName, LastName, Country, State
FROM Customer
WHERE Country = 'USA' and State = 'CA' 
OR Country = 'Canada' ;

**1.5** How many tracks are between 200,000 and 300,000 milliseconds long (inclusive)?
*Hint: BETWEEN includes both ends.*
SELECT COUNT(TrackId)
FROM Track 
WHERE Milliseconds BETWEEN 200000 and 300000 ;

**1.6** Find customers from Germany, France, or Brazil using IN. Show FirstName, LastName, Country.
SELECT FirstName, LastName, Country
FROM Customer
WHERE Country IN ('Germany', 'France', 'Brazil')

**1.7** Find customers who are NOT from the USA. Show FirstName, LastName, Country.
*Hint: You can also write Country <> 'USA'.*
SELECT FirstName, LastName, Country
FROM Customer
WHERE Country NOT IN('USA') ;

**1.8** Find customers whose last name starts with the letter S.
*Hint: % matches any number of characters.*
SELECT FirstName, LastName
FROM Customer
WHERE LastName LIKE 'S%' ;

**1.9** Find customers who have no Company recorded. Show FirstName, LastName, Company.
*Hint: Try = NULL first and see what happens. NULL needs IS NULL.*
SELECT FirstName, LastName, Company
FROM Customer
WHERE Company IS NULL;


**1.10** Find customers who DO have a State recorded.
SELECT FirstName, LastName, Company, State
FROM Customer
WHERE STATE IS NOT NULL;

**1.11** Show 10 tracks that have no Composer listed. Show TrackId and Name.
SELECT TrackId, Name
FROM Track 
Where Composer IS NULL LIMIT 10;

**1.12** Find invoices from the year 2010 with a Total above 10. InvoiceDate is stored as text like '2010-03-05 00:00:00'.
*Hint: Dates are text in SQLite, so you can compare them as strings.*
SELECT *
FROM Invoice 
WHERE InvoiceDate LIKE '2010%' AND Total >= 10;

Can also use BETWEEN for dates


## Section 2: Ordering, Grouping, and Aggregate Functions

**2.1** Show the 10 longest tracks. Show Name and Milliseconds, longest first.
SELECT Name, Milliseconds
FROM Track
ORDER BY Milliseconds DESC LIMIT 10;

**2.2** List customers ordered by Country, then by LastName within each country.
SELECT LastName, Country
FROM Customer 
ORDER BY Country, LastName;

**2.3** List each country customers come from, with no duplicates.
*Hint: DISTINCT removes duplicate rows.*
SELECT DISTINCT Country
FROM Customer
ORDER BY Country;

**2.4** Count customers per country, most customers first.
SELECT Country, COUNT(*) AS customer_count
FROM Customer
GROUP BY Country;

**2.5** Show total sales (sum of Total) per BillingCountry, highest first.
SELECT SUM(Total) AS total_sales, BillingCountry
FROM Invoice
GROUP BY BillingCountry ORDER BY total_sales DESC;

**2.6** Show only the countries that have more than 5 customers.
*Hint: WHERE filters rows before grouping. HAVING filters groups after.*
SELECT COUNT(*) AS customer_count, Country
FROM Customer 
GROUP BY Country HAVING COUNT(*) > 5;

**2.7** Find the average, minimum, and maximum invoice Total in one query.
SELECT AvG(Total) AS Avg_Invoice, MAX(Total) as Max_Invoice, MIN(Total) as Min_Invoice
FROM Invoice;

**2.8** Count tracks per GenreId. Show only genres with more than 100 tracks.
SELECT GenreID, COUNT(*) as Num_Tracks
FROM TRACK 
GROUP BY GenreID HAVING COUNT(*) > 100;

**2.9** Compare COUNT(*), COUNT(Composer), and COUNT(DISTINCT Composer) on the Track table. Why are they different?
COUNT(column) ignores NULLs. COUNT(*) counts every row

**2.10** Find customers whose invoices add up to more than 45 in total. Show CustomerId and the total, highest first.
SELECT SUM(Total) as Invoice_Sum, CustomerId
FROM Invoice 
GROUP BY CustomerId Having SUM(Total) > 45 ORDER BY Invoice_Sum DESC;

**2.11** Show total sales per year for 2011 and later. Use strftime to get the year.
*Hint: Date filter belongs in WHERE because it applies to individual rows.*
SELECT STRFTIME('%Y', InvoiceDate) AS year, SUM(TOTAL) AS total_sales 
FROM Invoice 
WHERE InvoiceDate >= '2011-01-01' GROUP BY year ORDER BY year;


## Section 3: Joining Tables

**3.1** INNER JOIN: show each album's Title with its artist's Name.
SELECT al.Title, ar.Name 
FROM Album as al
INNER JOIN Artist ar ON al.ArtistId = ar.ArtistId;

**3.2** Show 20 tracks with the track name, album title, and genre name. This joins three tables.
SELECT t.Name, al.Title , g.Name
FROM Track t 
INNER JOIN Album al ON t.AlbumId = al.AlbumId 
INNER JOIN Genre g ON t.GenreId = g.GenreId
LIMIT 20;

**3.3** Show each customer's name with the name of their support representative (from Employee).
*Hint: || joins text in SQLite.*
SELECT c.FirstName AS Cust_FName, c.LastName AS Cust_LName, e.FirstName AS Emp_Fname, e.LastName AS Emp_Lname 
FROM Customer c
INNER JOIN Employee e ON c.SupportRepId = e.EmployeeId;

c.FirstName || ' ' || c.LastName AS customer. In SQLite, || joins text.

**3.4** LEFT JOIN: find artists that have no albums.
*Hint: Rows with no match get NULLs from the right table.*
SELECT ar.Name
FROM Artist ar
LEFT JOIN Album al ON ar.ArtistId = al.ArtistId
WHERE al.AlbumId IS NULL;

**3.5** Self join: list each employee with the name of their manager. The top person has no manager, but should still appear.
*Hint: Use a LEFT JOIN so the employee with no manager is kept.*
SELECT e.FirstName || ' ' || e.LastName as Employee, m.FirstName || ' '||  m.LastName as Manager
FROM Employee e 
LEFT JOIN Employee m ON e.ReportsTo = m.EmployeeId;

**3.6** Top 5 artists by revenue. Revenue is UnitPrice * Quantity from InvoiceLine. This joins four tables.
SELECT ar.Name, SUM(il.UnitPrice * il.Quantity) as revenue
FROM InvoiceLine il 
INNER JOIN Track t ON il.TrackId = t.TrackId 
INNER JOIN Album al ON t.AlbumId = al.AlbumId 
INNER JOIN Artist ar ON al.ArtistId = ar.ArtistId
GROUP BY ar.Name ORDER BY revenue DESC LIMIT 5;

**3.7** RIGHT JOIN: write the artists-with-no-albums query again, but start FROM Album and use a RIGHT JOIN to Artist.
*Hint: RIGHT JOIN needs SQLite 3.39 or newer. If DBeaver gives an error, swap the table order and use LEFT JOIN.*
SELECT ar.ArtistId, ar.Name
FROM Album al
RIGHT JOIN Artist ar ON al.ArtistId = ar.ArtistId
WHERE al.AlbumId IS NULL;

**3.8** FULL OUTER JOIN: join Artist and Album with a FULL OUTER JOIN and count the rows returned. Why does the count equal albums plus artists with no albums?
*Hint: Needs SQLite 3.39 or newer. A full join keeps unmatched rows from both sides.*
SELECT COUNT(*)
FROM Album al
FULL OUTER JOIN Artist ar ON al.ArtistId = ar.ArtistId;

**3.9** NATURAL JOIN: join Album and Artist using NATURAL JOIN. Show Title and Name.
*Hint: NATURAL JOIN matches on every column with the same name in both tables. Here that is only ArtistId.*
SELECT ar.Name, ar.ArtistId, al.AlbumId 
FROM Album al
NATURAL JOIN Artist ar;

**3.10** NATURAL JOIN trap: run Track NATURAL JOIN Genre and count the rows. Then explain why you get so few compared to an INNER JOIN on GenreId.
 Both tables have GenreId and also a column called Name, so it requires both to match. This is why NATURAL JOIN is risky.*


## Section 4: Subqueries, Aliases, and UNION

**4.1** Find tracks longer than the average track length. Show Name and Milliseconds.
*Hint: The inner query returns one number the outer query compares against.*
SELECT Name, Milliseconds 
FROM Track 
WHERE Milliseconds > (SELECT AVG(Milliseconds) FROM TRACK)
ORDER BY Milliseconds DESC LIMIT 20;

**4.2** Using IN with a subquery, find customers who have at least one invoice over 20. Show distinct FirstName and LastName.
SELECT DISTINCT FirstName, LastName
FROM Customer
WHERE CustomerId IN 
(SELECT CustomerId FROM Invoice WHERE Total > 20);

**4.3** Find artists that have albums, using IN with a subquery. Then find those without albums using NOT IN. Compare with your LEFT JOIN answers.
*Hint: NOT IN returns nothing if the subquery contains a NULL, so be careful with it.*
SELECT Name FROM Artist WHERE ArtistId IN 
	(SELECT ArtistId FROM Album);
SELECT Name FROM Artist WHERE ArtistId NOT IN 
	(SELECT ArtistId FROM Album);

**4.4** Use a subquery in FROM (a derived table) to calculate each customer's total spending, then find the average of those totals.
*Hint: A subquery in FROM must have an alias.*
SELECT AVG(total_spent) as avg_customer_spend
FROM (SELECT CustomerId, SUM(Total) as total_spent FROM Invoice GROUP BY CustomerId) AS customer_totals;

**4.5** Show each invoice's InvoiceId and Total, plus a column for how far it is from the average invoice Total. Alias the new column difference_from_avg.
*Hint: AS gives a column or table a readable name.*
SELECT InvoiceId, Total, Total - (SELECT AVG(Total) FROM Invoice) AS difference_from_avg 
FROM Invoice 
LIMIT 15;

**4.6** Using table aliases, list track names with their album titles for album 1. Use AS for both tables.
SELECT t.Name as track_name, a.Title AS album_title
FROM Track t 
INNER JOIN Album a ON t.AlbumId = a.AlbumId 
WHERE a.AlbumId = 1;

**4.7** UNION: list every distinct city that appears in either Customer or Employee.
*Hint: UNION removes duplicates.*
SELECT City FROM Customer 
UNION
SELECT City FROM Employee
ORDER BY City;


**4.8** UNION ALL: run the same query with UNION ALL and compare the row counts. What changed?
*Hint: UNION ALL keeps duplicates and is faster.*
SELECT City FROM Customer 
UNION ALL
SELECT City FROM Employee
ORDER BY City;


**4.9** UNION with labels: combine customers and employees into one list showing FirstName, LastName, and a column named role that says 'Customer' or 'Employee'.
*Hint: Both queries need the same number of columns, in a compatible order.*
SELECT FirstName, LastName, 'Customer' AS role
FROM Customer 
UNION ALL 
SELECT FirstName, LastName, 'Employee' AS role
FROM Employee
ORDER BY LastName;

**4.10** Challenge: find tracks priced above the average price of their own genre (a correlated subquery). Show 20 rows with Name, GenreId, UnitPrice.
*Hint: The inner query refers to the outer row, so it runs per row.*
SELECT t.Name, t.GenreId, t.UnitPrice 
FROM Track t 
WHERE t.UnitPrice > (SELECT AVG(t2.UnitPrice) FROM Track t2 WHERE t2.GenreId = t.GenreId) 
LIMIT 20;


## Section 5: Adding, Updating, and Deleting Data (practice copies only)

These change data. Do them on the Practice_ copies only, and run them in order. If you make a mistake, drop the practice tables and start again. Make sure DBeaver is in auto-commit mode unless the exercise says otherwise.

**5.1** Make a practice copy of the Genre table so the original stays safe.
CREATE TABLE Practice_Genre 
AS SELECT *
FROM GENRE;

**5.2** Insert one new genre with GenreId 26 and the name 'Synthwave' into Practice_Genre.
*Hint: Listing the column names makes the insert safer if the table changes.*
INSERT INTO Practice_Genre (GenreId, Name)
VALUES (26, 'Synthwave'); 

**5.3** Insert two genres in one statement: GenreId 27 'Lo-Fi' and GenreId 28 'Hyperpop'.
INSERT INTO Practice_Genre (GenreId, Name)
VALUES (27, 'Lo-Fi'), (28, 'Hyperpop'); 

**5.4** Make a practice copy of the Customer table.
CREATE TABLE Practice_Customer
AS SELECT * 
FROM Customer;

**5.5** INSERT ... SELECT: create an empty table with the same columns as Customer, then insert only the Brazilian customers into it.
*Hint: WHERE 1 = 0 is always false, so it copies the structure without any rows.*
CREATE TABLE Practice_Brazil 
AS SELECT * 
FROM Customer WHERE 1 = 0;
INSERT INTO Practice_Brazil 
SELECT * 
FROM Customer 
WHERE Country = 'Brazil';

**5.6** UPDATE one row: first SELECT customer 2 from Practice_Customer to preview it, then set Company to 'Example Corp' for that customer only.
*Hint: Always run the same WHERE as a SELECT first. An UPDATE without WHERE changes every row.*
SELECT *
FROM Practice_Customer
WHERE CustomerId = 2;
Update Practice_Customer SET Company = 'Example Corp' 
WHERE CustomerId = 2;

**5.7** UPDATE many rows: change Country from 'USA' to 'United States' in Practice_Customer. Check how many rows should change before you run it.
SELECT COUNT(*) 
FROM Practice_Customer 
WHERE Country = 'USA';

UPDATE Practice_Customer 
SET Country = 'United States' 
WHERE Country = 'USA';

**5.8** UPDATE with NULL: set State to 'N/A' wherever State is NULL in Practice_Customer.
*Hint: Use IS NULL, not = NULL.*
UPDATE Practice_Customer 
SET State = 'N/A' 
WHERE State IS NULL;


**5.9** UPDATE using an expression: add ' (new)' to the end of the name of every genre with GenreId above 25 in Practice_Genre.
UPDATE Practice_Genre SET Name = Name || ' (new)' WHERE GenreId > 25;

**5.10** DELETE one row: remove GenreId 28 from Practice_Genre.
DELETE FROM Practice_Genre 
WHERE GenreId = 28;

**5.11** DELETE with a condition: remove all customers from Brazil from Practice_Customer. Count them first.
SELECT COUNT(*) 
FROM Practice_Customer p 
WHERE Country = 'Brazil';

DELETE FROM Practice_Customer 
WHERE Country = 'Brazil';

**5.12** Remove the Practice_Brazil table completely. What is the difference between DELETE FROM a table and DROP TABLE?
*Hint: DELETE removes rows but keeps the table. DROP TABLE removes the table itself.*
DROP TABLE Practice_Brazil;

**5.13** Optional, transactions: in DBeaver switch to manual commit mode, delete every row from Practice_Customer, check the count, then roll back. Confirm the rows return.
*Hint: This is how you test risky changes safely. In auto-commit mode, a DELETE is saved immediately. In manual commit mode, DBeaver has its own Commit and Rollback buttons, so you may not need to type BEGIN.*



