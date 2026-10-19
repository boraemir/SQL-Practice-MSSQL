DECLARE @Sayac int = 1;

--1 ile 20 arasýndaki sayýlardan sadece 3 ile bölünebilenleri ekrana yazdýrdýk
while @Sayac <= 20
begin
	if @Sayac % 3 = 0
	begin
	print 'Sayý : ' + cast(@Sayac as nvarchar)
	end
	set @Sayac = @Sayac + 1;
end
print 'Döngüden çýkýldý'
print 'Sayac son deðer : ' + cast(@Sayac as nvarchar);
