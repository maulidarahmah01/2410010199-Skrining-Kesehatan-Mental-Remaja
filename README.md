# Praktik PBO 2 – Skrining Kesehatan Mental Remaja

Proyek NetBeans ini dibuat dari ZIP `praktek-pbo2` milik dosen. Struktur folder, package (`frame`, `konfigdb`, `praktekpbo2`), pola `crud`, pola JFrame + GUI Builder (`.form`), dan tata letak komponen **tidak diubah**. Yang disesuaikan hanya isi dan nama agar sesuai topik.

## 1. Cara menjalankan
1. Nyalakan MySQL/MariaDB (XAMPP) di `localhost:3306`, user `root`, password kosong.
2. Di phpMyAdmin (halaman utama, tab **Import**) import `database/2410010199_skrining_kesehatan_mental_remaja.sql`. File ini membuat database `2410010199_skrining_kesehatan_mental_remaja` beserta tabel dan data contoh. Jika tabel sudah ada, import `database/data_contoh.sql` saja.
3. Buka NetBeans: **File > Open Project** > pilih folder `praktek-pbo2`. Proyek ini memakai JDK 25 (`javac.source=25` dari proyek dosen); jika JDK Anda berbeda, ubah di *Properties > Sources > Source/Binary Format*.
4. Library MySQL Connector/J sudah ada di folder `lib/` dan `project.properties` kini menunjuk ke sana (path asli menunjuk ke `C:\Users\Lenovo\...` milik dosen). Jika masih ada tanda seru merah: *Properties > Libraries > Classpath > Add JAR/Folder*, pilih kedua jar di `lib/`.
5. Klik kanan proyek > **Clean and Build**, lalu **Run** (main class `praktekpbo2.Praktekpbo2`).

## 2. Pemetaan proyek dosen ke topik skrining
Proyek dosen hanya punya satu form CRUD (tabel `dvd`, 5 isian). Tabel `group_soal` punya tepat 5 kolom, sehingga dipakai sebagai pengganti. Ini sesuai artikel (modul "pengelolaan kelompok instrumen / group soal", Gambar 6).

| Proyek dosen | Proyek ini |
|---|---|
| tabel `dvd` | tabel `group_soal` |
| `KodeDVD` | `id_group` |
| `Judul` | `nama_group` |
| `genre` | `s_abnormal` |
| `stok` | `s_normal` |
| `tahun` | `s_perobatan` |
| `framedvd` | `framegroupsoal` |
| `simpanDVD/ubahDVD/hapusDVD` | `simpanGroup/ubahGroup/hapusGroup` |
| DB `praktek_pbo2` | DB `2410010199_skrining_kesehatan_mental_remaja` |

Label "Skor Abnormal / Normal / Perobatan" diambil dari nama kolom `s_abnormal`, `s_normal`, `s_perobatan`. Artikel tidak menjelaskan arti kolom ini; mohon dicek ke makna yang Anda maksud.

## 3. Perbaikan kecil di luar penggantian nama
Ini kesalahan pada kode asli yang membuat tambah/ubah/hapus tidak bisa bekerja. Semuanya diberi komentar `// PERBAIKAN` di kode. Jika dosen ingin kode asli apa adanya, bagian ini bisa dikembalikan.
- `crud.ubahGroup`: parameter ke-1 pada kode asli diisi `kode`, bukan nama, sehingga kolom nama ikut berubah menjadi kode.
- Tombol **hapus** pada kode asli belum punya event handler. Ditambahkan `jButton8ActionPerformed` (dan di `.form`) mengikuti pola tombol lain. Pesan galat hapus kini ditampilkan (mis. group masih dipakai `bank_soal` karena foreign key).
- Validasi tombol simpan memakai `}if(` sehingga kode kosong tetap lolos; diganti `}else if(`.
- `tampilData...`: `setModel` berada di dalam loop, sehingga tabel kosong tidak pernah tampil dengan header kolom; dipindah ke luar loop. Tabel juga dimuat ulang setelah simpan/ubah/hapus.
- `Praktekpbo2.main`: kode asli menyisipkan data contoh `simpanDVD("001","Data",...)` setiap dijalankan dan form utama dinonaktifkan; kini langsung membuka `frameutama`.
- `build/classes` dan `dist/praktek_pbo2.jar` lama (hasil kompilasi kode DVD) dihapus; NetBeans membuatnya lagi saat Build.

## 4. Metode AHP: belum diimplementasikan, butuh keputusan Anda
Artikel hanya menjelaskan AHP secara teori. Artikel **tidak** memuat kriteria, alternatif, bobot, matriks perbandingan berpasangan, atau contoh hitungan. Tabel di database juga kosong (belum ada soal maupun nilai ambang). Sesuai aturan agar tidak mengarang angka, perhitungan AHP tidak dibuat. Yang masih dibutuhkan:
1. Daftar kriteria (misalnya kelompok soal/instrumen apa saja) dan alternatif hasil (sehat / tidak sehat, atau abnormal / normal / perlu perobatan).
2. Nilai perbandingan berpasangan (skala Saaty 1–9) dari sumber yang sah (instrumen baku atau tenaga ahli).
3. Arti kolom `nilai_a/b/c` di `bank_soal` dan `s_abnormal/s_normal/s_perobatan` di `group_soal`, serta isi bank soal.
Setelah itu AHP dapat ditambahkan sebagai class baru di package `konfigdb` dengan pola yang sama.

Skrining ini adalah deteksi awal, **bukan diagnosis medis**; hasilnya tidak menggantikan pemeriksaan tenaga profesional.

## 5. Status pengujian
Dilakukan: kompilasi seluruh kode tanpa galat (JDK 21, `--release 21`); form dibuka di layar virtual (label, judul, tabel, 3 tombol punya handler); query simpan/cari/ubah/hapus diuji dengan koneksi JDBC tiruan untuk memastikan SQL dan urutan parameter sesuai kolom.

**Belum** dilakukan: koneksi dan CRUD ke MySQL/MariaDB sungguhan, serta pembukaan di NetBeans dengan JDK 25 (tidak tersedia di lingkungan pengerjaan). Mohon uji sekali di komputer Anda. Jika muncul "Communications link failure", pastikan MySQL menyala di port 3306.
Catatan: `Connector/J 5.1.23` (dari proyek dosen) cukup tua; jika gagal login ke MariaDB 10.4, hapus jar 5.1.23 dari classpath dan ganti `com.mysql.jdbc.Driver` dengan `com.mysql.cj.jdbc.Driver` di `crud.java`.
