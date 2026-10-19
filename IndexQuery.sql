--Tabloya 100.000 kayýt ekledik 
declare @i int = 0
while @i<100000
begin
   insert Customer
	 select @i,'Yazýlým Teknolojileri' + cast(@i as varchar(10)),'Akademisi' + cast(@i as varchar(10))
   -- @i deðiþkeni 1 artýrýlýr, böylece döngü sonraki kaydý eklemek için ilerler.
   set @i = @i + 1

end
go

SELECT * FROM Customer Where CustomerID < 100

-- Burda cpuyu cok kullanýr ve kaydý bir týk geç getirir(Table Scan kullanýr)
-- Bu yüzden daha az cpu kullanmasý ve veriye daha hýzlý ulaþmasý için index kullanýlýr
SELECT * FROM Customer WHERE CustomerID = 89345

--Index olusturma
create clustered index CI_Example on Customer (CustomerID)

--set statistics io on --> istatikleri görüyoruz sonra off yapmak lazým
--set statistics time on
--Daha hýzlý buluyor
select * from Customer WHERE CustomerID = 88547 