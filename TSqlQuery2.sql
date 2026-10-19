CREATE TABLE KitapStok(
KitapID int,
StokAdedi int,
Sehir nvarchar(50),
constraint FK_Kitap foreign key (KitapID) references Kitaplar(KitapID)
);

insert into KitapStok (KitapID,StokAdedi,Sehir)
values (1,50,'Ankara'),
       (2,30,'Ýzmir'),
       (3,20,'Ýstanbul'),
       (1,40,'Ýstanbul');

DECLARE @KitapID int = 1;
DECLARE @ToplamStok int;

--Toplam Stok Miktarýný hesaplama
select @ToplamStok = SUM(StokAdedi) from KitapStok WHERE KitapID = @KitapID;
print @ToplamStok

if @ToplamStok < 80
    print 'Stok Yetersiz'
else
    print 'Stok yeterli'

----------------------------
if @ToplamStok < 80
begin --- Fazla ifade yazýcaksak bu sekilde yaziyoruz
    print 'Stok Durumu : '
    print '--------------'
    print 'Stok Yetersiz' + ' Stok Adedi : ' +cast(@ToplamStok as nvarchar);
end
else
begin
    print 'Stok Durumu : '
    print '--------------'
    print 'Stok Yeterli' + ' Stok Adedi : ' +cast(@ToplamStok as nvarchar);
end

--CASE WHEN-THEN KULLANIMI
select KitapID,Sehir,StokAdedi,
case
	when StokAdedi <= 20 then 'Stok kritik seviyede!'
	when StokAdedi >= 50 then 'Stok yüksek seviyede!'
	when StokAdedi between 21 and 29 then 'Stok az seviyede'
	else 'Standart stok durumu..'
end as 'Stok Durumu'
FROM KitapStok;
    



