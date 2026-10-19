 use OgrenciBilgileriVT
-- OgrenciLog Tablosundaki Islemler
insert into OgrenciLog (OgrenciSayisi,Tarih) values (120,GETDATE())
select * from OgrenciLog
insert into OgrenciLog (OgrenciSayisi,Tarih) values (121,GETDATE())
--IDENTITY OZELLIGINI KULLANDIK LOGID VERISINI KENDI GIRIYOR BIZIM GIRMEMIZE GEREK YOK
--AUTO INCREMENT

--Trigger Oluþturma
create trigger mytrigger1
on Ogrenci
after insert
as
begin
	insert into OgrenciLog 
	values ((select count(OgrenciNo) from Ogrenci),getdate())
end
--Biz ogrenci tablosuna ogrenci kaydettikten sonra ogrencilog tablosuna veri eklicek
insert into Ogrenci (OgrenciNo,Ad,Soyad,TcKimlikNo,KayitTarihi,ErkekMi,DogumTarihi)
 values (983,'Ali','Çalýþkan','432523135','20210505',1,'20000101')

 create trigger mytrigger2
 on Ogrenci
 after delete
 as
 begin
	insert into OgrenciLog 
	values ((select count(OgrenciNo) from Ogrenci),getdate())
 end

 delete from Ogrenci where OgrenciNo = 786
 select * from OgrenciLog

