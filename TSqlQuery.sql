create database TSqlExampleDB

--Deðiþken oluþturma ve deðer atama
--Kalýcý olarak atamaz sadece queryde calýsýr
DECLARE @KitapAdi nvarchar(50);
DECLARE @Yazar nvarchar(50);
DECLARE @KitapID int;

set @KitapAdi = 'Sefiller';
set @Yazar = 'Victor Hugo';
set @KitapID = 101;

--Ekrana yazdýrma
print 'Book Name : ' +@KitapAdi
print 'Author : ' + @Yazar
--Bir metinle sayiyi ayni cumlede kabul etmiyor 
--print 'Book ID : ' +@KitapID
--O yüzden bunu yapýyoruz
print 'Book ID : ' + cast(@KitapID as nvarchar)


--CREATE TABLE Kitaplar(
--KitapID int primary key identity(1,1),
--KitapAdi nvarchar(50),
--Yazar nvarchar(50),
--);
--ctrl+k ctrl+c --> yaptýðýmýzda yorum satýrýna alýr
--ctrl+k ctrl+u --> iþlemi geri alýr

--Örnek veri ekliyoruz
insert into Kitaplar (KitapAdi,Yazar)
values ('Sefiller','Victor Hugo'),
       ('Suç ve Ceza','Dostoyevski'),
	   ('1984','George Orwell');

SELECT * FROM Kitaplar

--Deðiþken tanýmlama ve basit bir sorgu
DECLARE @ArananKitap nvarchar(50);
set @ArananKitap = '1984';

select * from Kitaplar Where KitapAdi = @ArananKitap