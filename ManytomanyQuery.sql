-- Many to many relation
insert into Yazar (YazarAD) values ('Tolkien')
insert into Yazar (YazarAD) values ('George Lucas')

select * from Yazar

insert into BridgeTable (KitapID,YazarID) 
	values (2,100)
insert into BridgeTable (KitapID,YazarID) 
	values (3,100)
insert into BridgeTable (KitapID,YazarID) 
	values (1,101)

select * from BridgeTable
