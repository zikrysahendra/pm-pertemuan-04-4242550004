import 'package:tugas_rutin_4_parkir_fmipa/kendaraan.dart';
import 'package:tugas_rutin_4_parkir_fmipa/parkiran.dart';

Future<void> main() async {
  // Membuat area parkir dengan kapasitas tiga kendaraan.
  final Parkiran parkiran = Parkiran(kapasitas: 3);

  // Daftar berbagai jenis kendaraan menggunakan satu tipe induk.
  final List<Kendaraan> daftarKendaraan = [
    Motor(plat: 'BK 1234 AB'),
    Mobil(plat: 'BK 88 UN'),
    MobilMember(plat: 'BK 7 MIPA'),
    Truk(plat: 'BK 9999 XX'),
  ];

  // Menampung kendaraan yang berhasil memasuki area parkir.
  final List<Kendaraan> kendaraanBerhasilMasuk = [];

  print('=============== PARKIR KAMPUS FMIPA ===============\n');

  // Listener untuk menampilkan seluruh kejadian dari Stream.
  parkiran.events.listen((pesan) {
    print(pesan);
  });

  // Memproses kendaraan masuk satu per satu.
  for (final Kendaraan kendaraan in daftarKendaraan) {
    try {
      await parkiran.masuk(kendaraan);

      kendaraanBerhasilMasuk.add(kendaraan);
    } on ParkirPenuh {
      // Pesan penolakan sudah dikirim melalui Stream.
      // Karena itu, tidak perlu mencetak pesan yang sama lagi.
    }
  }

  print('');

  // Mengeluarkan seluruh kendaraan yang berhasil masuk.
  for (final Kendaraan kendaraan in kendaraanBerhasilMasuk) {
    await parkiran.keluar(kendaraan.plat);
  }

  // Menutup Stream agar seluruh pesan yang dikirim selesai diproses.
  await parkiran.tutupStream();

  // Menampilkan total pendapatan parkir.
  print('\nPendapatan: Rp${parkiran.pendapatan}');

  print('===================================================');
}
