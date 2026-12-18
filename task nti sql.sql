select * from ChannelDim
select * from CustomerDim
select * from [Fact Sales]
select * from ProductDim
select * from SalesmanDim
select * from TimeDim


select t.CalendarYear, t.CalendarQuarter,sum(f.[Qty Total price]) as TotalSales
from [Fact Sales] f
join TimeDim t on f.TimeID = t.TimeID
group by t.CalendarYear, t.CalendarQuarter
order by t.CalendarYear, t.CalendarQuarter




select p.ProductCategory,
sum(f.[Qty Total Price]) as TotalSales
from [Fact Sales] f
join ProductDim p on f.ProductID=p.ProductID
group by p.ProductCategory
order by TotalSales desc



select ch.ChannalID, ch.Country, ch.City,
sum(f.[Qty Total price]) as TotalSales
from [Fact Sales] f
join ChannelDim ch on f.ChannelID = ch.ChannalID
group by ch.ChannalID, ch.Country, ch.City
order by TotalSales desc




SELECT cu.CustomerID, cu.CustomerName,
count(*) as OrdersCount,
sum(f.[Qty Total price]) as TotalSales
from [Fact Sales] f
join CustomerDim cu on f.CustomerID = cu.CustomerID
group by cu.CustomerID, cu.CustomerName
order by TotalSales desc




select s.SalesmanID, s.SalesmanName,
count(*) as OrdersCount,
sum(f.[Qty Total price]) as TotalSales
from [Fact Sales] f
join SalesmanDim s on f.SalesmanID = s.SalesmanID
group by s.SalesmanID, s.SalesmanName
order by TotalSales desc




select p.ProductName,
sum(f.[Qty Total Price]) as TotalSales
from [Fact Sales] f
join ProductDim p on f.ProductID = p.ProductID
group by p.ProductName
order by TotalSales desc



select t.CalendarYear,t.CalendarQuarter,
count(*) as OrdersCount
from [Fact Sales] f
join TimeDim t on f.TimeID = t.TimeID
group by t.CalendarYear, t.CalendarQuarter
order by t.CalendarYear, t.CalendarQuarter