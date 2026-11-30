import 'models/models.dart';

void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok

  // 1. Null Safety: Cek field nullable sebelum produk direstok
  print('--- Sebelum Restok (Nilai masih null) ---');
  print('Catatan: ${produk.catatan ?? 'Belum ada catatan'}');
  print('Waktu restock: ${produk.waktuRestockTerakhir ?? 'Belum pernah direstok'}');

  // 2. Exception Handling: Menangani kegagalan saat checkout
  print('\n--- Proses Checkout Pertama ---');
  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');

    // 3. Menggabungkan Exception & Null Safety:
    // Menangani error stok dengan restok produk sekaligus mengisi parameter opsional/nullable
    print('\n--- Penanganan Exception dengan Restok (Null Safety) ---');
    produk.tambahStok(5, 'Restok darurat untuk memenuhi keranjang');
    print('Catatan: ${produk.catatan ?? 'Belum ada catatan'}');
    print('Waktu restock terakhir: ${produk.waktuRestockTerakhir}');

    // Mencoba checkout kembali setelah stok dipenuhi
    print('\n--- Proses Checkout Ulang ---');
    final transaksiUlang = keranjang.checkout();
    print('Checkout berhasil: ${transaksiUlang.idTransaksi}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
  }

  // 4. Menguji KeranjangKosongException
  print('\n--- Uji Keranjang Kosong ---');
  final keranjangKosong = Keranjang();
  try {
    keranjangKosong.checkout();
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses validasi keranjang kosong selesai.');
  }
}
