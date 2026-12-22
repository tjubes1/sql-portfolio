-- Chinook SQL practice | Section 3: Joining Tables
-- Database: Chinook (SQLite), run in DBeaver
-- Topics: INNER, LEFT, RIGHT, FULL OUTER, and NATURAL joins, self joins, multi-table joins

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

**3.3** Show each customers name with the name of their support representative (from Employee).
* || joins text in SQLite.*
SELECT c.FirstName AS Cust_FName, c.LastName AS Cust_LName, e.FirstName AS Emp_Fname, e.LastName AS Emp_Lname 
FROM Customer c
INNER JOIN Employee e ON c.SupportRepId = e.EmployeeId;

c.FirstName || ' ' || c.LastName AS customer. In SQLite, || joins text.

**3.4** LEFT JOIN: find artists that have no albums.
* Rows with no match get NULLs from the right table.*
SELECT ar.Name
FROM Artist ar
LEFT JOIN Album al ON ar.ArtistId = al.ArtistId
WHERE al.AlbumId IS NULL;

**3.5** Self join: list each employee with the name of their manager. The top person has no manager, but should still appear.
* Use a LEFT JOIN so the employee with no manager is kept.*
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
* NATURAL JOIN matches on every column with the same name in both tables. Here that is only ArtistId.*
SELECT ar.Name, ar.ArtistId, al.AlbumId 
FROM Album al
NATURAL JOIN Artist ar;

**3.10** NATURAL JOIN trap: run Track NATURAL JOIN Genre and count the rows. Then explain why you get so few compared to an INNER JOIN on GenreId.
 Both tables have GenreId and also a column called Name, so it requires both to match. This is why NATURAL JOIN is risky.*
