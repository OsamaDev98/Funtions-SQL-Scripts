USE MyDatabase;

/*
	String Function
*/

-- Show a list of customers` first names together with their country in one column.
SELECT
	first_name,
	country,
	CONCAT(first_name, '_', country) AS NameWithCountry
FROM
	customers;

-- Transform the customer`s first name to lowercase.
SELECT
	first_name,
	LOWER(first_name) AS LowName
FROM
	customers;

-- Transform the customer`s first name to uppercase.
SELECT
	first_name,
	UPPER(first_name) AS UpName
FROM
	customers;

-- Find customers whose first name contains leading or trailing spaces.
SELECT
	first_name,
	LEN(first_name) AS LenName,
	LEN(TRIM(first_name)) AS LenTrimName,
	LEN(first_name) - LEN(TRIM(first_name)) AS Flag
FROM
	customers
WHERE first_name != TRIM(first_name);

-- Remove dashes (-) from a phone number.
SELECT
	'123-456-789' AS Phone,
	REPLACE('123-456-789', '-', '/') AS CleanPhone;

-- Replace file extence from txt to csv.
SELECT
	'report.txt' AS FileName,
	REPLACE('report.txt', '.txt', '.csv') AS CleanFileName;

-- Calculate the length of each customer`s first name.
SELECT
	first_name,
	LEN(first_name) AS LenName
FROM
	customers;

-- Retrieve the first two characters of each first name.
SELECT
	first_name,
	LEFT(TRIM(first_name), 2) AS Chars
FROM
	customers;

-- Retrieve the last two characters of each first name.
SELECT
	first_name,
	RIGHT(TRIM(first_name), 2) AS Chars
FROM
	customers;

-- Retrieve a list of customers` first names after removeing the first character.
SELECT
	first_name,
	SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS Chars
FROM
	customers;

/*
	Numeric Functions
*/

SELECT
	3.516,
	ROUND(3.516, 2) AS Round_2,
	ROUND(3.516, 1) AS Round_1,
	ROUND(3.516, 0) AS Round_0;

SELECT
	-10,
	ABS(-10) AS ABS_Munis,
	ABS(10) AS ABS_Plus

