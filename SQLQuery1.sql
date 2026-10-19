--Tablo Silme
DROP TABLE Ogrenci
--Tablo Ekleme
CREATE TABLE Ogrenci (
	OgrenciNo INT NOT NULL,
	Ad nvarchar(30) NOT NULL,
	Soyad nvarchar(30) NOT NULL,
	TcKimlikNo nvarchar(11) NOT NULL,
	KayitTarihi date NOT NULL,
	ErkekMi bit NOT NULL
	)
--Tablo Güncelleme
ALTER TABLE Ogrenci ADD DogumTarihi date
ALTER TABLE Ogrenci ALTER COLUMN DogumTarihi date NOT NULL
--Sorgulama
SELECT * FROM Ogrenci
SELECT Ad,Soyad FROM Ogrenci
--Koþullu Sorgulama
SELECT * FROM Ogrenci WHERE ErkekMi = 0
SELECT OgrenciNo,Ad,Soyad From Ogrenci Where Soyad = 'Korkmaz'
SELECT * FROM Ogrenci WHERE KayitTarihi >= '01.01.2021' -- Ay.Gun.Yil
SELECT * FROM Ogrenci WHERE KayitTarihi >= '20210315' -- Bu sekilde de kullanilir

SELECT * FROM Ogrenci WHERE OgrenciNo > 500 AND ErkekMi = 1
SELECT * FROM Ogrenci WHERE Soyad = 'Korkmaz' or Ad = 'Bora'
SELECT * FROM Ogrenci WHERE OgrenciNo in (421,786,821) and ErkekMi = 0

-- Ad'ý A harfi ile baþlayanlar
SELECT * FROM Ogrenci Where Ad like 'A%'
--TC'de 3 ve 4 yanyana olaný getir
SELECT * FROM Ogrenci WHERE TcKimlikNo like '%34%'

--DEFAULT DEGER ATAMA
ALTER TABLE Ogrenci ADD SinavNotu1 tinyint DEFAULT 0
ALTER TABLE Ogrenci ADD SinavNotu2 tinyint DEFAULT 0
ALTER TABLE Ogrenci ADD FinalNotu tinyint DEFAULT 0
SELECT * FROM Ogrenci
