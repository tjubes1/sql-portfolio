# Chinook SQL Exercises

Practice set for DBeaver's sample database (Chinook, a fictional music store). Covers every topic from the Introduction to SQL course.

**Tables:** Album, Artist, Customer, Employee, Genre, Invoice, InvoiceLine, MediaType, Playlist, PlaylistTrack, Track.

**Key columns:** Album(AlbumId, Title, ArtistId) | Artist(ArtistId, Name) | Customer(CustomerId, FirstName, LastName, Company, City, State, Country, SupportRepId ...) | Employee(EmployeeId, LastName, FirstName, Title, ReportsTo ...) | Genre(GenreId, Name) | Invoice(InvoiceId, CustomerId, InvoiceDate, BillingCountry, Total ...) | InvoiceLine(InvoiceLineId, InvoiceId, TrackId, UnitPrice, Quantity) | Track(TrackId, Name, AlbumId, MediaTypeId, GenreId, Composer, Milliseconds, Bytes, UnitPrice)

**Note:** If a column name differs in your copy, expand the table in DBeaver to check it. RIGHT JOIN and FULL OUTER JOIN need SQLite 3.39 or newer.

---


## Section 1: Writing Queries (SELECT, WHERE, BETWEEN, IN, NULL)

**1.1** List every column and every row from the Genre table.


**1.2** Show only FirstName, LastName, and Country for every customer.


**1.3** Find all customers from Brazil.


**1.4** Find customers who are in the USA with the state CA, OR who are in Canada. Show FirstName, LastName, Country, State.



**1.5** How many tracks are between 200,000 and 300,000 milliseconds long (inclusive)?


**1.6** Find customers from Germany, France, or Brazil using IN. Show FirstName, LastName, Country.


**1.7** Find customers who are NOT from the USA. Show FirstName, LastName, Country.


**1.8** Find customers whose last name starts with the letter S.


**1.9** Find customers who have no Company recorded. Show FirstName, LastName, Company.


**1.10** Find customers who DO have a State recorded.
SELECT FirstName, LastName, Company, State
FROM Customer
WHERE STATE IS NOT NULL;

**1.11** Show 10 tracks that have no Composer listed. Show TrackId and Name.


**1.12** Find invoices from the year 2010 with a Total above 10. InvoiceDate is stored as text like '2010-03-05 00:00:00'.



## Section 2: Ordering, Grouping, and Aggregate Functions

**2.1** Show the 10 longest tracks. Show Name and Milliseconds, longest first.


**2.2** List customers ordered by Country, then by LastName within each country.


**2.3** List each country customers come from, with no duplicates.


**2.4** Count customers per country, most customers first.


**2.5** Show total sales (sum of Total) per BillingCountry, highest first.


**2.6** Show only the countries that have more than 5 customers.


**2.7** Find the average, minimum, and maximum invoice Total in one query.


**2.8** Count tracks per GenreId. Show only genres with more than 100 tracks.


**2.9** Compare COUNT(*), COUNT(Composer), and COUNT(DISTINCT Composer) on the Track table. Why are they different?


**2.10** Find customers whose invoices add up to more than 45 in total. Show CustomerId and the total, highest first.


**2.11** Show total sales per year for 2011 and later. Use strftime to get the year.


## Section 3: Joining Tables

**3.1** INNER JOIN: show each album's Title with its artist's Name.


**3.2** Show 20 tracks with the track name, album title, and genre name. This joins three tables.


**3.3** Show each customer's name with the name of their support representative (from Employee).



**3.4** LEFT JOIN: find artists that have no albums.


**3.5** Self join: list each employee with the name of their manager. The top person has no manager, but should still appear.


**3.6** Top 5 artists by revenue. Revenue is UnitPrice * Quantity from InvoiceLine. This joins four tables.


**3.7** RIGHT JOIN: write the artists-with-no-albums query again, but start FROM Album and use a RIGHT JOIN to Artist.


**3.8** FULL OUTER JOIN: join Artist and Album with a FULL OUTER JOIN and count the rows returned. Why does the count equal albums plus artists with no albums?


**3.9** NATURAL JOIN: join Album and Artist using NATURAL JOIN. Show Title and Name.


**3.10** NATURAL JOIN trap: run Track NATURAL JOIN Genre and count the rows. Then explain why you get so few compared to an INNER JOIN on GenreId.
 Both tables have GenreId and also a column called Name, so it requires both to match. This is why NATURAL JOIN is risky.*


## Section 4: Subqueries, Aliases, and UNION

**4.1** Find tracks longer than the average track length. Show Name and Milliseconds.


**4.2** Using IN with a subquery, find customers who have at least one invoice over 20. Show distinct FirstName and LastName.


**4.3** Find artists that have albums, using IN with a subquery. Then find those without albums using NOT IN. Compare with your LEFT JOIN answers.


**4.4** Use a subquery in FROM (a derived table) to calculate each customer's total spending, then find the average of those totals.


**4.5** Show each invoice's InvoiceId and Total, plus a column for how far it is from the average invoice Total. Alias the new column difference_from_avg.


**4.6** Using table aliases, list track names with their album titles for album 1. Use AS for both tables.


**4.7** UNION: list every distinct city that appears in either Customer or Employee.



**4.8** UNION ALL: run the same query with UNION ALL and compare the row counts. What changed?



**4.9** UNION with labels: combine customers and employees into one list showing FirstName, LastName, and a column named role that says 'Customer' or 'Employee'.


**4.10** Challenge: find tracks priced above the average price of their own genre (a correlated subquery). Show 20 rows with Name, GenreId, UnitPrice.



## Section 5: Adding, Updating, and Deleting Data (practice copies only)

These change data. Do them on the Practice_ copies only, and run them in order. If you make a mistake, drop the practice tables and start again. Make sure DBeaver is in auto-commit mode unless the exercise says otherwise.

**5.1** Make a practice copy of the Genre table so the original stays safe.


**5.2** Insert one new genre with GenreId 26 and the name 'Synthwave' into Practice_Genre.


**5.3** Insert two genres in one statement: GenreId 27 'Lo-Fi' and GenreId 28 'Hyperpop'.


**5.4** Make a practice copy of the Customer table.


**5.5** INSERT ... SELECT: create an empty table with the same columns as Customer, then insert only the Brazilian customers into it.


**5.6** UPDATE one row: first SELECT customer 2 from Practice_Customer to preview it, then set Company to 'Example Corp' for that customer only.


**5.7** UPDATE many rows: change Country from 'USA' to 'United States' in Practice_Customer. Check how many rows should change before you run it.


**5.8** UPDATE with NULL: set State to 'N/A' wherever State is NULL in Practice_Customer.



**5.9** UPDATE using an expression: add ' (new)' to the end of the name of every genre with GenreId above 25 in Practice_Genre.


**5.10** DELETE one row: remove GenreId 28 from Practice_Genre.


**5.11** DELETE with a condition: remove all customers from Brazil from Practice_Customer. Count them first.


**5.12** Remove the Practice_Brazil table completely. What is the difference between DELETE FROM a table and DROP TABLE?


**5.13** Optional, transactions: in DBeaver switch to manual commit mode, delete every row from Practice_Customer, check the count, then roll back. Confirm the rows return.
*Hint: This is how you test risky changes safely. In auto-commit mode, a DELETE is saved immediately. In manual commit mode, DBeaver has its own Commit and Rollback buttons, so you may not need to type BEGIN.*



