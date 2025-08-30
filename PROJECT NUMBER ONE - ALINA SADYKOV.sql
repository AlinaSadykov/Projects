USE AdventureWorks2017;

CREATE SCHEMA My_Project;

CREATE TABLE My_Project.SalesOrderDetail_2 (
SalesOrderID INT PRIMARY KEY (SalesOrderID, SalesOrderDetailID) FOREIGN KEY REFERENCES My_Project.SalesOrderHeader_2(SalesOrderID) NOT NULL,
SalesOrderDetailID INT NOT NULL,
CarrierTrackingNumber NVARCHAR(25) NULL,
OrderQty INT NOT NULL,
ProductID INT FOREIGN KEY REFERENCES Production.Product(ProductID) NOT NULL,
SpecialOfferID INT FOREIGN KEY REFERENCES Sales.SpecialOffer(SpecialOfferID) NOT NULL,
UnitPrice INT NOT NULL,
UnitPriceDiscount INT NOT NULL,
LineTotal INT NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.SalesOrderDetail_2;

INSERT INTO My_Project.SalesOrderDetail_2
SELECT *
FROM Sales.SalesOrderDetail;

--SELECT *
--FROM My_Project.SalesOrderDetail_2;

--SELECT *
--FROM Sales.SalesOrderDetail;

------------------------------------------------------------------------------

CREATE TABLE My_project.SalesOrderHeader_2 (
[SalesOrderID] INT PRIMARY KEY NOT NULL,
[RevisionNumber] INT NOT NULL,
[OrderDate] DATETIME NOT NULL,
[DueDate] DATETIME NOT NULL,
[ShipDate] DATETIME NOT NULL,
[Status] INT NOT NULL,
[OnlineOrderFlag] INT NOT NULL,
[SalesOrderNumber] NVARCHAR(25) NOT NULL,
[PurchaseOrderNumber] NVARCHAR(25) NULL,
[AccountNumber] NVARCHAR(15) NULL,
[CustomerID] INT FOREIGN KEY REFERENCES My_Project.Customer_2(CustomerID) NOT NULL, 
[SalesPersonID] INT FOREIGN KEY REFERENCES My_Project.SalesPerson_2(BusinessEntityID) NULL,
[TerritoryID] INT FOREIGN KEY REFERENCES My_Project.SalesTerritory_2(TerritoryID) NULL,
[BillToAddressID] INT FOREIGN KEY REFERENCES My_Project.Address_2(AddressID) NOT NULL,
[ShipToAddressID] INT FOREIGN KEY REFERENCES My_Project.Address_2(AddressID) NOT NULL,
[ShipMethodID]INT FOREIGN KEY REFERENCES My_Project.ShipMethod_2(ShipMethodID) NOT NULL,
[CreditCardID] INT FOREIGN KEY REFERENCES My_Project.CreditCard_2(CreditCardID) NULL,
[CreditCardApprovalCode] NVARCHAR(15) NULL,
[CurrencyRateID] INT FOREIGN KEY REFERENCES My_Project.CurrencyRate_2(CurrencyRateID) NULL,
[SubTotal] INT NOT NULL,
[TaxAmt] INT NOT NULL,
[Freight] INT NOT NULL,
[TotalDue] INT NOT NULL,
[Comment] NVARCHAR(128) NULL,
[rowguid] UNIQUEIDENTIFIER NOT NULL,
[ModifiedDate] DATETIME NOT NULL
);

--DROP TABLE My_Project.SalesOrderHeader_2;

--SELECT *
--FROM My_Project.SalesOrderHeader_2;

INSERT INTO My_Project.SalesOrderHeader_2
SELECT *
FROM Sales.SalesOrderHeader;

--SELECT * 
--FROM Sales.SalesOrderHeader;

------------------------------------------------------------------------------

CREATE TABLE My_Project.Address_2 (
AddressID INT PRIMARY KEY NOT NULL,
AdressLine1 NVARCHAR(60) NOT NULL,
AdressLine2 NVARCHAR(60) NULL,
City NVARCHAR(30) NOT NULL,
StateProvinceID INT FOREIGN KEY REFERENCES Person.StateProvince(stateprovinceID) NOT NULL,
PostalCode NVARCHAR(15) NOT NULL,
SpatialLocation GEOGRAPHY NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.Address_2;

--SELECT * 
--FROM My_Project.Address_2;

INSERT INTO My_Project.Address_2
SELECT *
FROM Person.Address;

--SELECT *
--FROM Person.Address;

------------------------------------------------------------------------------

CREATE TABLE My_project.ShipMethod_2 (
ShipMethodID INT PRIMARY KEY NOT NULL,
Name NVARCHAR(50) NOT NULL,
ShipBase INT NOT NULL,
ShipRate INT NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.ShipMethod_2;

--SELECT *
--FROM My_Project.ShipMethod_2;

INSERT INTO My_Project.ShipMethod_2
SELECT *
FROM Purchasing.ShipMethod;

--SELECT *
--FROM Purchasing.ShipMethod;

------------------------------------------------------------------------------

CREATE TABLE My_Project.CurrencyRate_2 (
CurrencyRateID INT PRIMARY KEY NOT NULL,
CurrencyRateDate DATETIME NOT NULL,
FromCurrencyCode NCHAR(3) FOREIGN KEY REFERENCES Sales.Currency(CurrencyCode) NOT NULL,
ToCurrencyCode NCHAR(3) FOREIGN KEY REFERENCES Sales.Currency(CurrencyCode) NOT NULL,
AverageRate INT NOT NULL,
EndOfDayRate INT NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.CurrencyRate_2;

--SELECT *
--FROM My_Project.CurrencyRate_2;

INSERT INTO My_Project.CurrencyRate_2
SELECT *
FROM Sales.CurrencyRate;

--SELECT *
--FROM Sales.CurrencyRate;

------------------------------------------------------------------------------

CREATE TABLE My_Project.SpecialOfferProduct_2 (
SpecialOfferID INT PRIMARY KEY (SpecialOfferID, ProductID) FOREIGN KEY REFERENCES Sales.SpecialOffer(SpecialOfferID) NOT NULL,
ProductID INT FOREIGN KEY REFERENCES Production.Product(ProductID) NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.SpecialOfferProduct_2;

--SELECT *
--FROM My_Project.SpecialOfferProduct_2;

INSERT INTO My_Project.SpecialOfferProduct_2
SELECT *
FROM Sales.SpecialOfferProduct;

--SELECT *
--FROM Sales.SpecialOfferProduct;

------------------------------------------------------------------------------

CREATE TABLE My_Project.CreditCard_2 (
CreditCardID INT PRIMARY KEY NOT NULL,
CardType NVARCHAR(50) NOT NULL,
CardNumber NVARCHAR(25) NOT NULL,
ExpMonth INT NOT NULL,
ExpYear INT NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.CreditCard_2;

--SELECT *
FROM My_Project.CreditCard_2;

INSERT INTO My_Project.CreditCard_2
SELECT *
FROM Sales.CreditCard;

--SELECT *
FROM Sales.CreditCard;

------------------------------------------------------------------------------

CREATE TABLE My_Project.SalesPerson_2 (
BusinessEntityID INT PRIMARY KEY FOREIGN KEY REFERENCES HumanResources.Employee(BusinessEntityID) NOT NULL,
TerritoryID INT FOREIGN KEY REFERENCES My_Project.SalesTerritory_2(TerritoryID) NULL,
SalesQuota INT NULL,
Bonus INT NOT NULL,
CommissionPct INT NOT NULL,
SalesYTD INT NOT NULL,
SalesLastYear INT NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.SalesPerson_2;

--SELECT *
--FROM My_Project.SalesPerson_2;

INSERT INTO My_Project.SalesPerson_2
SELECT *
FROM Sales.SalesPerson;

--SELECT * 
--FROM Sales.SalesPerson;

------------------------------------------------------------------------------

CREATE TABLE My_Project.SalesTerritory_2 (
TerritoryID INT PRIMARY KEY NOT NULL,
Name NVARCHAR(50) NOT NULL,
CountryRegionCode NVARCHAR(3) FOREIGN KEY REFERENCES Person.CountryRegion(CountryRegionCode) NOT NULL,
[Group] NVARCHAR(50) NOT NULL,
SalesYTD INT NOT NULL,
SalesLastYear INT NOT NULL,
CostYTD INT NOT NULL,
CostLastYear INT NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.SalesTerritory_2;

--SELECT *
--FROM My_Project.SalesTerritory_2;

INSERT INTO My_Project.SalesTerritory_2
SELECT *
FROM Sales.SalesTerritory;

--SELECT *
--FROM Sales.SalesTerritory;

------------------------------------------------------------------------------

CREATE TABLE My_project.Customer_2 (
CustomerID INT PRIMARY KEY NOT NULL,
PersonID INT FOREIGN KEY REFERENCES Person.Person(BusinessEntityID) NULL,
StoreID INT FOREIGN KEY REFERENCES Sales.Store(BusinessEntityID) NULL,
TerritoryID INT FOREIGN KEY REFERENCES My_Project.SalesTerritory_2(TerritoryID) NULL,
AccountNumber NVARCHAR(10) NOT NULL,
rowguid UNIQUEIDENTIFIER NOT NULL,
ModifiedDate DATETIME NOT NULL
);

--DROP TABLE My_Project.Customer_2;

INSERT INTO My_Project.Customer_2
SELECT *
FROM Sales.Customer;

--SELECT *
--FROM My_Project.Customer_2;

--SELECT *
--FROM Sales.Customer;
