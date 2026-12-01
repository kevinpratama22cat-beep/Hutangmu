# HutangKu — Website Hutang Pelanggan

Versi awal aplikasi pencatatan hutang pelanggan. Website ini memakai GitHub Pages untuk file web dan Supabase untuk login serta database online.

## Fitur versi awal
- Login email/password dan pendaftaran akun pemilik
- Dashboard total sisa piutang, pembayaran, pelanggan, transaksi
- Tambah pelanggan
- Catat hutang pelanggan
- Catat pembayaran/cicilan dengan validasi agar tidak melebihi sisa hutang
- Status otomatis: Belum bayar, Dicicil, Lunas
- Pencarian pelanggan
- Riwayat pembayaran

## 1. Siapkan Supabase
1. Buka https://supabase.com/ lalu buat akun dan project baru.
2. Simpan password database project di tempat aman.
3. Buka **SQL Editor**, pilih **New query**.
4. Salin seluruh isi file `supabase.sql`, lalu klik **Run**.
5. Buka **Project Settings > API** (atau **Data API / API Keys**, sesuai tampilan).
6. Salin **Project URL** dan **anon/public key**. Jangan gunakan `service_role` key di website.

## 2. Hubungkan website
Buka `index.html` dan cari bagian:
```js
const SUPABASE_URL = "ISI_SUPABASE_PROJECT_URL";
const SUPABASE_ANON_KEY = "ISI_SUPABASE_ANON_KEY";
```
Ganti kedua nilai tersebut dengan Project URL dan anon/public key dari Supabase. Jangan pernah menaruh `service_role` key di HTML, JavaScript, GitHub, atau browser.

## 3. Buat akun pemilik
- Buka **Authentication > URL Configuration** di Supabase.
- Tambahkan alamat website GitHub Pages ke Site URL / Redirect URLs setelah website diterbitkan.
- Untuk penggunaan pribadi, kamu bisa menonaktifkan sign-up publik setelah akunmu berhasil dibuat: Authentication > Providers / Sign In settings, matikan pendaftaran baru (label bisa berbeda). Buat akun pertama lewat halaman aplikasi sebelum menonaktifkan pendaftaran.
- Aktifkan konfirmasi email bila diperlukan.

## 4. Terbitkan di GitHub Pages
1. Buat repository GitHub baru, misalnya `hutangku`.
2. Upload `index.html` dan (opsional) `supabase.sql`, `README.md`.
3. Repository > Settings > Pages.
4. Pilih **Deploy from a branch**, branch `main`, folder `/ (root)`, lalu Save.
5. Tunggu proses selesai; alamatnya biasanya `https://USERNAME.github.io/hutangku/`.
6. Tambahkan alamat itu ke Supabase Redirect URLs.

## Keamanan penting
- File website pada GitHub Pages bersifat publik; jangan taruh data pelanggan, password, atau kunci rahasia di file.
- Database dilindungi Row Level Security (RLS) dan setiap baris memakai `user_id`, sehingga pengguna yang login hanya dapat mengakses baris miliknya.
- Anon/public key memang digunakan di browser; keamanan data bergantung pada RLS. Jangan pernah gunakan `service_role` key di browser.
- Gunakan password unik yang kuat dan aktifkan MFA jika tersedia.
- Batasi/ matikan pendaftaran akun baru setelah akun pemilik dibuat.
- Backup data secara berkala. Jangan gunakan aplikasi ini untuk menyimpan data sensitif yang tidak diperlukan.

## Catatan versi
Ini adalah MVP awal. Sebelum dipakai untuk operasional penting, uji login, RLS, pencatatan hutang dan pembayaran dengan data percobaan. Fitur edit/hapus, export PDF/Excel, multi-user, dan pengingat otomatis belum disertakan.
