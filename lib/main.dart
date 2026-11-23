import 'models/models.dart';

void main() {
  final List<Produk> katalog = [
    ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
    ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
  ];

  // Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenis produk.
  for (final produk in katalog) {
    print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
  }
}