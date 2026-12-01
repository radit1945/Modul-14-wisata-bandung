# Wisata Bandung

Aplikasi Flutter yang menampilkan halaman detail tempat wisata di Bandung. Proyek ini dibuat sebagai implementasi praktikum **Modul 14: Flutter Layout dan Widget**, dengan studi kasus halaman detail **Farm House Lembang**.

## Tampilan Aplikasi

<p align="center">
  <img src="docs/screenshot-detail-screen.png" alt="Tampilan halaman detail Farm House Lembang" width="280" />
</p>

## Fitur Aplikasi

Saat dibuka, aplikasi langsung menampilkan halaman `DetailScreen` dengan susunan tampilan berikut:

- Foto utama destinasi wisata di bagian atas layar menggunakan aset lokal (`images/farm-house.jpg`).
- Judul tempat wisata (`Farm House Lembang`) dengan perataan tengah dan teks tebal berukuran `30.0`.
- Baris ringkasan informasi yang dibagi rata secara horizontal: hari buka (`Open Everyday`), jam operasional (`09.00 - 20.00`), dan harga tiket (`Rp 25.000`), masing-masing dilengkapi ikon Material.
- Deskripsi singkat mengenai lokasi dan daya tarik Farm House Lembang.
- Galeri foto tambahan di bagian bawah yang dapat digeser ke samping (`ListView` horizontal setinggi `150` px) dengan sudut membulat (`BorderRadius.circular(10)`).
- Dukungan gulir vertikal melalui `SingleChildScrollView` di dalam `SafeArea` agar tampilan tidak terpotong status bar dan tidak mengalami overflow di layar berukuran kecil.

## Arsitektur dan Struktur Widget

Aplikasi dimulai dari `lib/main.dart` yang menjalankan `MyApp` (`MaterialApp` bertema standar dengan judul `'Wisata Bandung'`) dan menetapkan `DetailScreen` sebagai halaman awal (`home`).

Berikut susunan widget tree pada `lib/detail_screen.dart`:

```text
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Column (crossAxisAlignment: stretch)
            ├── Image.asset('images/farm-house.jpg')
            ├── Container (margin top: 16)
            │   └── Text ('Farm House Lembang')
            ├── Container (margin vertical: 16)
            │   └── Row (mainAxisAlignment: spaceEvenly)
            │       ├── Column (Icon calendar_today + Text 'Open Everyday')
            │       ├── Column (Icon access_time + Text '09.00 - 20.00')
            │       └── Column (Icon monetization_on + Text 'Rp 25.000')
            ├── Container (padding all: 16)
            │   └── Text (Deskripsi tempat wisata)
            └── SizedBox (height: 150)
                └── ListView (scrollDirection: horizontal)
                    ├── Padding -> ClipRRect -> Image.asset('images/liburan-di-farmhouse.jpg')
                    ├── Padding -> ClipRRect -> Image.asset('images/photo3jpg.jpg')
                    └── Padding -> ClipRRect -> Image.asset('images/farmhouse-lembang.jpg')
```

### Referensi Widget Utama

| Widget | Lokasi | Fungsi |
| --- | --- | --- |
| `Scaffold` | `lib/detail_screen.dart` | Menyediakan kerangka halaman dasar Material Design. |
| `SafeArea` | `lib/detail_screen.dart` | Mencegah konten tertutup notch, status bar, atau navigation bar. |
| `SingleChildScrollView` | `lib/detail_screen.dart` | Membuat seluruh halaman dapat digulir vertikal untuk mencegah overflow. |
| `Column` & `Row` | `lib/detail_screen.dart` | Menyusun elemen secara vertikal (layout utama dan item info) dan horizontal (baris 3 informasi). |
| `Container` & `Padding` | `lib/detail_screen.dart` | Mengatur jarak tepi luar (`margin`) dan dalam (`padding`) antar bagian. |
| `SizedBox` | `lib/detail_screen.dart` | Memberi spasi antara ikon dan teks (`height: 8.0`) serta membatasi tinggi galeri (`height: 150`). |
| `ListView` | `lib/detail_screen.dart` | Menampilkan daftar foto galeri yang bisa digeser ke kanan dan kiri. |
| `ClipRRect` | `lib/detail_screen.dart` | Memotong sudut foto pada galeri menjadi melengkung dengan radius `10`. |
| `Image.asset` | `lib/detail_screen.dart` | Memuat gambar lokal dari folder `images/` yang terdaftar di `pubspec.yaml`. |

## Struktur Proyek

```text
wisata_bandung/
├── docs/
│   └── screenshot-detail-screen.png   # Tangkapan layar tampilan aplikasi
├── images/                            # Aset gambar tempat wisata Bandung
│   ├── farm-house.jpg                 # Foto header utama Farm House Lembang
│   ├── liburan-di-farmhouse.jpg       # Foto galeri 1
│   ├── photo3jpg.jpg                  # Foto galeri 2
│   ├── farmhouse-lembang.jpg          # Foto galeri 3
│   ├── bosscha.jpg
│   ├── floating-market.png
│   ├── jalan-asia-afrika.jpg
│   ├── kawah-putih.jpg
│   ├── museum-geologi.jpg
│   ├── ranca-upas.jpg
│   ├── stone-garden.jpg
│   └── taman-film.jpg
├── lib/
│   ├── main.dart                      # Titik masuk aplikasi (MaterialApp)
│   └── detail_screen.dart             # Halaman detail tempat wisata
├── test/
│   └── widget_test.dart               # Widget test untuk DetailScreen
├── analysis_options.yaml              # Konfigurasi lint (flutter_lints)
└── pubspec.yaml                       # Dependensi proyek dan deklarasi assets
```

Seluruh file di folder `images/` sudah didaftarkan di `pubspec.yaml` melalui entri:

```yaml
flutter:
  uses-material-design: true
  assets:
    - images/
```

Delapan gambar destinasi lainnya (`bosscha.jpg` hingga `taman-film.jpg`) disertakan dari paket aset praktikum agar siap dipakai pada modul lanjutan untuk halaman daftar wisata.

## Prasyarat

- Flutter SDK (diverifikasi pada Flutter `3.32.4`)
- Dart SDK `^3.8.1`
- Emulator Android, simulator iOS, perangkat fisik, atau target desktop/web yang terpasang di Flutter

## Cara Menjalankan Aplikasi

1. Clone repositori ini:

   ```bash
   git clone https://github.com/haikal-2/Modul-14-wisata-bandung.git
   cd Modul-14-wisata-bandung
   ```

2. Unduh dependensi proyek:

   ```bash
   flutter pub get
   ```

3. Pastikan perangkat atau emulator aktif, lalu jalankan aplikasi:

   ```bash
   flutter devices
   flutter run
   ```

## Build File APK (Android)

Untuk menghasilkan file `.apk` yang dapat dipasang langsung di perangkat Android:

### APK Release

```bash
flutter build apk --release
```

Hasil build tersimpan di `build/app/outputs/flutter-apk/app-release.apk`.

### APK Debug

```bash
flutter build apk --debug
```

Hasil build tersimpan di `build/app/outputs/flutter-apk/app-debug.apk`.

## Pengujian dan Analisis Statis

Proyek ini dilengkapi widget test pada `test/widget_test.dart` untuk memastikan judul, informasi operasional, ikon, deskripsi, `SingleChildScrollView`, `ListView` horizontal, `ClipRRect`, dan keempat aset gambar termuat pada `DetailScreen`.

Jalankan perintah berikut untuk memverifikasi kode:

```bash
flutter analyze
flutter test
```
