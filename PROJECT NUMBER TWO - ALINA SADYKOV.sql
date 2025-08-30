--Q1

SELECT t1.*, t2.name,t2.color, t2. listprice, t2.size
FROM (SELECT ProductID
	  FROM Production.Product
	  EXCEPT
      SELECT ProductID
	  FROM Sales.SalesOrderDetail
	  ) t1
LEFT JOIN Production.Product t2
ON t1.ProductID = t2.ProductID
ORDER BY 1

--Q2

SELECT CustomerID, ISNULL(FirstName, 'Unknown'), ISNULL(LastName, 'Unknown')
FROM (SELECT CustomerID
	  FROM Sales.Customer
   	  EXCEPT 
	  SELECT CustomerID
	  FROM Sales.SalesOrderHeader) T
LEFT JOIN Person.Person P
ON T.CustomerID = P.BusinessEntityID
ORDER BY CustomerID

--Q3

SELECT TOP 10 s.CustomerID, FirstName, LastName, COUNT(SalesOrderID) CountOfOrders
FROM Sales.SalesOrderHeader S
INNER JOIN Sales.Customer C
ON s.CustomerID = c.CustomerID
INNER JOIN Person.Person P
ON c.PersonID = p.BusinessEntityID
GROUP BY s.CustomerID, Firstname, LastName
ORDER BY COUNT(SalesOrderID) DESC

--Q4

SELECT FirstName, LastName, JobTitle, HireDate, COUNT(JobTitle) OVER(PARTITION BY JobTitle ORDER BY JobTitle) CountOfTitle 
FROM HumanResources.Employee H
INNER JOIN Person.Person P
ON h.BusinessEntityID = p.BusinessEntityID

--Q5

SELECT SalesOrderID, CustomerID, FirstName, LastName, LastOrder, PreviousOrder
FROM (
	  SELECT s.SalesOrderID, s.CustomerID, FirstName, LastName, OrderDate AS LastOrder, 
	  LEAD(OrderDate) OVER(PARTITION BY s.CustomerID ORDER BY OrderDate DESC) PreviousOrder,
	  ROW_NUMBER() OVER (PARTITION BY s.CustomerID ORDER BY OrderDate DESC) RN
	  FROM Sales.SalesOrderHeader S
	  INNER JOIN Sales.Customer C
	  ON s.CustomerID = c.CustomerID
	  INNER JOIN Person.Person P
	  ON c.PersonID = p.BusinessEntityID) A
WHERE RN = 1

--Q6

SELECT *
FROM (
	SELECT *, DENSE_RANK() OVER(PARTITION BY Year ORDER BY Total DESC) DR
	FROM (
		SELECT YEAR(OrderDate) Year, so.CustomerID, FirstName, LastName, SUM(LineTotal) Total
		FROM Sales.SalesOrderDetail D 
		INNER JOIN Sales.SalesOrderHeader SO
		ON d.SalesOrderID = so.SalesOrderID
		INNER JOIN Sales.Customer C
		ON So.CustomerID = c.CustomerID
		INNER JOIN Person.Person P 
		ON c.PersonID = p.BusinessEntityID
		GROUP BY YEAR(OrderDate), so.CustomerID, FirstName, LastName, d.SalesOrderID
		) T 
	) T2
WHERE DR = 1

 --Q7
 SELECT [Month],[2011], [2012], [2013], [2014]
FROM (
    SELECT [year], [Month]
    FROM (
        SELECT YEAR(OrderDate) AS [year], MONTH(OrderDate) AS [Month]
        FROM Sales.SalesOrderHeader
    ) AS A
) AS B
PIVOT (
    COUNT([year])
    FOR [year] IN ([2011], [2012], [2013], [2014])
) AS PivotTable 
ORDER BY 1


--Q8

WITH a (Year, Month, Sum_Price) AS (
									SELECT YEAR(OrderDate) Year,
										   MONTH(OrderDate) Month,
										   SUM(LineTotal) Sum_Price
									FROM Sales.SalesOrderHeader S
									INNER JOIN Sales.SalesOrderDetail D
									ON s.SalesOrderID = d.SalesOrderID
									GROUP BY YEAR(OrderDate), Month(OrderDate)
									)

SELECT *
FROM (
	  SELECT Year, CAST(Month AS VARCHAR(255)) Month , Sum_Price, 
	  SUM(Sum_Price) OVER(PARTITION BY Year ORDER BY Month) Money
	  FROM a
	  UNION ALL 
	  SELECT YEAR(OrderDate), 'grand_total', NULL, SUM(LineTotal)
	  FROM Sales.SalesOrderHeader S
	  INNER JOIN Sales.SalesOrderDetail D
	  ON s.SalesOrderID = d.SalesOrderID
	  GROUP BY YEAR(OrderDate)
	  ) b
ORDER BY 1, CASE WHEN Month = '1' THEN 1
				 WHEN Month = '2' THEN 2
		   	     WHEN Month = '3' THEN 3
				 WHEN Month = '4' THEN 4
				 WHEN Month = '5' THEN 5
				 WHEN Month = '6' THEN 6
				 WHEN Month = '7' THEN 7
				 WHEN Month = '8' THEN 8
				 WHEN Month = '9' THEN 9
				 WHEN Month = '10' THEN 10
				 WHEN Month = '11' THEN 11
				 WHEN Month = '12' THEN 12
				 WHEN Month = 'grand_total' THEN 13 END

--Q9

SELECT *, DATEDIFF(dd, PreEmpHDate, HireDate) AS DiffDays
FROM (
		SELECT Name AS DepartmentName, e.BusinessEntityID AS EmployeeID, 
		FirstName +' '+ LastName AS FullName, HireDate,
		DATEDIFF(mm, HireDate, GETDATE()) AS Seniority,
		LEAD(FirstName) OVER(PARTITION BY d.Name ORDER BY HireDate DESC) +' '+
		LEAD(LastName) OVER(PARTITION BY d.Name ORDER BY HireDate DESC) AS PreviousEmpName,
		LEAD(HireDate) OVER(PARTITION BY d.Name ORDER BY HireDate DESC) AS PreEmpHDate
		FROM Person.Person PP
		INNER JOIN HumanResources.Employee E
		ON PP.BusinessEntityID=E.BusinessEntityID
		INNER JOIN [HumanResources].[EmployeeDepartmentHistory] H
		ON e.BusinessEntityID = h.BusinessEntityID
		INNER JOIN [HumanResources].[Department] D
		ON d.DepartmentID = h.DepartmentID 
		AND h.EndDate IS NULL
		) t

--Q10

SELECT HireDate, DepartmentID, String_AGG(Full_name , ' ') a
FROM (
		SELECT h.DepartmentID, HireDate,p.FirstName + ' ' + p.LastName  full_name
		FROM [HumanResources].[Employee] e
	    INNER JOIN [HumanResources].[EmployeeDepartmentHistory] h
		ON e.BusinessEntityID = h.BusinessEntityID AND h.EndDate IS NULL
		INNER JOIN Person.Person p 
		ON p.BusinessEntityID =e.BusinessEntityID
	  ) k
GROUP BY HireDate,DepartmentID
ORDER BY HireDate

