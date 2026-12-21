create table PremiumProducts(
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(40) NOT NULL,
    UnitPrice DECIMAL(10,2),
    UnitsInStock INT, 
    CategoryID INT
);

insert into PremiumProducts
select ProductID, ProductName, UnitPrice, UnitsInStock, CategoryID
from Product
where unitprice > 50