import 'package:flutter_test/flutter_test.dart';
import 'package:kasirku_mini_praktikum/models/models.dart';

void main() {
  test('Polimorfisme hitungPajak berbeda antara makanan dan minuman', () {
    final Produk makanan = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10);
    final Produk minuman = ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20);

    expect(makanan.hitungPajak(), 1500);
    expect(minuman.hitungPajak(), 300);
  });

  test('Checkout keranjang kosong melempar KeranjangKosongException', () {
    final keranjang = Keranjang();

    expect(() => keranjang.checkout(), throwsA(isA<KeranjangKosongException>()));
  });

  test('Checkout melebihi stok melempar StokTidakCukupException', () {
    final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
    final keranjang = Keranjang()..tambah(produk, jumlah: 5);

    expect(() => keranjang.checkout(), throwsA(isA<StokTidakCukupException>()));
    expect(produk.stok, 2);
  });

  test('Checkout valid mengurangi stok dan menghasilkan struk transaksi', () {
    final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 5);
    final keranjang = Keranjang()..tambah(produk, jumlah: 2);
    final kasir = Kasir('Kasir 1');

    final transaksi = kasir.layani(keranjang);

    expect(produk.stok, 3);
    expect(keranjang.isi, isEmpty);
    expect(transaksi.totalHarga, 30000);
    expect(transaksi.cetakStruk(), contains('Nasi Goreng x2'));
  });

  test('Null safety: catatan dan waktuRestockTerakhir terisi saat tambahStok', () {
    final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);

    expect(produk.catatan, isNull);
    expect(produk.waktuRestockTerakhir, isNull);

    produk.tambahStok(5, 'kiriman pagi');

    expect(produk.stok, 7);
    expect(produk.catatan, 'kiriman pagi');
    expect(produk.waktuRestockTerakhir, isNotNull);
  });
}
