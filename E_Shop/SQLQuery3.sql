CREATE DATABASE E_Shope; 
USE E_Shope; 
CREATE TABLE Product ( 
ProductId Bigint PRIMARY KEY, 
Description VARCHAR(255), 
Price DECIMAL(10,2), 
Name VARCHAR(100) 
FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
); 
CREATE TABLE Categories ( 
CategoryId Bigint PRIMARY KEY, 
Clothes varchar(50), 
ElectronicDevice varchar(50), 
EducationDevice varchar(50), 
Others varchar(50), 
ProductId INT,
FOREIGN KEY (ProductId) REFERENCES Product(ProductId)
); 
CREATE TABLE Customer ( 
Id bigint PRIMARY KEY, 
Name VARCHAR(100), 
PhoneNo VARCHAR(20), 
Email VARCHAR(100) 
); 
CREATE TABLE PhoneNo ( 
Id bigint PRIMARY KEY, 
PhoneNo VARCHAR(20) 
); 
CREATE TABLE Orders ( 
OrderId bigint PRIMARY KEY, 
OrderAmount DECIMAL(10,2), 
CustomerNo INT, 
OrderDate DATE, 
CustomerId INT, 
ProductId INT,
 FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
); 
CREATE TABLE Reviews ( 
ReviewId bigint PRIMARY KEY, 
Stars INT CHECK (Stars BETWEEN 1 AND 5), 
Comments TEXT, 
CustomerId INT, 
ProductId INT, 
 
); 
CREATE TABLE Invoice ( 
Id  bigint PRIMARY KEY, 
TotalAmount DECIMAL(10,2), 
ProductDetails TEXT, 
CustomerId INT, 
OrderId INT, 

); 
CREATE TABLE ShippingAddress ( 
AddressId bigint PRIMARY KEY, 
City VARCHAR(100), 
CustomerName VARCHAR(100), 
Country VARCHAR(100), 
StreetNo VARCHAR(50), 
CustomerAddress VARCHAR(255), 
OrderId INT, 

); 
CREATE TABLE PaymentInformation ( 
PaymentId  bigint PRIMARY KEY, 
CardNo VARCHAR(50), 
EndDate DATE, 
CvvNo VARCHAR(10), 
Cash VARCHAR(10), 
OrderId INT, 

); 
 

     