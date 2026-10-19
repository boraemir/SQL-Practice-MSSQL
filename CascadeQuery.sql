create table Ogrenciler(
	OgrenciID int primary key,
	Ad varchar(50) not null,
	Soyad varchar(50) not null,
);

create table Kayitlar (
	KayitID int primary key,
	OgrenciID int not null,
	Ders varchar(50) not null,
	constraint FK_Kayitlar_Ogrenciler 
		foreign key (OgrenciID) references Ogrenciler(OgrenciID)
		on delete cascade --> buraya yazdýk
);

insert into Ogrenciler (OgrenciID,Ad,Soyad)
values (1,'Ali','Can'),
	   (2,'Ayþe','Yýlmaz');

insert into Kayitlar (KayitID,OgrenciID,Ders) 
values (101,1,'Matematik'),
	   (102,1,'Fizik'),
	   (103,2,'Kimya');

--delete from Ogrenciler where OgrenciID = 1	
-- Foreign key olduðu için ana tabloyu silemeyiz o yüzden hata verir, teker teker silmek gerekir

--ON DELETE CASCADE YAPARAK TEKER TEKER SÝLMEMÝZE GEREK YOKTUR
delete from Ogrenciler where OgrenciID = 1
-- Bu kod çalýþtý,Öðrenci ID'si 1 olanlarý sildi