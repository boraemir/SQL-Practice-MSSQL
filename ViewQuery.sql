--VIEW (SANAL TABLO)
--SORGULAMADA KOLAYLIK SAGLAMASI ICIN YAPILIR
--VIEW OLUSTURMA
create view Ogrenciview1
as
select * from Ogrenci

--SORGULAMA
select * from Ogrenciview1

--VIEW GUNCELLESTIRME
alter view Ogrenciview1
as
select * from Ogrenci WHERE ErkekMi = 1

create view Ogrenciview2
as
SELECT OgrenciNo,Ad,Soyad,ErkekMi,DogumTarihi from Ogrenci

select * from Ogrenciview2

--Sistem üzerinden olusturup sorguladýk
SELECT * FROM Ogrenciview3
