--PROPERTY24 SQL PRACTICE QUESTIONS

--1. Display all properties in the database.
SELECT*FROM Properties;

--2. Show only the CITY, PROVINCE, and PROPERTY_PRICE columns.
SELECT City,
	   Province,
	   Property_Price
FROM Properties;

--3. List all distinct provinces in the table.
SELECT DISTINCT (Province)
FROM properties;
	
--4. Find all properties located in Gauteng.
SELECT*
FROM Properties
WHERE Province='Gauteng'

--5. Show properties priced under R1,500,000.
SELECT*
FROM Properties
WHERE Property_Price<1500000

--6. List properties with more than 3 bedrooms.
SELECT*
FROM Properties
WHERE Bedrooms>3

--7. Find properties with parking for at least 2 cars.
SELECT*
FROM Properties
WHERE Parking >=2;

--8. Show properties where the monthly repayment is greater than R25,000.
SELECT*
FROM Properties
WHERE Monthly_Repayment>25000;

--9. Show all properties ordered by property price from highest to lowest.
SELECT*
FROM Properties
ORDER BY Property_Price Desc;

--10. List properties ordered by floor size from smallest to largest.
SELECT*
FROM Properties
ORDER BY Floor_Size Asc;

--11. Show Gauteng properties ordered by monthly repayment.???Did not specify how to order
SELECT*
FROM Properties
WHERE Province='Gauteng'
ORDER BY Monthly_Repayment DESC;

12. Find Western Cape properties priced below R3,000,000.
SELECT*
FROM Properties
WHERE Province='Western Cape' AND Property_Price<3000000;

--13. Show KwaZulu-Natal properties with 3 or more bedrooms.
SELECT*
FROM Properties
WHERE Province='KwaZulu-Natal' AND Bedrooms>=3;

--14. Find properties in Limpopo or Free State ordered by property price.???
SELECT*
FROM Properties 
WHERE PROVINCE='Limpopo' OR Province='Free State' 
ORDER BY Property_Price ASC;

--15. Show the 10 most expensive properties.
SELECT TOP 10*
FROM Properties 
ORDER BY Property_Price DESC;

--16. Show the 5 cheapest properties.
SELECT TOP 5*
FROM Properties 
ORDER BY Property_Price ASC;

--17. Show the top 10 properties with the largest floor size.
SELECT TOP 10*
FROM Properties 
ORDER BY FLOOR_SIZE DESC;

--18. Which province appears to have the highest priced properties?
SELECT TOP 1 PROVINCE
FROM Properties 
ORDER BY Property_Price DESC;

--19. Which cities appear to have the most affordable housing???What is the range of affordability?
SELECT 
    City,
    AVG(CAST(Property_Price AS BIGINT)) AS Avg_Price
FROM Properties
GROUP BY City
ORDER BY Avg_Price ASC;




--20. What minimum income is typically required for properties priced above R4,000,000?
SELECT Min_Gross_Monthly_Income
FROM Properties
WHERE Property_Price<4000000;
 
