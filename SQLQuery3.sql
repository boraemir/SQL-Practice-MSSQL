--ALT SORGU
--BÜYÜK VERÝLERDE VERÝTABANINI YORMAMAK ÝÇÝN JOÝN YERÝNE ALT SORGU KULLANILIR
SELECT * FROM Ogrenci WHERE OgrenciNo in (SELECT OgrenciNo FROM OgrenciAdres WHERE Sehir = 35)

SELECT * FROM Ogrenci WHERE OgrenciNo in (SELECT OgrenciNo FROM KantinKayitlari WHERE MiktarTL >= 40)
--
CREATE TABLE BankKart(
OgrenciNo int PRIMARY KEY,
Bakiye int NOT NULL )

SELECT * FROM BankKart
--TRANSACTION(GUVENLI ISLEM)
--ORNEK OLARAK ELEKTRIKLER GIDERSE ISLEMLERI GERI ALIR
begin transaction 
	update BankKart set Bakiye = Bakiye - 50 WHERE OgrenciNo = 257
	update BankKart set Bakiye = Bakiye + 50 WHERE OgrenciNo = 389
commit transaction