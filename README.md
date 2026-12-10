# Cinema Willy

Aplikasi pemesanan tiket bioskop dengan tema aurora gelap, dibuat dengan Flutter.
Berisi jelajah film, pemilihan jadwal & kursi, beberapa metode pembayaran (termasuk
QRIS dengan kode QR simulasi), serta e-ticket.

## Demo (GitHub Pages)

Setelah workflow pertama selesai, aplikasi bisa diakses di:

https://wilyssssss.github.io/Project-Flutter/

## Persyaratan

- Flutter **3.50.1** (stable) dengan Dart **3.14.0**
- Git

Cek versi yang terpasang:

```bash
flutter --version
```

## Menjalankan secara lokal

```bash
flutter pub get
flutter run           # pilih device (Android/iOS/desktop)
flutter run -d chrome # coba versi web
```

## Menjalankan pengujian

Selalu jalankan ini sebelum push agar kontribusi tidak error:

```bash
flutter analyze
flutter test
```

## Build web manual

```bash
flutter build web --release
# atau dengan base path untuk GitHub Pages (project page):
flutter build web --release --base-href "/Project-Flutter/"
```

Hasil build ada di `build/web/`.

## Deploy otomatis ke GitHub Pages

File workflow tersedia di `.github/workflows/deploy-web.yml`.
Setiap push ke branch `main` (atau `master`) akan otomatis:

1. `flutter pub get`
2. `flutter analyze`
3. `flutter build web`
4. upload + deploy ke GitHub Pages

Langkah sekali saja di GitHub:

1. Buka repo -> **Settings** -> **Pages**.
2. Pada **Build and deployment**, pilih **Source: GitHub Actions**.
3. Push ke `main`, lalu pantau proses di tab **Actions**.
4. Situs aktif di `https://<username>.github.io/<nama-repo>/`.

`--base-href` di workflow memakai nama repo secara otomatis, jadi aman jika repo
diganti nama (pastikan tetap memakai GitHub Pages project site).

## Struktur singkat

```
lib/
  main.dart              # entry point + tema background aurora
  data/catalog.dart      # data film, bioskop, promo, metode pembayaran
  models/                # model Movie, Ticket, PaymentMethod, Promo
  state/ticket_store.dart# state tiket & metode pembayaran
  screens/               # beranda, film, detail, booking, QRIS, tiket, profil
  widgets/               # kartu film, poster, promo, e-ticket, QR code
  theme/                 # warna & theme aplikasi
```

## Catatan

- Kode QRIS dibuat secara lokal (deterministik) untuk keperluan demo, bukan QRIS
  asli dan tidak terhubung ke payment gateway.
- Semua data bersifat statis di `lib/data/catalog.dart`.

## Kontribusi

1. Fork / clone repo.
2. Buat branch baru: `git checkout -b fitur-baru`.
3. Lakukan perubahan, lalu jalankan `flutter analyze` dan `flutter test`.
4. Commit, push, dan buka Pull Request.
