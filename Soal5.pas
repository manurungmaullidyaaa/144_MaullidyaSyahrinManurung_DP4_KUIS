program NilaiMahasiswa;
uses crt;

const
    MAX = 10;

var
    nama: array[1..MAX] of string;
    nilai_akhir: array[1..MAX] of real;
    N, i: integer;
    nim : integer;
    uts, uas : real;
    total, rata, tertinggi, terendah: real;

function hitungNilaiAkhir(uts, uas : real): real;
begin
  hitungNilaiAkhir := (uts * 0.4) + (uas * 0.6)
end;

function tentukanGrade(nilai: real): char;
begin
    if nilai >= 80-100 then
    tentukanGrade := 'A'
    else if nilai >= 71-79 then
    tentukanGrade := 'B'
    else if nilai >= 51-70 then
    tentukanGrade := 'C'
    else if nilai >= 31-50 then
    tentukanGrade := 'D'
    else
    tentukanGrade := 'E';
end;

function inputNilai(pesan: string): real;
var
    nilai: real;
begin
    repeat
    write(pesan);
    readln(nilai);
    if (nilai < 0) or (nilai > 100) then
        writeln('Nilai harus 0 sampai 100! Silakan input ulang.');
    until (nilai >= 0) and (nilai <= 100);
    inputNilai := nilai;
end;

begin
    clrscr;

    repeat
    write('Masukkan jumlah mahasiswa (maks. 10): ');
    readln(N);
    if (N < 1) or (N > 10) then
        writeln('Jumlah harus 1 sampai 10!');
    until (N >= 1) and (N <= 10);

    for i := 1 to N do
    begin
    writeln;
    writeln('Mahasiswa ke-', i);
    write('Nama: ');
    readln(nama[i]);
    write('Nim: ');
    readln;

    uts := inputNilai('Nilai UTS: ');
    uas := inputNilai('Nilai UAS: ');

    nilai_akhir[i] := hitungNilaiAkhir(uts, uas);
    end;

    writeln;
    writeln(' HASIL NILAI MAHASISWA ');
    for i := 1 to N do
    begin
    writeln(nama[i], nilai_akhir[i]:0:2,
            tentukanGrade(nilai_akhir[i]));
    end;

    total := 0;
    tertinggi := nilai_akhir[1];

    for i := 1 to N do
    begin
    total := total + nilai_akhir[i];
    if nilai_akhir[i] > tertinggi then
        tertinggi := nilai_akhir[i];
    end;

    rata := total / N;

    writeln;
    writeln('Nilai Akhir Tertinggi: ', tertinggi:0:2);
    readln;
end.