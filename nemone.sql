USE AdventureWorks2022
GO
SELECT * from Production.Product
SELECT * FROM HumanResources.Employee
SELECT*FROM Person.Person
SELECT *from Sales.Store
select * from Sales.SalesOrderDetail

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
select * from HumanResources.Employee
WHERE VacationHours>all(
    select BusinessEntityID
    from HumanResources.Employee
)
----------------------------------------
select * from Production.Product
WHERE SafetyStockLevel>all(
    select ReorderPoint
    FROM Production.Product
)
---------------------------------------
SELECT * from HumanResources.Employee
WHERE VacationHours>all(
    select SickLeaveHours
    from HumanResources.Employee
)
-------------------------------
SELECT * from HumanResources.Employee
WHERE VacationHours>ANY(
    select SickLeaveHours
    from HumanResources.Employee
)
-----------
SELECT Name,SafetyStockLevel,(select AVG(ReorderPoint) FROM Production.Product) from Production.Product
-----------
SELECT * FROM (select* FROM Production.Product WHERE ReorderPoint>1000) as t;

SELECT name FROM (select* FROM Production.Product WHERE ReorderPoint>100) as p;
-----------
SELECT * from Production.Product p
where SafetyStockLevel>(
    -- Select rows from a Table or View 'TableOrViewName' in schema 'SchemaName'
    SELECT AVG(SafetyStockLevel) FROM Production.Product
    WHERE  ReorderPoint=p.ReorderPoint	/* add search conditions here */
    
) 
---------------
select pe.FirstName,pe.LastName,pe.EmailPromotion,p.BirthDate from Person.Person as pe
INNER JOIN HumanResources.Employee as p
on p.BusinessEntityID=pe.BusinessEntityID
WHERE pe.BusinessEntityID=(select MAX(BusinessEntityID) from Person.Person)
-----------------
select p.firstname,p.lastname FROM Person.Person P
WHERE exists(
    select *
    from Sales.Customer c
    join Sales.SalesOrderHeader soh
    ON soh.CustomerID=c.CustomerID
)
-----------------------
select DISTINCT p.firstname,p.lastname from Person.Person as p
JOIN Sales.Customer c
 on p.BusinessEntityID=c.PersonID
 join Sales.SalesOrderHeader soh
     on soh.CustomerID=c.CustomerID
--------------------------    
select p.FirstName,p.lastname from  Person.Person p 
where exists(
    select 1
    from Sales.Customer C
    join Sales.SalesOrderHeader soh
    on soh.CustomerID=c.CustomerID
)
select upper('snapp')
select lower('SNAPP')
select replace ('python programming','python','java')
select len ('SQL server')

select rtrim('sql server     ')
select LTRIM('       sqlserver')
select trim('        sqlserver       ')
select CHARINDEX('e','erver')
select SUBSTRING('sql server',3,10)
select left('sql server',3)
select RIGHT('sql server',6)
select CONCAT('hello','world')
select CONCAT('hello',null)
select 'hello'+'world'+null
select GETUTCDATE()
select day(GETDATE()) as DAY

CREATE function dbo.fullname (@firstname NVARCHAR(50),@lastname NVARCHAR(50))
RETURNS NVARCHAR(100)
as 
BEGIN
    RETURN @firstname+''+@lastname
END    
 
 SELECT dbo.fullname('ali','ahmadi') 

 CREATE function dbo.malliat(@price money)
 RETURNS money
 as 
 BEGIN
        return @price*0.2
END        

SELECT dbo.malliat(50000)

CREATE function dbo.upfname(@firstname NVARCHAR(50))
RETURNS NVARCHAR(50)
AS
BEGIN
        return UPPER(@firstname)
END        

select dbo.upfname('ali')

create function  dbo.lowfname(@firstname NVARCHAR(50))
RETURNS NVARCHAR (50)
AS
BEGIN 
        return lower(@firstname)
END        

select dbo.lowfname('ALI')

create function dbo.uplname(@lastname NVARCHAR(50))
RETURNS NVARCHAR(50)
as 
BEGIN   
    return upper(@lastname)
END    

select dbo.uplname('ali')

create function dbo.lowlnam(@lastname NVARCHAR(50))
RETURNS NVARCHAR(50)
AS
BEGIN
        return lower(@lastname)
END

select dbo.lowlnam('ALI')

CREATE function dbo.getperson(@id int)
RETURNS TABLE
AS
RETURN
(
    select * from Person.Person
    WHERE BusinessEntityID=@id
)

SELECT * from dbo.getperson(1)

CREATE FUNCTION dbo.square(@an int)
returns INT
AS
BEGIN 
    DECLARE @result INT
    set @result= @an * @an
    RETURN @result
END    

SELECT dbo.square(6)

create function dbo.circle(@n int)
RETURNS INT
AS
BEGIN
    DECLARE @result INT
    SET @result=@n * @n *3.14
    return @result
END    

select dbo.circle(3)

create function dbo.mostatil(@n int,@m int)
RETURNS INT
AS
BEGIN
     DECLARE @result INT
     SET @result=@n*@m
     return @result
END     


select dbo.mostatil(2,3)

create function discount(@n int )
returns int 
as 
BEGIN 
        DECLARE @price DECIMAL(18,2),@finalprice DECIMAL(18,2)
        SELECT @price=listprice 
        from Production.Product
        WHERE ProductID=@n
        set @finalprice= @price - (@price * 0.02)
        return @finalprice
