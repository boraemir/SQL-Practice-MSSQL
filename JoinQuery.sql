use OgrenciBilgileriVT 
--Doðru olduðu halde hata alýyorsak use kalýbýný kullanýrýz
SELECT Ogrenci.OgrenciNo,Ogrenci.Ad,Ogrenci.Soyad,Ogrenci.KayitTarihi,OgrenciAdres.AdresDetay,OgrenciAdres.Sehir
		from Ogrenci,OgrenciAdres WHERE Ogrenci.OgrenciNo = OgrenciAdres.OgrenciNo
--inner join(kesiþim) --> üstteki sorguyla ayný görevi görür 
SELECT * FROM Ogrenci A
	inner join OgrenciAdres B
	on A.OgrenciNo = B.OgrenciNo
--Bi farklýsý(Ýstediðimiz kayýtlarý veriyor)
SELECT A.OgrenciNo,A.Ad,A.Soyad,A.KayitTarihi,B.AdresDetay,B.Sehir FROM Ogrenci A
	inner join OgrenciAdres B
	on A.OgrenciNo = B.OgrenciNo

SELECT A.OgrenciNo,A.Ad,A.Soyad,B.MiktarTL from Ogrenci A
		inner join KantinKayitlari B
		on A.OgrenciNo = B.OgrenciNo

SELECT A.OgrenciNo,A.Ad,A.Soyad,Sum(B.MiktarTL) as 'Harcama Miktarý' from Ogrenci A
		inner join KantinKayitlari B
		on A.OgrenciNo = B.OgrenciNo
		group by A.OgrenciNo,A.Ad,A.Soyad  -- inner joinde gruplandýrma yapýlýrken tüm veriler yazýlýr
		order by OgrenciNo 


--A TABLOSUNDAKI TÜM VERÝLERÝ VE KESÝÞÝMÝ ALIR B TABLOSUNDAKÝ EÞLEÞMEYEN VERÝYÝ ALMAZ!
--YANÝ 990 NUMARALI OGRENCÝNÝN VERÝSÝNÝ QUERYDE GÖSTERMEDÝ
SELECT A.OgrenciNo,A.Ad,A.Soyad,B.AdresDetay,B.Sehir from Ogrenci A
		left join OgrenciAdres B
		on A.OgrenciNo = B.OgrenciNo
--SADECE A TABLOSUNDAKÝ DEÐERLERÝ GETÝRÝR
SELECT A.OgrenciNo,A.Ad,A.Soyad,B.AdresDetay,B.Sehir from Ogrenci A
		left join OgrenciAdres B
		on A.OgrenciNo = B.OgrenciNo
		WHERE B.OgrenciNo is null 
--RIGHT JOIN
SELECT A.OgrenciNo,A.Ad,A.Soyad,B.AdresDetay,B.Sehir from Ogrenci A
		right join OgrenciAdres B
		on A.OgrenciNo = B.OgrenciNo

--FULL JOIN
SELECT A.OgrenciNo,A.Ad,A.Soyad,B.AdresDetay,B.Sehir from Ogrenci A
		full join OgrenciAdres B
		on A.OgrenciNo = B.OgrenciNo
