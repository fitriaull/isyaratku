# 🤟 Isyaratku

**Aplikasi edukasi belajar abjad BISINDO (Bahasa Isyarat Indonesia) berbasis gamifikasi**, dibuat dengan Flutter. Belajar huruf A–Z jadi lebih seru lewat jalur belajar bertingkat, kuis, XP, nyawa, streak, dan maskot kucing bernama **Mochi** 🐱.

---

## ✨ Fitur

| Fitur | Deskripsi |
|-------|-----------|
| 🔐 **Daftar & Masuk** | Registrasi akun baru dan login dengan validasi form (nama, email, kata sandi). |
| 🗺️ **Jalur Belajar** | 26 huruf dibagi menjadi 5 unit/modul dengan jalur berkelok ala Duolingo. |
| 📖 **Detail Huruf** | Gambar isyarat tangan, posisi jari, arah & gerakan, serta tips dari Mochi. Tandai selesai untuk +10 XP. |
| 🎮 **Kuis Kilat** | Tebak huruf dari gestur. Jawaban benar +20 XP, salah mengurangi nyawa. |
| 📚 **Kamus Saku A–Z** | Cari huruf berdasarkan nama atau posisi jari, dengan filter per modul. |
| 👤 **Profil** | Avatar, nama, level & gelar, bar XP, statistik, progres per modul, lencana, edit profil, dan ubah kata sandi. |
| 🏅 **Lencana** | Lencana terbuka otomatis, misalnya *Langkah Pertama*, *Api Semangat*, dan *Jitu*. |

### Sistem Gamifikasi
- **XP & Level** – naik level setiap 100 XP (Pemula Semangat → Pelajar Rajin → Jago Isyarat → Master Isyarat).
- **Nyawa ❤️** – berkurang saat salah menjawab kuis, bisa dipulihkan.
- **Streak 🔥** – penanda konsistensi belajar.
- **Akurasi kuis 🎯** – dihitung dari jawaban benar dan salah.

---

## 📸 Tampilan

> Tambahkan screenshot aplikasi di sini.

| Login | Beranda | Profil |
|:-----:|:-------:|:------:|
| _(gambar)_ | _(gambar)_ | _(gambar)_ |

---

## 🛠️ Teknologi

- **Flutter** (Dart SDK `>=3.0.0 <4.0.0`)
- **Material 3**
- Tanpa package tambahan selain `cupertino_icons`
- Data disimpan di memori (static) melalui `IsyaratRepository`

---

## 📁 Struktur Proyek

```
lib/
├── main.dart                      # Entry point & tema aplikasi
├── data/
│   └── isyarat_repository.dart    # Data abjad, akun, statistik, dan logika bisnis
├── models/
│   └── huruf_isyarat.dart         # Model: AkunPengguna, MateriBelajar, HurufIsyarat, SoalKuis
├── screens/
│   ├── login_screen.dart          # Masuk & daftar
│   ├── home_screen.dart           # Beranda & jalur belajar
│   ├── detail_huruf_screen.dart   # Detail tiap huruf
│   ├── kuis_screen.dart           # Kuis interaktif
│   ├── kamus_screen.dart          # Kamus saku A–Z
│   └── profile_screen.dart        # Profil pengguna
└── widgets/
    ├── duo_widgets.dart           # Tombol 3D, kartu, maskot, avatar, progress bar
    └── isyarat_visual.dart        # Potongan gambar isyarat dari assets/abjad.jpeg
assets/
└── abjad.jpeg                     # Sprite sheet isyarat tangan A–Z
```

---

## 🧠 Konsep Pemrograman yang Diterapkan

- **OOP**: *Abstraction* (`MateriBelajar`), *Inheritance* (`HurufIsyarat extends MateriBelajar`), dan *Polymorphism* (`infoSingkat()`).
- **Null-safety**: variabel nullable dan operator `??`.
- **Struktur data**: `Map` (akun & statistik), `Set` (huruf dikuasai), `List` (katalog abjad & soal kuis).
- **Validasi form** dan pemisahan logika bisnis dari tampilan.

---

## 🚀 Cara Menjalankan

### Prasyarat
- [Flutter SDK](https://docs.flutter.dev/get-started/install) terpasang
- Emulator Android, perangkat fisik, atau Chrome

### Langkah

```bash
# 1. Clone repository
git clone <url-repository-kamu>
cd isyaratku

# 2. Ambil dependensi
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

### Build APK (Android)

```powershell
flutter build apk --debug
& "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" install -r --no-streaming "build\app\outputs\flutter-apk\app-debug.apk"
```

---

## 🔑 Akun Demo

| Email | Kata Sandi |
|-------|-----------|
| `fitri@isyaratku.id` | `123456` |

Atau tekan tombol **Isi Otomatis Akun Demo** di halaman login.

> ⚠️ Data akun, XP, dan progres belum disimpan permanen, jadi akan kembali ke awal setiap aplikasi dijalankan ulang.

---

## 🗓️ Rencana Pengembangan

- [ ] Penyimpanan data permanen (`shared_preferences` atau database)
- [ ] Mode latihan dengan kamera
- [ ] Kosakata dan kata dasar BISINDO
- [ ] Papan peringkat antarpengguna

---

## 👥 Tim Pengembang

| Nama | Peran |
|------|-------|
| Ega Silfhia | 24552011313 | Pengembang fitur lanjutan : fitur profil pengguna, navbar dan tampilan antarmuka (UI)
| Fitri Aulia | 24552011318 | Membangun aplikasi: jalur belajar, kuis, dan kamus |

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan edukasi. Tambahkan lisensi yang sesuai jika akan dipublikasikan.
