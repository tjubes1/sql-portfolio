-- Chinook SQL Practice | Section 1: Writing Queries
-- Database: Chinook (SQLite), run in DBeaver
-- Topics: SELECT, WHERE, BETWEEN, IN, LIKE, NULL

**1.1** List every column and every row from the Genre table.
SELECT *
FROM Genre;

**1.2** Show only FirstName, LastName, and Country for every customer.
SELECT FirstName, LastName, Country
FROM Customer

**1.3** Find all customers from Brazil.
SELECT FirstName, LastName
FROM Customer
WHERE Country = 'Brazil';

**1.4** Find customers who are in the USA with the state CA, OR who are in Canada. Show FirstName, LastName, Country, State.
SELECT FirstName, LastName, Country, State
FROM Customer
WHERE Country = 'USA' and State = 'CA' 
OR Country = 'Canada' ;

**1.5** How many tracks are between 200,000 and 300,000 milliseconds long 
SELECT COUNT(TrackId)
FROM Track 
WHERE Milliseconds BETWEEN 200000 and 300000 ;

**1.6** Find customers from Germany, France, or Brazil using IN. Show FirstName, LastName, Country.
SELECT FirstName, LastName, Country
FROM Customer
WHERE Country IN ('Germany', 'France', 'Brazil')

**1.7** Find customers who are NOT from the USA. Show FirstName, LastName, Country.
SELECT FirstName, LastName, Country
FROM Customer
WHERE Country NOT IN('USA') ;
*You can also write Country <> 'USA'.*

**1.8** Find customers whose last name starts with the letter S.
SELECT FirstName, LastName
FROM Customer
WHERE LastName LIKE 'S%' ;
* % matches any number of characters.*

**1.9** Find customers who have no Company recorded. Show FirstName, LastName, Company.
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
*Dates are text in SQLite, so you can compare them as strings.*
SELECT *
FROM Invoice 
WHERE InvoiceDate LIKE '2010%' AND Total >= 10;

Can also use BETWEEN for dates