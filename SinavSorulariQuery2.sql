--Soru 8:
CREATE TRIGGER KayitLogTrigger
ON Kayit
AFTER INSERT
AS
BEGIN
    INSERT INTO Kayit_Log (kayit_id, ogr_id, tarih)
    SELECT 
        i.kayit_id,
        i.ogr_id,
        GETDATE()     -- otomatik tarih
    FROM inserted i;
END;

--Soru 9 :
CREATE FUNCTION dbo.OrtalamaYilSonuNotu(@ogr_id INT)
RETURNS FLOAT
AS
BEGIN
    DECLARE @ortalama FLOAT;

    SELECT @ortalama = AVG(vize * 0.4 + final * 0.6)
    FROM Kayit
    WHERE ogr_id = @ogr_id;

    RETURN @ortalama;
END;

SELECT dbo.OrtalamaYilSonuNotu(101) AS OrtalamaYilSonuNotu;

--Soru 10 :
CREATE PROCEDURE OgrencileriListeleByBolum
    @bolum VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT ogr_id, ad, soyad, bolum, giris_yili
    FROM Ogrenci
    WHERE bolum = @bolum;
END;

EXEC OgrencileriListeleByBolum @bolum = 'Bilgisayar Mühendisliði';

--Soru 11
ALTER TABLE Kayit
ADD CONSTRAINT fk_ders
FOREIGN KEY (ders_id) REFERENCES Ders(ders_id)
ON DELETE CASCADE;

-- Örnek: ders_id = 10 olan dersi sil
DELETE FROM Ders
WHERE ders_id = 10;

-- Bu iþlem sonrasý:
-- Kayit tablosunda ders_id = 10 olan tüm kayýtlar otomatik silinir

--SORU 13:
SELECT COUNT(DISTINCT bolum) AS FarkliBolumSayisi
FROM Ogrenci;

--SORU 14 :
SELECT TOP 3
    O.ogr_id,
    O.ad,
    O.soyad,
    AVG(K.vize * 0.4 + K.final * 0.6) AS ortalama
FROM Ogrenci O
JOIN Kayit K ON O.ogr_id = K.ogr_id
GROUP BY O.ogr_id, O.ad, O.soyad
ORDER BY ortalama DESC;


-- SORU 15 :
SELECT 
    O.ogr_id,
    O.ad,
    O.soyad,
    (K.vize * 0.4 + K.final * 0.6) AS yil_sonu_notu,

    CASE 
        WHEN (K.vize * 0.4 + K.final * 0.6) >= 90 THEN 'A'
        WHEN (K.vize * 0.4 + K.final * 0.6) >= 80 THEN 'B'
        WHEN (K.vize * 0.4 + K.final * 0.6) >= 70 THEN 'C'
        ELSE 'D'
    END AS harf_notu

FROM Ogrenci O
JOIN Kayit K ON O.ogr_id = K.ogr_id;



