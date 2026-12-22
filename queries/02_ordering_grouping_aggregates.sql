-- Chinook SQL practice | Section 2: Ordering, Grouping, and Aggregate Functions
-- Database: Chinook (SQLite), run in DBeaver
-- Topics: ORDER BY, DISTINCT, GROUP BY, HAVING, COUNT, SUM, AVG, MIN, MAX, strftime

**2.1** Show the 10 longest tracks. Show Name and Milliseconds, longest first.
SELECT Name, Milliseconds
FROM Track
ORDER BY Milliseconds DESC LIMIT 10;

**2.2** List customers ordered by Country, then by LastName within each country.
SELECT LastName, Country
FROM Customer 
ORDER BY Country, LastName;

**2.3** List each country customers come from, with no duplicates.
* DISTINCT removes duplicate rows.*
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
* WHERE filters rows before grouping. HAVING filters groups after.*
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
* Date filter belongs in WHERE because it applies to individual rows.*
SELECT STRFTIME('%Y', InvoiceDate) AS year, SUM(TOTAL) AS total_sales 
FROM Invoice 
WHERE InvoiceDate >= '2011-01-01' GROUP BY year ORDER BY year;