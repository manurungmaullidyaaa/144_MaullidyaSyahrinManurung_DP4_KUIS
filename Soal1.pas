program KonversiDetik;
uses crt;

var
  totalDetik, jam, menit, detik, sisa: longint;

begin
  clrscr;
  write('Masukkan jumlah detik: ');
  readln(totalDetik);

  jam := totalDetik div 3600;
  sisa := totalDetik mod 3600;
  menit := sisa div 60;
    detik := sisa mod 60;

    writeln(totalDetik, ' detik = ', jam, ' jam ', menit, ' menit ', detik, ' detik');
    readln;
end.
