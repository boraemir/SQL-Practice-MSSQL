--Veritabanýnda belirli iþlemleri önceden tanýmlayýp, tekrar tekrar güvenli ve hýzlý þekilde çalýþtýrmaktýr.(Stored Procedure)
--Procedure Olusturma
create procedure sehiregoreogrencilistesi(@il int)
 as
SELECT * From Ogrenci where OgrenciNo 
 in 
(select OgrenciNo from OgrenciAdres where Sehir = @il)

--Procedure Calýstýrma
exec sehiregoreogrencilistesi 35

create procedure adresegoreogrencilistesi(@detay nvarchar(20))
	as
 SELECT * FROM Ogrenci WHERE OgrenciNo
	in
 (SELECT OgrenciNo FROM OgrenciAdres WHERE AdresDetay like @detay)

 exec adresegoreogrencilistesi '%Papatya%' --> Bu tarz yazmamýz lazým 


 -- create procedure OrdersByDate   --> Bu tarzda da olabilir
 -- (
 -- @OrderBeginDate DATETIME,
 -- @OrderEndDate DATETIME,
 -- @ShipCity VARCHAR(30),
 -- )
 -- as
 -- BEGIN 
 -- SELECT * FROM OrderID,CustomerID,EmployeeID,OrderDate,ShippedDate,ShipAdress from Orders
 -- WHERE OrderDate BETWEEN @OrderBeginDate and	@OrderEndDate And ShipCity = @ShipCity
 -- END;
