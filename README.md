![CI](https://github.com/nalanii-c/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)

#  Personal Portfolio Mobile - Flutter

[![Status](https://img.shields.io/badge/Status-Completed-success?style=flat-square)](https://img.shields.io/badge/Status-Completed-success?style=flat-square)
[![Django](https://img.shields.io/badge/Django-5.x-092E20?style=flat-square&logo=django&logoColor=white)](https://www.djangoproject.com/)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![Campus](https://img.shields.io/badge/Univ-Universitas%20Indonesia-blue?style=flat-square)](https://www.ui.ac.id/)

---

##  Identitas Mahasiswa

| Atribut | Keterangan |
| :--- | :--- |
| **Nama** | Khalisha Nalani Chandra |
| **NPM** | 2506625041 |
| **Kelas** | PBP A |
| **Program Studi** | Sistem Informasi |
| **Hobi** | Coding & Ice Skating |

---
## Cara Menjalankan Project

1. Clone repository:
```bash
git clone https://github.com/nalanii-c/myportofolio_mobile.git
cd myportofolio_mobile
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate file JSON serialization:
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Jalankan aplikasi dengan backend deployment:
```bash
flutter run --dart-define=API_BASE_URL=https://khalisha-nalani-myportofolio.pws.cs.ui.ac.id
```

Kalau menggunakan backend lokal, konfigurasi `API_BASE_URL` bisa disesuaikan:

- Android Emulator: `http://10.0.2.2:8000`
- Chrome: `http://localhost:8000`

### Backend

- Repository Django: https://github.com/nalanii-c/myportofolio
- Backend URL: https://khalisha-nalani-myportofolio.pws.cs.ui.ac.id
- API Base URL: `https://khalisha-nalani-myportofolio.pws.cs.ui.ac.id/api/v1/`

---

##  Refleksi Pembelajaran

Assignment 7 -  Basic Flutter

1. Widget Tree

*Widget tree* adalah susunan widget yang membentuk tampilan aplikasi. Di project ini, `MaterialApp` menjadi root, lalu menampilkan `MyHomePage` yang berisi `Scaffold`, `AppBar`, dan berbagai widget lainnya. Aku menggunakan `Row` untuk kartu identitas dan `Column` untuk menyusun konten.

2. Widgets Used

Beberapa widget yang aku gunakan:

| Widget | Fungsi |
|---|---|
| `MaterialApp` | Konfigurasi utama aplikasi. |
| `Scaffold` | Kerangka halaman. |
| `AppBar` | Header aplikasi. |
| `Text` | Menampilkan teks. |
| `Row` & `Column` | Mengatur susunan widget. |
| `Padding` & `SizedBox` | Mengatur jarak. |
| `Center` | Memposisikan widget di tengah. |
| `GridView.count` | Menampilkan menu berbentuk grid. |
| `Card` & `Container` | Membuat tampilan kartu. |
| `Material` & `InkWell` | Membuat kartu berwarna dan bisa diklik. |
| `Icon` | Menampilkan ikon. |
| `SnackBar` | Menampilkan pesan setelah tombol ditekan. |

Aku juga membuat `MyHomePage`, `InfoCard`, dan `ItemCard` sebagai custom widget.

3. MaterialApp

`MaterialApp` menjadi root widget yang mengatur tema, navigasi, dan halaman awal aplikasi. Di project ini, aku menggunakannya supaya pengaturan tampilan bisa dibuat dari satu tempat.

4. StatelessWidget vs StatefulWidget

`StatelessWidget` cocok untuk tampilan yang tidak mengelola perubahan state, sedangkan `StatefulWidget` digunakan jika ada data yang berubah. Di project ini aku memakai `StatelessWidget` karena halaman dan kartu hanya menampilkan data. SnackBar tidak mengharuskan widget menjadi StatefulWidget.

5. BuildContext

`BuildContext` menunjukkan posisi widget di dalam widget tree. Aku menggunakannya untuk mengambil tema melalui `Theme.of(context)` dan menampilkan SnackBar melalui `ScaffoldMessenger.of(context)`.

6. Hot Reload vs Hot Restart

*Hot reload* menerapkan perubahan tanpa mengulang aplikasi dari awal, sedangkan *hot restart* menjalankan ulang aplikasi dan mereset state. Hot restart atau full restart diperlukan untuk perubahan tertentu yang tidak bisa diterapkan melalui hot reload, misalnya perubahan kode native.

---

Assignment 8 - Flutter Navigation, Layouts, Forms, and Input Elements

1. Navigator.push() digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya dari navigation stack. Navigator.pushReplacement() digunakan untuk membuka halaman baru sekaligus menggantikan halaman saat ini. Sementara itu, Navigator.pop() digunakan untuk kembali ke halaman sebelumnya.

Pada project ini, Navigator.push() digunakan untuk membuka halaman Add Project dari Drawer. Opsi Home pada Drawer menggunakan Navigator.pushReplacement() untuk kembali ke halaman utama sekaligus menggantikan halaman yang sedang dibuka.

2. Scaffold menyediakan struktur dasar halaman, AppBar menampilkan bagian atas halaman, sedangkan Drawer menyediakan navigasi. Ketiga itu membuat tampilan antarhalaman menjadi konsisten. Contoh, warna Colors.indigo dipakai untuk tema aplikasi dan header Drawer.

3. Aku menggunakan Column buat menyusun input secara vertikal, Padding dan SizedBox untuk mengatur jarak, serta SingleChildScrollView agar formulir dapat digulir ketika layar sempit atau keyboard muncul. Maka darii itu, tombol Simpan tetap dapat dijangkau.

4. GlobalKey<FormState> dipakai buat mengakses kondisi Form, validator memeriksa apakah setiap input sesuai dengan aturan, dan validate() menjalankan seluruh validasi ketika tombol Simpan ditekan.

Example, tahun 20ab ditolak cuz tdk memiliki format empat digit angka. Dengan memilih jenis input atau keyboard angka belum cukup karena pengguna masih mungkin memasukkan data yang tidak sesuai aturan. Maka dari itu, validasi tetap diperlukan untuk memastikan data akurat.

---

## Assignment 9 - API Integration, JSON Serialization, and CI/CD

1. JSON Serialization

Di project ini aku menggunakan @JsonSerializable untuk membantu proses mengubah object Dart menjadi JSON dan sebaliknya. Aku juga menggunakan FieldRename.snake supaya nama atribut yang awalnya camelCase bisa otomatis berubah menjadi snake_case sesuai format dari backend. Contohnya, techStack menjadi tech_stack.

Untuk atribut id, aku menggunakan @JsonKey(includeToJson: false) supaya ID tidak ikut dikirim ketika membuat project baru. Soalnya ID akan dibuat langsung oleh backend, jadi aplikasi cukup mengirim data project yang diperlukan saja.

2. FutureBuilder dan ApiException

Aku menggunakan FutureBuilder untuk menampilkan data project dari API. Futurenya aku inisialisasi di initState() supaya request tidak dijalankan berulang kali setiap widget mengalami rebuild.

Di dalam FutureBuilder, aku mengatur beberapa kondisi seperti loading, error, data kosong, dan ketika data berhasil ditampilkan. Aku juga menggunakan ApiException di ApiClient untuk menangani response yang status HTTPnya bukan 2xx. Jadi, kalau request gagal, aplikasi bisa mengetahui status errornya dan menampilkan pesan yang sesuai, bukan menganggap data tersebut kosong.

3. SessionAuthentication dan TokenAuthentication

SessionAuthentication menggunakan session dan cookie dari server untuk mengenali pengguna yang sudah login. Biasanya metode ini digunakan pada aplikasi web yang menggunakan sistem login Django.

Sedangkan TokenAuthentication menggunakan token yang dikirim melalui header Authorization: Token <key>. Di aplikasi Flutter ini aku menggunakan TokenAuthentication karena request dikirim langsung melalui ApiClient dan menggunakan token untuk mengakses endpoint yang membutuhkan login.

Jadi, SessionAuthentication tetap bisa digunakan untuk website Django, sedangkan TokenAuthentication digunakan untuk komunikasi dari aplikasi mobile.

4. CI/CD dan File Generated

Di project ini aku menggunakan GitHub Actions untuk menjalankan pengecekan aplikasi secara otomatis. Job build menggunakan very_good_workflows untuk membantu menjalankan proses seperti formatting, analyze, dan testing.

Setelah job tersebut berhasil, job build_apk akan dijalankan untuk membuat APK release menggunakan perintah flutter build apk --release. Setelah itu, file APK diunggah dengan nama artefak app-release-apk, sehingga bisa diunduh dari GitHub Actions.

Untuk file .g.dart, aku memasukkannya ke .gitignore karena file tersebut merupakan hasil generate dari build_runner. Jadi, file-nya tidak perlu dimasukkan ke repository karena bisa dibuat ulang menggunakan perintah:

dart run build_runner build --delete-conflicting-outputs

Dengan begitu, CI tetap bisa menghasilkan file yang dibutuhkan sebelum aplikasi diperiksa dan di-build.

---
## AI Disclosure

## Assignment 7 -  Basic Flutter 
Selama mengerjakan tugas ini, aku menggunakan AI untuk membantu memahami materi Flutter dan mencari solusi ketika mengalami error.

- **Bantuan:** Memahami widget, memisahkan file, dan memperbaiki konfigurasi Flutter.
- **Kendala:** Awalnya aku cukup bingung mengatur hubungan antar-widget dan layout. Aku juga sempat mengalami masalah PATH Flutter dan Dart.
- **Evaluasi:** Solusi AI tidak selalu bisa langsung digunakan, jadi aku tetap mencoba, menyesuaikan kode, menjalankan aplikasi di Chrome, dan mengecek hasilnya dengan `flutter analyze`.

Dari proses ini, aku belajar bahwa AI bisa membantu, tetapi aku tetap perlu memahami kode yang digunakan.

## Assignment 8 - Flutter Navigation, Layouts, Forms, and Input Elements
Selama mengerjakan Assignment 8, aku menggunakan AI untuk membantu memahami konsep Flutter dan menyelesaikan kendala dalam implementasi.

- **Bantuan:** Memahami navigasi menggunakan Navigator, penggunaan Drawer, pembuatan Form, validasi input, AlertDialog, dan widget testing.

- **Kendala:** awalnya aku mengalami masalah layout overflow pada Drawer dan beberapa widget test yang gagal.

- **Evaluasi:** aku memeriksa solusi yang diberikan AI dengan menjalankan aplikasi, mencoba validasi secara langsung, menjalankan flutter test, dan flutter analyze.

Melalui tugas ini, aku belajar bahwa AI dapat membantu proses pengembangan, tetapi aku tetap perlu memahami, memeriksa, dan menguji kode secara mandiri.

## Assigment 9 - API Integration, JSON Serialization, and CI/CD
Selama mengerjakan Assignment 9, aku menggunakan AI untuk membantu memahami integrasi API Flutter dengan Django dan mencari solusi ketika mengalami error.

- **Bantuan:** Membantu memahami JSON serialization, penggunaan API, authentication menggunakan token, dan konfigurasi GitHub Actions.

- **Kendala:** Awalnya aku masih cukup bingung mengatur koneksi antara Flutter dan backend Django, terutama pada penggunaan base URL dan token ketika mengirim data.

- **Evaluasi:** Aku tetap mencoba menjalankan aplikasi, memeriksa kode dengan flutter analyze, menjalankan flutter test, dan memastikan GitHub Actions berhasil membuat APK release.

Dari tugas ini, aku jadi lebih memahami bagaimana aplikasi Flutter mengambil dan mengirim data ke backend. Aku juga belajar bahwa proses development tidak hanya berhenti ketika aplikasi berhasil dijalankan, tetapi perlu dilakukan testing dan pengecekan secara otomatis juga.
