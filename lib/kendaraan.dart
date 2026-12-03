// Kelas dasar kendaraan.
abstract class Kendaraan {
  final String plat;
  final DateTime waktuMasuk;

  Kendaraan({required this.plat, DateTime? waktuMasuk})
    : waktuMasuk = waktuMasuk ?? DateTime.now();

  // Getter abstrak yang wajib diimplementasikan subclass.
  String get jenis;
  int get tarifPerJam;

  // Menghitung biaya parkir berdasarkan lama kendaraan berada di parkiran.
  int biaya(DateTime keluar) {
    final int durasiDetik = keluar.difference(waktuMasuk).inSeconds;

    // Pembulatan ke atas, dengan minimum biaya satu jam.
    final int jamDitagih = durasiDetik <= 0 ? 1 : (durasiDetik + 3599) ~/ 3600;

    return jamDitagih * tarifPerJam;
  }
}

// Kendaraan jenis motor.
class Motor extends Kendaraan {
  Motor({required super.plat, super.waktuMasuk});

  @override
  String get jenis => 'Motor';

  @override
  int get tarifPerJam => 6000;
}

// Kendaraan jenis mobil.
class Mobil extends Kendaraan {
  Mobil({required super.plat, super.waktuMasuk});

  @override
  String get jenis => 'Mobil';

  @override
  int get tarifPerJam => 15000;
}

// Kendaraan jenis truk.
class Truk extends Kendaraan {
  Truk({required super.plat, super.waktuMasuk});

  @override
  String get jenis => 'Truk';

  @override
  int get tarifPerJam => 25000;
}

// Mixin untuk memberikan diskon pelanggan berlangganan.
mixin Berlangganan {
  int terapkanDiskon(int biayaNormal) {
    return biayaNormal * 50 ~/ 100;
  }
}

// Mobil khusus pelanggan berlangganan.
class MobilMember extends Mobil with Berlangganan {
  MobilMember({required super.plat, super.waktuMasuk});

  @override
  String get jenis => 'Mobil (member)';

  @override
  int biaya(DateTime keluar) {
    final int biayaNormal = super.biaya(keluar);

    return terapkanDiskon(biayaNormal);
  }
}
