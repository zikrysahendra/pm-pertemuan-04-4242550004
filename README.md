# Sistem Parkir Kampus FMIPA

Program console berbasis Dart untuk menyimulasikan sistem parkir kampus FMIPA. Program mengelola kendaraan masuk dan keluar, menghitung biaya parkir berdasarkan durasi dan jenis kendaraan, serta menampilkan aktivitas parkir melalui Stream.

## 1. Identitas

- **Nama:** M. Zikry Sahendra Chan
- **NIM:** 4242550004
- **Kelas:** PSIK - 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 4

## 2. Fitur Program

- Pengelolaan kendaraan menggunakan abstract class dan inheritance.
- Perbedaan tarif parkir berdasarkan jenis kendaraan.
- Diskon 50% untuk kendaraan member menggunakan mixin.
- Pembatasan kapasitas parkir.
- Perhitungan biaya berdasarkan durasi parkir dengan pembulatan ke atas.
- Proses kendaraan masuk dan keluar secara asynchronous.
- Pengiriman informasi kejadian menggunakan Stream.
- Perhitungan total pendapatan parkir.

## 3. Struktur Proyek

```text
tugas_rutin_4_parkir_fmipa/
├── bin/
│   └── parkir.dart
├── lib/
│   ├── kendaraan.dart
│   └── parkiran.dart
├── screenshots/
│   ├── hasil-parkir.png
│   └── diagram-kelas.png
├── test/
├── README.md
└── pubspec.yaml
```

## 4. Diagram Kelas

Diagram berikut menggambarkan hubungan antara abstract class Kendaraan, subclass kendaraan, mixin Berlangganan, dan class Parkiran.

![Diagram Kelas Sistem Parkir](screenshots/diagram-kelas.png)

## 5. Screenshot Hasil Program

Screenshot berikut memperlihatkan simulasi kendaraan masuk dan keluar, penolakan kendaraan ketika kapasitas penuh, serta perhitungan pendapatan parkir.

![Hasil Program Sistem Parkir](screenshots/hasil-parkir.png)

## 6. Penjelasan Enkapsulasi, Polimorfisme, dan Asynchronous Programming

Enkapsulasi diterapkan pada class `Parkiran` melalui atribut privat `_kendaraan` dan `_pendapatan`. Atribut tersebut tidak dapat diakses langsung dari luar library, sehingga pengelolaannya dilakukan melalui method `masuk()` dan `keluar()`, serta getter `sisa` dan `pendapatan`. Polimorfisme diterapkan melalui abstract class `Kendaraan` yang memiliki beberapa subclass, yaitu `Motor`, `Mobil`, `Truk`, dan `MobilMember`. Semua objek tersebut dapat disimpan dalam satu `List<Kendaraan>`, tetapi masing-masing memiliki jenis dan tarif yang berbeda. Mixin `Berlangganan` memberikan kemampuan tambahan berupa diskon 50% kepada kendaraan member. Sementara itu, asynchronous programming diterapkan pada method `masuk()` dan `keluar()` menggunakan `async`, `await`, serta `Future.delayed()` untuk menyimulasikan proses palang parkir. Aktivitas parkir juga dikirim melalui `StreamController.broadcast()` agar dapat diterima oleh listener dan ditampilkan di terminal.

## 7. Cara Menjalankan Program

Pastikan Dart SDK sudah terpasang. Jalankan perintah berikut dari direktori proyek:

```bash
dart run bin/parkir.dart
```

Untuk memeriksa kode menggunakan Dart Analyzer:

```bash
dart analyze
```

Hasil pemeriksaan:

```text
No issues found!
```

## 8. Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu untuk memahami konsep pemrograman Dart, menyusun struktur program, dan membantu proses pemeriksaan kode. Implementasi, pengujian, serta verifikasi hasil program dilakukan secara langsung oleh mahasiswa.