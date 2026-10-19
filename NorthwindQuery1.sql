select * from Orders

select * from Customers

--Alt sorgu
-- Almanyada oturan ve sipariþ verenleri listeledik
select * from Orders where CustomerID in (select CustomerID from Customers
											where Country = 'Germany')


select * from Orders where CustomerID in (select CustomerID from Customers
											where Country = 'Germany'
											or Country = 'UK')
							and OrderDate >= '1998-01-01'

--View olusturma
create view view_ulkeye_ve_tarihe_gore_siparisler
 as
select * from Orders where CustomerID in (select CustomerID from Customers
											where Country = 'Germany'
											or Country = 'UK')
							and OrderDate >= '1998-01-01'

--View sorgusu (Üsttekiyle ayný görev)
select * from view_ulkeye_ve_tarihe_gore_siparisler

--DATEDIFF
--Return the difference between two date values,in years,month etc. :
SELECT DATEDIFF (MONTH,'2017/08/25','2022/08/21') as DATEDIFF;

--Example for Employees Table
--Finding the ages of employees
select FirstName,
	   LastName,
	   TitleOfCourtesy,
	   DATEDIFF(year,BirthDate,GETDATE()) AS 'AGE'
from Employees

--Example 2
select FirstName,
	   LastName,
	   TitleOfCourtesy,
	   DATEDIFF(year,BirthDate,GETDATE()) AS 'AGE',
	   DATEDIFF(year,HireDate,GETDATE()) AS 'Experience'
from Employees