END        


select dbo.discount(3)

create FUNCTION discount1(@productid int)
returns INT
as 
BEGIN 
        DECLARE @price DECIMAL(18,2),@finalprice DECIMAL(18,2)
        SELECT @price=listprice
        from Production.Product
        WHERE ProductID=@productid 
        set @finalprice=@price-(@price * 0.05)
        RETURN @finalprice
END        

select dbo.discount1(3)

select nationalidnumber ,dbo.discount1(nationalidnumber)
from HumanResources.Employee

alter function discount(@n INT)
RETURNS INT
AS
BEGIN
     DECLARE @price DECIMAL(18,2), @finalprice DECIMAL(18,2)

     select @price=listprice
     FROM Production.Product
     WHERE @n=ProductID
     if @price=null or @price=0
     return NULL
     ELSE
     SET @finalprice=@price-(@price*0.1)
     RETURN @finalprice
END     

select dbo.discount(1)

update Production.Product
SET ListPrice=73000


select listprice , dbo.discount(ProductID)
from Production.Product
where ListPrice>0
and dbo.discount(ProductID) is NOT NULL

select round(rand(),2)
select floor(56.33)
select ceiling(56.77)
select sqrt(25)
select abs(8)
select POWER(2,3)
--------------------
CREATE function dbo.nama(@min int,@max int)
RETURNS TABLE
AS
RETURN
(
    select * from Production.Product 
    where ListPrice BETWEEN @min and @max
)

CREATE FUNCTION dbo.nama
(
    @min INT,
    @max INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM Production.Product
    WHERE ListPrice BETWEEN @min AND @max
);

ALTER PROC sp_zakhire
AS
BEGIN 
    select [NAME],[listprice],
    from Production.Product
END    

EXEC sp_zakhire

create NONCLUSTERED index IX_name
on Production.Product(NAME)

select * from Production.Product
WHERE Name= 'blade'

------------------------
CREATE UNIQUE NONCLUSTERED INDEX IX_productnumbere
on  Production.Product(productnumber)

create UNIQUE NONCLUSTERED INDEX IX_productnumber
on Production.Product(name,productnumber)

---------------------------
create index IX_lastname
on Person.person(lastname)

create index IX_firstname_lastname
on person.person(firstname,lastname)


drop index IX_lastname
on Person.Person

EXEC sp_helpindex 'person.person';

exec sp_rename
'producton.product.IX_product_productnumber', 'IX_product_number','index';

sys.dm_db_index_physical_STATUS
select *
from sys.dm_db_index_physical_stats(
    DB_ID(),
   NULL,
    null,
    null,
    'detailed'
)

select OBJECT_ID('production.PRODUCT')


SELECT
        OBJECT_NAME(ips.OBJECT_ID) as tablename,
        ips.index_id,
        i.name,
        ips.avg_fragmentation_in_percent,
        ips.page_count
    from sys.dm_db_index_physical_stats(
        DB_ID(),
        OBJECT_ID('production.PRODUCT'),
        null,
        null,
        'limited'
    ) as ips 
   join sys.index as i  
   on ips.object_id=i.OBJECT_ID
   and ips.index_id=i.index_id 

create index IX_lastname
on person.person(lastname)
WITH (FILLFACTOR=80)

CREATE PROC sp_division0
as 
BEGIN
BEGIN TRY
    select 1/0
    end TRY

BEGIN CATCH
    select ERROR_MESSAGE() as 'message khata',
    ERROR_PROCEDURE() as 'message producer',
    ERROR_LINE() as 'message line'
end CATCH
END    

EXEC sp_division0

select * from Production.Product

ALTER proc sp_updet
@productid int,@price money
as 
BEGIN
    BEGIN TRY
    BEGIN TRANSACTION
    UPDATE Production.Product
    SET ListPrice=@price
    WHERE ProductID=@productid
    COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
     IF @@TRANCOUNT>0
    ROLLBACK TRANSACTION
    -- select ERROR_MESSAGE() as 'message khata',
    -- ERROR_PROCEDURE() as 'message producer',
    -- ERROR_LINE() as 'message line'
    DECLARE @eerormessage  VARCHAR(100),
            @servity VARCHAR(20),
            @state VARCHAR(30)
            RAISERROR(@eerormessage,@servity,@state)

end CATCH
END    


EXEC sp_updet 1,100000

CREATE table sabeasd(
    LOGid int IDENTITY(1,1) PRIMARY KEY,
    detailid int ,
    oldprice money,
    newprice money,
    changedate DATETIME DEFAULT GETDATE(),
    changeby NVARCHAR(100)
);
create TRIGGER tri_sales.SalesOrderDetail
on Sales.SalesOrderDetail
after UPDATE
AS
BEGIN
    set NOCOUNT on;
    if update(unitprice)
    BEGIN 
    INSERT into sabeasd(detailid,oldprice,newprice,changeby)
    SELECT i.SalesOrderDetail,
            d.unitprice as oldprice,
            i.unitprice as newprice,
            suser_name() as changeby
    from inserted as i
    join deleted as d
    on i.SalesOrderDetailid=d.SalesOrderDetailid
    where i.unitprice <> d.unitprice

    end
END


    

