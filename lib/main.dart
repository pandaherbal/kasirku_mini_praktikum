import 'models/models.dart';

void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok

  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
  }

  // Demonstrasi Null Safety nyata (Pertemuan 10 Langkah 4)
  print(produk.catatan ?? 'Belum ada catatan');
  print('Waktu restok sebelum tambahStok: ${produk.waktuRestockTerakhir}');

  produk.tambahStok(5, 'kiriman pagi');
  print('Catatan setelah restok: ${produk.catatan ?? 'Belum ada catatan'}');
  print('Waktu restok setelah tambahStok: ${produk.waktuRestockTerakhir}');
}
