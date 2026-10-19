--Veri ekleme
insert into Ogrenci values (935,'Taha','Yýlmaz','3554262123','20200915',1,'2000-05-17',70,0,0)
-- Bu tarzda yaparsak tüm verileri girmemiz gerekir yoksa hata verir
-- Baska türlü kullanýmý insert into için
insert into Ogrenci (OgrenciNo,Ad,Soyad,TcKimlikNo,KayitTarihi,ErkekMi,DogumTarihi) values (980,'Damla','Acar','234431312','2021-08-20',0,'20000319')
-- Burda sýnav notlarýný girmedik tek tek ne giriceðimizi yazdýk

--Veri güncelleme
update Ogrenci set SinavNotu1 = 85 where Ad = 'Damla' and Soyad = 'Acar'
update Ogrenci set SinavNotu2 = 80 where ErkekMi = 1
update Ogrenci set SinavNotu2 = 85,FinalNotu = 87 where OgrenciNo > 900 and ErkekMi = 0

--Veri Silme
DELETE FROM Ogrenci Where OgrenciNo = 900

--Sýralama(Küçükten Büyüðe OgrenciNo'ya göre)
SELECT * FROM Ogrenci order by OgrenciNo
--Yukarýdakiyle ayný
SELECT * FROM Ogrenci order by OgrenciNo asc
--Büyükten küçüðe doðru sýralama
SELECT * FROM Ogrenci order by OgrenciNo desc
--Kýzlarý baþa aldýk ve adýna göre sýraladýk(Erkekler de ayný þekilde adýna göre sýralandý)
SELECT * FROM Ogrenci order by ErkekMi,Ad
-- Tam tersi
SELECT * FROM Ogrenci order by ErkekMi desc,Ad desc

--AS KULLANIMI
-- 1)Sütunlarýn ismini deðiþtirmek
SELECT OgrenciNo,Ad,Soyad,SinavNotu1 as Midterm1,SinavNotu2 as Midterm2,FinalNotu FROM Ogrenci
--2)Isimlendirme yapmak --> Bu veri tabloya eklenmez sadece queryde yani sorguda gözükür
SELECT OgrenciNo,Ad,Soyad,SinavNotu1,SinavNotu2,FinalNotu, 
		(SinavNotu1+SinavNotu2+FinalNotu)/3 as Ortalama FROM Ogrenci

--BETWEEN --> ÖðrenciNo'su 400 ile 800 arasýndaki öðrencileri getir
SELECT * FROM Ogrenci WHERE OgrenciNo between 400 and 800
SELECT * FROM Ogrenci WHERE DogumTarihi between '1999-01-01' and '1999-12-31'

--COUNT(sayým)
SELECT count(*) from Ogrenci
--Tabloda kaç tane öðrenci kayýtlý onu öðrendik
--Koþullu sayým
SELECT count(*) from Ogrenci WHERE ErkekMi = 0

--sum
SELECT sum(FinalNotu) from Ogrenci

--max 
SELECT max(SinavNotu2) from Ogrenci

--avg
SELECT avg(FinalNotu) from Ogrenci

--Sum ve count'u kullanarak average(avg yani ortalamasýný) aldýk
SELECT sum(FinalNotu)/count(FinalNotu) from Ogrenci

--GROUP BY
SELECT ErkekMi,count(*) as 'Ogrenci Sayisi' from Ogrenci group by ErkekMi
--Cinsiyete göre grup ayrýmý yaptý ve sayýsýný söyledi
SELECT ErkekMi,count(*) as 'Ogrenci Sayisi',
		avg(SinavNotu1) as 'SinavNotu1 ORT',
		avg(SinavNotu2) as 'SinavNotu2 ORT',
		avg(FinalNotu) as 'FinalNotu ORT',
		min(SinavNotu2) as 'En düþük Sýnav Notu' from Ogrenci group by ErkekMi