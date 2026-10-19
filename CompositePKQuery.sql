
--Tablo Oluþturma kýsmý
Create Table Siparisler (
SiparisID int not null identity(1,1),
MusteriID int not null,
SiparisTarihi datetime not null,
primary key (SiparisID)
);

create table SiparisDetaylari (
SiparisID int not null,
UrunID int not null,
Miktar int not null,


--Composite Primary Key
primary key (SiparisID,UrunID),

--Foreign Key
CONSTRAINT FK_SiparisDetaylari_Siparisler
        FOREIGN KEY (SiparisID) REFERENCES Siparisler(SiparisID)
);

--Veri ekleme kýsmý
insert into Siparisler (MusteriID,SiparisTarihi) 
values
    (1001,'2025-01-10 14:30:00'),
    (1002,'2025-01-11 9:15:00'),
    (1003,'2025-01-12 20:45:00');

insert into SiparisDetaylari (SiparisID,UrunID,Miktar)
values 
    (4,101,5),
    (4,102,3);

insert into SiparisDetaylari (SiparisID,UrunID,Miktar)
values 
    (5,201,8),
    (5,202,5);


