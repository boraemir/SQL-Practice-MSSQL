select * from Ogrenci

-- Kitap tablosuna veri ekliyoruz
insert into Kitap (KitapAdi,KiralayanOgrenciID)
	values ('Starwars',2)

-- One to many Relation
-- Bir öðrenci birden fazla kitap kiralayabilir
select * from Kitap