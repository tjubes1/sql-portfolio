-- Chinook SQL practice | Section 5: Adding, Updating, and Deleting Data
-- Database: Chinook (SQLite), run in DBeaver
-- Topics: CREATE TABLE AS, INSERT, INSERT ... SELECT, UPDATE, DELETE, DROP TABLE, transactions

**5.1** Make a practice copy of the Genre table so the original stays safe.
CREATE TABLE Practice_Genre 
AS SELECT *
FROM GENRE;

**5.2** Insert one new genre with GenreId 26 and the name 'Synthwave' into Practice_Genre.
* Listing the column names makes the insert safer if the table changes.*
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
* WHERE 1 = 0 is always false, so it copies the structure without any rows.*
CREATE TABLE Practice_Brazil 
AS SELECT * 
FROM Customer WHERE 1 = 0;
INSERT INTO Practice_Brazil 
SELECT * 
FROM Customer 
WHERE Country = 'Brazil';

**5.6** UPDATE one row: first SELECT customer 2 from Practice_Customer to preview it, then set Company to 'Example Corp' for that customer only.
* Always run the same WHERE as a SELECT first. An UPDATE without WHERE changes every row.*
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
* DELETE removes rows but keeps the table. DROP TABLE removes the table itself.*
DROP TABLE Practice_Brazil;