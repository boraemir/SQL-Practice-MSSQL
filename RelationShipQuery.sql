--One to one (Bire-Bir Ýliþki)
create table Dolap(
DolapID int primary key identity(1000,1),
Lokasyon varchar(30) not null
);

create table Ogrenci (
OgrenciID int primary key identity(1,1),
OgrenciAdi nvarchar(30) not null,
OgrenciSoyadi nvarchar(30) not null,
DolapID int unique not null,
foreign key (DolapID) references Dolap(DolapID)
);

-- Veri Giriþi
insert into Dolap (Lokasyon) values ('D blok 1.kat')
select * from Dolap

-- 2 kiþiye ayný dolap verilmez hata verir.DolapID deðeri unique olduðu için
insert into Ogrenci (OgrenciAdi,OgrenciSoyadi,DolapID) 
	values ('Yaren','Kaya',1001)

select * from Ogrenci