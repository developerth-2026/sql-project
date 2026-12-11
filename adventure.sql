USE AdventureWorks2022
GO
SELECT * from Production.Product
SELECT * FROM HumanResources.Employee
SELECT*FROM Person.Person
SELECT *from Sales.Store
SELECT *from Sales.Customer



SELECT*from Production.Product
WHERE ListPrice>500
--------------------
select [name] as 'name mahsol',ListPrice AS 'bishtar az myangin'
FROM Production.Product
where ListPrice>(select AVG(ListPrice) FROM Production.Product)
---------------------
SELECT [name] AS 'items name' ,ListPrice as 'kamtar az myangin'
FROM Production.Product
WHERE ListPrice<(select AVG(ListPrice)FROM Production.Product)
--------------------
SELECT [name] as 'items name',ListPrice AS 'barabar ba myangin'
FROM Production.Product
WHERE ListPrice=(select AVG(ListPrice) FROM Production.Product)
--------------------------------------------------------------
SELECT * FROM Production.Product
WHERE ListPrice=(
    select MAX(ListPrice)
    FROM Production.Product
)
------------------------------------------
select [name], listprice
FROM Production.Product
WHERE ListPrice=(select MAX(ListPrice) from Production.Product)
---------------------------------------------------------------
select GETDATE()
select day(GETDATE()) as 'day'
select month(GETDATE()) as 'month'
select year(getdate()) as 'year'
select day(GETDATE())as 'day',MONTH(GETDATE()) as 'month',YEAR(GETDATE()) as 'year'
select GETUTCDATE()
select DATEDIFF(day,'1404-01-01','1405-01-01')
select DATEDIFF(MONTH,'1404-01-01','1405-01-01')
select DATEDIFF(year,'1404-01-01','1405-01-01')
select DATEADD(day,5,GETDATE())
select DATEADD(MONTH,5,GETDATE())
select DATEADD(YEAR,5,GETDATE())
---------------------------------------------
CREATE function dbo.namayesh(@min int , @max int)
RETURNS TABLE
AS
BEGIN
 DECLARE @listprice
select ListPrice
from Production.Product
 SET @listprice=listprice
 return @listprice
END 
SET NOCOUNT on
select CustomerID
FROM Sales.Customer
UNION
select BusinessEntityID
from HumanResources.Employee

select  firstname as f
from Person.Person as p
JOIN
 HumanResources.Employee as h
on p.BusinessEntityID=h.BusinessEntityID
UNION
select name as n
from Production.Product as p
join Sales.Customer as s
on s.CustomerID=p.ProductID

select  firstname as f
from Person.Person as p
JOIN
 HumanResources.Employee as h
on p.BusinessEntityID=h.BusinessEntityID
INTERSECT
select name as n
from Production.Product as p
join Sales.Customer as s
on s.CustomerID=p.ProductID

select  firstname as f
from Person.Person as p
JOIN
 HumanResources.Employee as h
on p.BusinessEntityID=h.BusinessEntityID
EXCEPT
select name as n
from Production.Product as p
join Sales.Customer as s
on s.CustomerID=p.ProductID

select  s.CustomerID,s.AccountNumber,s.PersonID,p.FirstName,p.LastName
INTO midtable
FROM Sales.Customer as s
join Person.Person as p
on p.BusinessEntityID=s.CustomerID
WHERE CustomerID>10

select * from midtable

select firstname,lastname
into newtable
from Person.Person
where PersonType='em'
select * from #newtable

select firstname,lastname
into #newtable
from Person.Person
where PersonType='em'

CREATE VIEW newwtable
AS 
SELECT *
from HumanResources.Employee
WHERE BusinessEntityID>10

select * from newwtable
