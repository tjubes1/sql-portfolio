-- Chinook SQL practice | Section 4: Subqueries, Aliases, and UNION
-- Database: Chinook (SQLite), run in DBeaver
-- Topics: subqueries (WHERE, FROM, SELECT), IN and NOT IN, correlated subqueries, AS aliases, UNION, UNION ALL

**4.1** Find tracks longer than the average track length. Show Name and Milliseconds.
* The inner query returns one number the outer query compares against.*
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
* NOT IN returns nothing if the subquery contains a NULL, so be careful with it.*
SELECT Name FROM Artist WHERE ArtistId IN 
	(SELECT ArtistId FROM Album);
SELECT Name FROM Artist WHERE ArtistId NOT IN 
	(SELECT ArtistId FROM Album);

**4.4** Use a subquery in FROM (a derived table) to calculate each customers total spending, then find the average of those totals.
*A subquery in FROM must have an alias.*
SELECT AVG(total_spent) as avg_customer_spend
FROM (SELECT CustomerId, SUM(Total) as total_spent FROM Invoice GROUP BY CustomerId) AS customer_totals;

**4.5** Show each invoices InvoiceId and Total, plus a column for how far it is from the average invoice Total. Alias the new column difference_from_avg.
* AS gives a column or table a readable name.*
SELECT InvoiceId, Total, Total - (SELECT AVG(Total) FROM Invoice) AS difference_from_avg 
FROM Invoice 
LIMIT 15;

**4.6** Using table aliases, list track names with their album titles for album 1. Use AS for both tables.
SELECT t.Name as track_name, a.Title AS album_title
FROM Track t 
INNER JOIN Album a ON t.AlbumId = a.AlbumId 
WHERE a.AlbumId = 1;

**4.7** UNION: list every distinct city that appears in either Customer or Employee.
* UNION removes duplicates.*
SELECT City FROM Customer 
UNION
SELECT City FROM Employee
ORDER BY City;


**4.8** UNION ALL: run the same query with UNION ALL and compare the row counts. What changed?
* UNION ALL keeps duplicates and is faster.*
SELECT City FROM Customer 
UNION ALL
SELECT City FROM Employee
ORDER BY City;


**4.9** UNION with labels: combine customers and employees into one list showing FirstName, LastName, and a column named role that says 'Customer' or 'Employee'.
* Both queries need the same number of columns, in a compatible order.*
SELECT FirstName, LastName, 'Customer' AS role
FROM Customer 
UNION ALL 
SELECT FirstName, LastName, 'Employee' AS role
FROM Employee
ORDER BY LastName;

**4.10** Challenge: find tracks priced above the average price of their own genre (a correlated subquery). Show 20 rows with Name, GenreId, UnitPrice.
* The inner query refers to the outer row, so it runs per row.*
SELECT t.Name, t.GenreId, t.UnitPrice 
FROM Track t 
WHERE t.UnitPrice > (SELECT AVG(t2.UnitPrice) FROM Track t2 WHERE t2.GenreId = t.GenreId) 
LIMIT 20;