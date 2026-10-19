--Soru 1:
SELECT o.ad,o.soyad,d.ders_ad,(k.vize*0.4 + k.final*0.6) as Yil_sonu_notu
from Ogrenci o
join Kayit k 
on k.ogr_id = o.ogr_id
join Ders d
on d.ders_id = k.ders_id
--Soru 2:
SELECT O.ad,O.soyad,SUM(D.kredi) AS toplam_kredi FROM Ogrenci O
JOIN 
    Kayit K ON O.ogr_id = K.ogr_id
JOIN 
    Ders D ON K.ders_id = D.ders_id
GROUP BY 
    O.ogr_id, O.ad, O.soyad
HAVING 
    SUM(D.kredi) > 15;
--Soru 3:
SELECT ad, soyad
FROM Ogrenci
WHERE ogr_id = (
    SELECT TOP 1 ogr_id
    FROM Kayit
    GROUP BY ogr_id
    ORDER BY COUNT(ders_id) DESC
);

--Soru 4 :
select ad,soyad,bolum from Ogrenci Where bolum = 'Bilgisayar Mühendisliði'
union 
select ad,soyad,bolum from Ogrenci Where bolum = 'Yazýlým Mühendisliði';

--Soru 5:
SELECT 
    O.ad,
    O.soyad,
    (K.vize * 0.4 + K.final * 0.6) AS ortalama,
    RANK() OVER (ORDER BY (K.vize * 0.4 + K.final * 0.6) DESC) AS sira
FROM 
    Ogrenci O
JOIN 
    Kayit K ON O.ogr_id = K.ogr_id;

--Soru 6:
create view OgrenciNotGorunum
as
select o.ogr_id,o.ad,o.soyad,d.ders_ad,(K.vize * 0.4 + K.final * 0.6) as Yýl_Sonu_Notu
from Ogrenci o
JOIN 
    Kayit K ON O.ogr_id = K.ogr_id
JOIN 
    Ders D ON K.ders_id = D.ders_id;

select * from OgrenciNotGorunum

--Soru 7:
CREATE TRIGGER FinalOnurTrigger
ON Kayit
AFTER UPDATE
AS
BEGIN
    UPDATE O
    SET O.bolum = 'Onur Öðrencisi'
    FROM Ogrenci O
    INNER JOIN inserted i ON O.ogr_id = i.ogr_id
    WHERE i.final > 80;
END;

UPDATE Kayit
SET final = 90
WHERE kayit_id = 1;

SELECT * FROM Ogrenci;



