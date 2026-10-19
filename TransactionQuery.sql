 use TransactionExamplesDB
--TRANSACTION
begin transaction;

begin try
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (1,'Ahmet','Yýlmaz','11-A');
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (2,'Ayse','Demir','11-B');
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (3,'Asel','Caglar','11-A');
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (4,'Ali','Kaya','11-C');

	--Kayýtlarda hata yoksa,iþlemi onaylayalým
	commit;
end try
begin catch
	--Hata durumunda iþlemi geri alalým
	rollback;
end catch;

select * from Ogrenciler

--Bu bir farklýsý bunda sadece try catch yok
--Burda sadece hatayý yakalamayýz
begin transaction
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (5,'Sezin','Yýlmaz','11-A');
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (6,'Burak','Demir','11-B');
commit transaction

--ErrorLog tablosu oluþturduk
create table ErrorLog(
	ErrorID int primary key identity(1,1),
	ErrorDate datetime,
	ErrorMessage nvarchar(max) 
);

begin transaction;

begin try
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values ('X','Kaan','Yýlmaz','11-A');
	insert into Ogrenciler (OgrenciID,Ad,Soyad,Sinif) values (8,'Ece','Demir','11-B');

	--Kayýtlarda hata yoksa,iþlemi onaylayalým
	commit;
end try
begin catch
	--Hata durumunda iþlemi geri alalým
	rollback;

	--Hata bilgilerini log tablosuna kaydedelim
	insert into ErrorLog (ErrorDate,ErrorMessage) values (GETDATE(),ERROR_MESSAGE());
end catch;

SELECT * FROM ErrorLog

	


