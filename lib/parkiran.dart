import 'dart:async';

import 'kendaraan.dart';

// Exception khusus ketika kapasitas parkir sudah penuh.
class ParkirPenuh implements Exception {
  final int kapasitas;

  const ParkirPenuh(this.kapasitas);

  @override
  String toString() {
    return 'Parkiran penuh (kapasitas $kapasitas)';
  }
}

class Parkiran {
  // Kapasitas maksimum area parkir.
  final int kapasitas;

  // Data kendaraan dan pendapatan disimpan secara privat.
  final List<Kendaraan> _kendaraan = [];
  int _pendapatan = 0;

  // StreamController untuk mengirimkan kejadian parkir.
  final StreamController<String> _controller =
      StreamController<String>.broadcast();

  Parkiran({required this.kapasitas})
    : assert(kapasitas > 0, 'Kapasitas harus lebih dari 0');

  // Stream yang dapat didengarkan oleh listener.
  Stream<String> get events => _controller.stream;

  // Getter untuk mengetahui sisa kapasitas.
  int get sisa => kapasitas - _kendaraan.length;

  // Getter untuk mengetahui total pendapatan.
  int get pendapatan => _pendapatan;

  // Proses kendaraan masuk.
  Future<void> masuk(Kendaraan kendaraan) async {
    // Simulasi proses pembukaan palang parkir.
    await Future.delayed(const Duration(seconds: 1));

    // Memeriksa apakah kapasitas masih tersedia.
    if (_kendaraan.length >= kapasitas) {
      final exception = ParkirPenuh(kapasitas);

      _controller.add('Ditolak: $exception');

      throw exception;
    }

    // Menyimpan kendaraan ke area parkir.
    _kendaraan.add(kendaraan);

    // Mengirimkan informasi kendaraan masuk melalui Stream.
    _controller.add('MASUK ${kendaraan.jenis} ${kendaraan.plat} (sisa $sisa)');
  }

  // Proses kendaraan keluar berdasarkan nomor plat.
  Future<void> keluar(String plat) async {
    // Simulasi proses pembukaan palang keluar.
    await Future.delayed(const Duration(seconds: 1));

    // Mencari kendaraan berdasarkan nomor plat.
    final int index = _kendaraan.indexWhere(
      (kendaraan) => kendaraan.plat == plat,
    );

    // Jika kendaraan tidak ditemukan.
    if (index == -1) {
      _controller.add('Ditolak: Kendaraan dengan plat $plat tidak ditemukan');
      return;
    }

    // Mengambil kendaraan dan menghapusnya dari area parkir.
    final Kendaraan kendaraan = _kendaraan.removeAt(index);

    // Menghitung biaya berdasarkan waktu keluar.
    final int biaya = kendaraan.biaya(DateTime.now());

    // Menambahkan biaya ke pendapatan parkiran.
    _pendapatan += biaya;

    // Mengirimkan informasi kendaraan keluar melalui Stream.
    _controller.add(
      'KELUAR ${kendaraan.jenis} ${kendaraan.plat} '
      'bayar Rp$biaya',
    );
  }

  // Menutup StreamController setelah seluruh proses selesai.
  Future<void> tutupStream() async {
    await _controller.close();
  }
}
