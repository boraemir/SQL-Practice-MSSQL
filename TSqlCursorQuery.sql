DECLARE @KitapID int;
DECLARE @StokAdedi int;
DECLARE @Sehir nvarchar(50);

-- Cursor tanýmlama ve baþlatma
declare KitapCursor cursor for select KitapID,StokAdedi,Sehir from KitapStok;

-- Cursor'ý aç 
open KitapCursor;

-- Cursor'ý ilk kayda konumlandýr ve ilk kayýttaki verileri getirir
 fetch next from KitapCursor into @KitapID,@StokAdedi,@Sehir;

 -- while döngüsü : Cursor kullanarak tüm kayýtlar iþlenecek
 while @@FETCH_STATUS = 0
 begin
	update KitapStok set StokAdedi = StokAdedi + 1 where KitapID = @KitapID and Sehir = @Sehir;
	--KitapID unique(benzersiz) bir deðer olmadýðý için ekstra olarak sehiri de yazdýk

	--Cursor bir sonraki kayda ilerler ve @KitapID,@StokAdedi,@Sehir deðiþkenlerinin içeriðini deðiþtirir
	fetch next from KitapCursor into @KitapID,@StokAdedi,@Sehir;
end

-- Cursor'ý kapat
close KitapCursor;
deallocate KitapCursor;

SELECT * FROM KitapStok