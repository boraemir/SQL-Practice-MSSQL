drop table Kayitlar
drop table Ogrenciler
-- Önceki oluþturduðumuz tablolarý siliyoruz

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
		on delete cascade
		on update cascade
		-- Ýkisi birlikte olsun istedik
);

--Ayþenin 2 tabloda da verileri deðiþti (on update cascade sayesinde)
update Ogrenciler set OgrenciID = 5 where OgrenciID = 2