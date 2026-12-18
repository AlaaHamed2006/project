
create database sales
use sales

select * 
from customers


select count(distinct CustomerID) as Total_Customers
from Customers


select Gender,count(CustomerID) as Customers_Count
from Customers
group by Gender


select avg(year(getdate()) - year(birthdate)) as Avg_Customer_Age
from Customers


select City,count(CustomerID) as Customers_Count
from Customers
group by City
order by Customers_Count desc


select top 1 month(JoinDate) as Join_Month,count(CustomerID) as Customers_Count
from Customers
group by month(JoinDate)
order by Customers_Count desc


select year(JoinDate) as Join_Year,month(JoinDate) as Join_Month,count(distinct CustomerID) as New_Customers
from Customers
group by year(JoinDate), month(JoinDate)
order by Join_Year, Join_Month
-------------------------------------------------------------------------------------------------------------------

select StoreName,City,Region
from Stores
order by Region

------------------------------------------------------------------------------------------------------------------- 

select count(distinct ProductID) as Total_Products
from Product



select Category,count(distinct ProductID) as Products_Count
from Product
group by Category
order by Products_Count desc


select top 1  Category,count(distinct ProductID) as Products_Count
from Product
group by Category
order by Products_Count desc



select SubCategory,count(distinct ProductID) as Products_Count
from Product
group by SubCategory
order by Products_Count desc



select p.ProductID,p.ProductName,round(avg(p.UnitPrice * (1 - t.Discount)), 2) as Avg_Selling_Price
from Product p
join Transactions t 
on p.ProductID = t.ProductID
group by p.ProductID, p.ProductName
order by Avg_Selling_Price desc



select ProductID,ProductName,round(avg(CostPrice), 2) as Avg_Cost_Price
from Product
group by ProductID,ProductName
order by Avg_Cost_Price desc



select * from (
select top 1 'Highest Price' as x,ProductID,ProductName,Category,UnitPrice as Value
from Product
order by UnitPrice desc) as MaxPrice
union all
select * from (
select top 1 'Highest Cost' as x,ProductID,ProductName,Category,CostPrice as Value
from Product
order by CostPrice desc) as MaxCost



select * from (
select top 1'Lowest Price' as x,ProductID,ProductName,Category,UnitPrice as Value
from Product
order by UnitPrice asc) as MinPrice
union all
select * from (
select top 1 'Lowest Cost' as x,ProductID,ProductName,Category,CostPrice as Value
from Product
order by CostPrice asc) as MinCost




select ProductID,ProductName,Category,UnitPrice,CostPrice,(UnitPrice - CostPrice) as Profit
from Product
order by Profit desc



select top 1 Category,sum(UnitPrice - CostPrice) as Total_Profit
from Product
group by Category
order by Total_Profit desc
------------------------------------------------------------------------------------------------------------------

select round(avg(Discount), 4) as Avg_Discount
from Transactions



select count(distinct TransactionID) as Total_Transactions
from Transactions




select year([Date]) as Year,month([Date]) as Month_Number,datename(month, [Date]) as Month_Name,
count(distinct TransactionID) as Total_Transactions
from Transactions
group by year([Date]), month([Date]), datename(month, [Date])
order by year, Month_Number


 
select top 1 month([Date]) as Month_Number,datename(month, [Date]) as Month_Name,
count(distinct TransactionID) as Total_Transactions
from Transactions
group by month([Date]), datename(month, [Date])
order by Total_Transactions desc




select top 1 CustomerID,count(distinct TransactionID) as Total_Transactions
from Transactions
group by CustomerID
order by Total_Transactions desc




select sum(Quantity) as Total_Quantity_Sold
from Transactions





select top 1 T.ProductID,P.ProductName,SUM(T.Quantity) AS Total_Quantity_Sold
from Transactions T
inner join Product P 
on T.ProductID = P.ProductID
group by T.ProductID, P.ProductName
order by Total_Quantity_Sold desc




select top 1 T.StoreID,ROUND(SUM(T.Quantity * P.UnitPrice * (1 - T.Discount)), 2) as Total_Revenue
from Transactions T
inner join Product P 
on T.ProductID = P.ProductID
group by T.StoreID
order by Total_Revenue desc





select top 1 S.Region,round(sum(T.Quantity * P.UnitPrice * (1 - T.Discount)), 2) as Total_Revenue
from Transactions T
inner join Product P 
on T.ProductID = P.ProductID
inner join Stores S 
on T.StoreID = S.StoreID
group by S.Region
order by Total_Revenue desc





select 
round(sum(T.Quantity * P.UnitPrice * (1 - T.Discount)), 2) as Total_Revenue,
round(sum(T.Quantity * ((P.UnitPrice * (1 - T.Discount)) - P.CostPrice)), 2) as Total_Profit
from Transactions T
inner join Product P 
on T.ProductID = P.ProductID




 
select top 10   T.CustomerID,
count(DISTINCT T.TransactionID) as Total_Transactions,
sum(T.Quantity) as Total_Quantity,
round(sum(T.Quantity * P.UnitPrice * (1 - T.Discount)), 2) as Total_Spent
from Transactions T
inner join Product P 
on T.ProductID = P.ProductID
group by T.CustomerID
order by Total_Spent desc



























