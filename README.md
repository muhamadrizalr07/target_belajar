# TargetBelajar

Aplikasi **TargetBelajar** merupakan aplikasi berbasis Flutter yang digunakan untuk mencatat dan mengelola target belajar mingguan. Aplikasi ini dilengkapi dengan fitur penyimpanan data lokal dan pengelolaan sesi pengguna menggunakan package `shared_preferences`.

## Identitas Proyek

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | TargetBelajar |
| Platform | Web (Chrome) |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Penyimpanan Lokal | SharedPreferences |
| Package Tambahan | shared_preferences |

## Fitur Aplikasi

- **Login Pengguna:** Masuk menggunakan nama pengguna.
- **Ingat Saya:** Menyimpan sesi login agar pengguna tidak perlu masuk kembali.
- **Daftar Target Belajar:** Menambahkan target belajar beserta tenggat waktu.
- **Status Target:** Menandai target sebagai selesai atau belum selesai.
- **Hapus Target:** Menghapus target belajar yang tidak diperlukan.
- **Pengaturan Ukuran Teks:** Memilih ukuran teks kecil, sedang, dan besar.
- **Tema Aplikasi:** Mengubah tampilan antara mode terang dan gelap.
- **Ringkasan Target:** Menampilkan jumlah target yang telah diselesaikan.
- **Logout:** Mengakhiri sesi tanpa menghapus data target dan pengaturan.

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| SharedPreferences | Menyimpan data secara lokal |
| JSON | Format penyimpanan daftar target |

## Dokumentasi Aplikasi

Berikut merupakan dokumentasi tampilan dan hasil implementasi aplikasi TargetBelajar.

### 1. Halaman Login

Halaman login digunakan untuk memasukkan nama pengguna dan menentukan apakah sesi ingin disimpan melalui pilihan Ingat Saya.

![Halaman Login](dokumentasi/01-login.png)

### 2. Halaman Utama

Halaman utama menampilkan daftar target belajar dan ringkasan jumlah target yang telah diselesaikan.

![Halaman Utama](dokumentasi/02-home.png)

### 3. Tambah Target Belajar

Pengguna dapat menambahkan target belajar baru dan menentukan tenggat waktu pengerjaannya.

![Tambah Target](dokumentasi/03-tambah-target.png)

### 4. Status Target Selesai

Pengguna dapat menandai target yang sudah diselesaikan melalui checkbox.

![Target Selesai](dokumentasi/04-target-selesai.png)

### 5. Pengaturan Aplikasi

Pengguna dapat mengatur ukuran teks sesuai kebutuhan.

![Pengaturan Aplikasi](dokumentasi/05-pengaturan.png)

### 6. Mode Gelap

Aplikasi menyediakan pilihan tema gelap untuk kenyamanan penggunaan.

![Mode Gelap](dokumentasi/06-mode-gelap.png)

### 7. Logout

Fitur logout digunakan untuk mengakhiri sesi pengguna dan mengembalikan aplikasi ke halaman login.

![Halaman Logout](dokumentasi/07-logout.png)

## Desain Penyimpanan Data

Aplikasi menggunakan SharedPreferences dengan rancangan key berikut:

| Nama Key | Tipe Data | Keterangan |
|---|---|---|
| `user_name` | String | Menyimpan nama pengguna |
| `session_active` | Boolean | Menyimpan status sesi login |
| `targets` | String (JSON) | Menyimpan daftar target belajar |
| `text_size` | String | Menyimpan pilihan ukuran teks |
| `dark_mode` | Boolean | Menyimpan status tema gelap |

## Struktur Folder

```text
target_belajar/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── target.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── target_service.dart
│   │   └── settings_service.dart
│   └── screens/
│       ├── login_screen.dart
│       ├── home_screen.dart
│       └── settings_screen.dart
├── dokumentasi/
│   ├── 01-login.png
│   ├── 02-home.png
│   ├── 03-tambah-target.png
│   ├── 04-target-selesai.png
│   ├── 05-pengaturan.png
│   ├── 06-mode-gelap.png
│   └── 07-logout.png
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang, kemudian jalankan perintah berikut:

```bash
git clone https://github.com/muhamadrizalr07/target_belajar.git
cd target_belajar
flutter pub get
flutter run -d chrome
```

## Repository

Source code aplikasi dapat diakses melalui tautan berikut:

[GitHub - TargetBelajar](https://github.com/muhamadrizalr07/target_belajar)

## Kesimpulan

Melalui proyek TargetBelajar, penerapan penyimpanan data lokal dan pengelolaan sesi pengguna menggunakan Flutter dan SharedPreferences dapat dipraktikkan. Aplikasi ini memungkinkan data target belajar dan pengaturan pengguna tetap tersimpan meskipun aplikasi ditutup atau sesi login diakhiri.