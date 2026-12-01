# SatuRuang

## Login Google

Halaman login bertukar Google ID token ke endpoint `POST /auth/google` pada
[Google Auth Service](https://googleservice.nxt.my.id/docs). Refresh token
disimpan di secure storage. Saat aplikasi dibuka, pengguna tetap berada di
halaman awal; tombol Masuk membuka halaman login Google alih-alih melewati login
dan langsung membuka dashboard dari sesi tersimpan.
Form email/password tetap tampil, tetapi dinonaktifkan karena service saat ini
hanya menyediakan login Google.

API domain SatuRuang
([dokumentasi](https://saturuang.nxt.my.id/docs)) terpisah dari Auth Service
dan dipakai untuk data event, tugas, profil, dan lainnya setelah login.
Setelah login Google, aplikasi memeriksa profil pada API domain SatuRuang.
Profil yang belum lengkap diarahkan ke form Nama Lengkap dan Nomor HP; data
disimpan melalui `PATCH /users/me`. Profil yang sudah lengkap langsung menuju
dashboard. `lib/config.dart` mendefinisikan URL kedua service.

Untuk mengganti URL Auth Service atau Web OAuth Client ID saat menjalankan app:

```shell
flutter run --dart-define="AUTH_API_BASE_URL=https://your-auth-service/api/v1" --dart-define="GOOGLE_WEB_CLIENT_ID=your-web-client-id.apps.googleusercontent.com"
```

Daftarkan OAuth Android client di Google Cloud dengan package name
`com.syaharani.saturuang` dan SHA-1 signing certificate yang dipakai untuk
menjalankan/build aplikasi. Untuk web, tambahkan origin aplikasi ke daftar
authorized JavaScript origins. Web Client ID yang dipakai harus sama dengan
audience yang dikonfigurasi pada backend.