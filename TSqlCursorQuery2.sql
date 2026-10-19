DECLARE @KitapID int;
DECLARE @StokAdedi int;
DECLARE @Sehir nvarchar(50);
DECLARE @KitapAdi nvarchar(50);

-- Cursor tanýmlama
DECLARE KitapCursor cursor for SELECT KitapID,StokAdedi,Sehir from KitapStok;

-- Cursor'ý aç
open KitapCursor;

-- Cursor'ý ilk kayda konumlandýr ve ilk kayýttaki verileri getirir
 fetch next from KitapCursor into @KitapID,@StokAdedi,@Sehir;

 -- while döngüsü : Cursor kullanarak tüm kayýtlar iþlenecek
 while @@FETCH_STATUS = 0  --> Kayýt olduðu sürece devam edecek
 begin
	--KitapAdi bilgisini kitaplar tablosundan alalým
	SELECT @KitapAdi = KitapAdi  from Kitaplar where KitapID = @KitapID

	-- KitapAdi belirli bir kritere uyuyorsa stok arttýrýlýr
	if @KitapAdi = 'Sefiller'
	begin
		update KitapStok set StokAdedi = StokAdedi + 10 where KitapID = @KitapID and Sehir = @Sehir;
		--KitapID unique(benzersiz) bir deðer olmadýðý için ekstra olarak sehiri de yazdýk
		print 'KitapID : ' + cast(@KitapID as nvarchar) + ' için stok arttýrýldý'
	end


	--Cursor bir sonraki kayda ilerler ve @StokAdedi deðiþkenin deðerini deðiþtirir
	fetch next from KitapCursor into @KitapID,@StokAdedi,@Sehir;
end

-- Cursor'ý kapat
close KitapCursor;
deallocate KitapCursor;

SELECT * FROM KitapStok

