import '../models/huruf_isyarat.dart';

class IsyaratRepository {
  static String namaPengguna = 'Fitri Aulia';
  static String emailAktif = 'fitri@isyaratku.id';

  // ===== FITUR PROFIL =====
  static String avatarAktif = '🐱';
  static final Map<String, String> avatarAkun = {'fitri@isyaratku.id': '🐱'};
  static const List<String> pilihanAvatar = [
    '🐱', '🐶', '🦊', '🐼', '🐰', '🦁', '🐯', '🐸', '🐧', '🦄',
  ];

  // Struktur Data Map: Menyimpan daftar akun terdaftar
  static final Map<String, AkunPengguna> daftarAkun = {
    'fitri@isyaratku.id': AkunPengguna(
      nama: 'Fitri Aulia',
      email: 'fitri@isyaratku.id',
      password: '123456',
    ),
  };

  // Struktur Data Map: Menyimpan status gamifikasi pengguna
  static final Map<String, int> statistikUser = {
    'xp': 120,
    'nyawa': 3,
    'streak': 7,
    'benar': 0,
    'salah': 0,
  };

  // Struktur Data Set: Menyimpan huruf unik yang sudah selesai dipelajari
  static final Set<String> hurufDikuasai = {'A'};

  // Struktur Data List: Katalog Lengkap Abjad BISINDO (A - Z)
  static final List<HurufIsyarat> daftarAbjad = [
    // MODUL 1: A - E
    HurufIsyarat(
      huruf: 'A',
      kelompok: 'Modul 1 • Huruf A - E',
      posisiJari: 'Tangan mengepal rapat, ibu jari tegak menempel di samping jari telunjuk.',
      gerakanTangan: 'Statis (diam) menghadap ke depan sejajar bahu.',
      warnaHex: 0xFF10B981,
      tipsTambahan: 'Jangan melipat ibu jari ke depan kepalan agar tidak tertukar dengan huruf S.',
    ),
    HurufIsyarat(
      huruf: 'B',
      kelompok: 'Modul 1 • Huruf A - E',
      posisiJari: 'Empat jari lurus rapat ke atas, ibu jari dilipat melintang di telapak.',
      gerakanTangan: 'Statis dengan telapak tangan menghadap lawan bicara.',
      warnaHex: 0xFF10B981,
    ),
    HurufIsyarat(
      huruf: 'C',
      kelompok: 'Modul 1 • Huruf A - E',
      posisiJari: 'Seluruh jari dan ibu jari melengkung setengah lingkaran menyerupai huruf C.',
      gerakanTangan: 'Statis dengan posisi tangan sedikit miring ke samping.',
      warnaHex: 0xFF10B981,
      tipsTambahan: 'Pastikan celah lengkungan terbuka jelas ke arah lawan bicara.',
    ),
    HurufIsyarat(
      huruf: 'D',
      kelompok: 'Modul 1 • Huruf A - E',
      posisiJari: 'Jari telunjuk lurus ke atas, tiga jari lainnya melingkar menyentuh ibu jari.',
      gerakanTangan: 'Statis membentuk lingkaran kecil di bagian bawah telunjuk.',
      warnaHex: 0xFF10B981,
    ),
    HurufIsyarat(
      huruf: 'E',
      kelompok: 'Modul 1 • Huruf A - E',
      posisiJari: 'Keempat jari ditekuk rapat ke bawah, ibu jari dilipat di bawah ujung jari.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFF10B981,
    ),

    // MODUL 2: F - J
    HurufIsyarat(
      huruf: 'F',
      kelompok: 'Modul 2 • Huruf F - J',
      posisiJari: 'Ujung telunjuk dan ibu jari bertemu membentuk lingkaran, tiga jari lain tegak.',
      gerakanTangan: 'Statis menyerupai isyarat lingkaran terbuka.',
      warnaHex: 0xFF0EA5E9,
    ),
    HurufIsyarat(
      huruf: 'G',
      kelompok: 'Modul 2 • Huruf F - J',
      posisiJari: 'Telunjuk dan ibu jari menunjuk sejajar horizontal ke samping.',
      gerakanTangan: 'Statis dengan punggung tangan menghadap ke depan.',
      warnaHex: 0xFF0EA5E9,
    ),
    HurufIsyarat(
      huruf: 'H',
      kelompok: 'Modul 2 • Huruf F - J',
      posisiJari: 'Jari telunjuk dan jari tengah diluruskan berdampingan ke samping.',
      gerakanTangan: 'Statis horizontal.',
      warnaHex: 0xFF0EA5E9,
    ),
    HurufIsyarat(
      huruf: 'I',
      kelompok: 'Modul 2 • Huruf F - J',
      posisiJari: 'Jari kelingking diangkat lurus ke atas, keempat jari lainnya mengepal.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFF0EA5E9,
    ),
    HurufIsyarat(
      huruf: 'J',
      kelompok: 'Modul 2 • Huruf F - J',
      posisiJari: 'Jari kelingking tegak lalu digerakkan melengkung ke bawah.',
      gerakanTangan: 'Dinamis menggambar pola huruf J di udara.',
      warnaHex: 0xFF0EA5E9,
      tipsTambahan: 'Huruf J menggunakan gerakan mengayun dari atas ke bawah.',
    ),

    // MODUL 3: K - O
    HurufIsyarat(
      huruf: 'K',
      kelompok: 'Modul 3 • Huruf K - O',
      posisiJari: 'Telunjuk dan jari tengah terbuka membentuk huruf V dengan ibu jari di tengahnya.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFF8B5CF6,
    ),
    HurufIsyarat(
      huruf: 'L',
      kelompok: 'Modul 3 • Huruf K - O',
      posisiJari: 'Jari telunjuk tegak ke atas dan ibu jari terentang ke samping membentuk sudut 90 derajat.',
      gerakanTangan: 'Statis menyerupai bentuk huruf L.',
      warnaHex: 0xFF8B5CF6,
    ),
    HurufIsyarat(
      huruf: 'M',
      kelompok: 'Modul 3 • Huruf K - O',
      posisiJari: 'Tiga jari (telunjuk, tengah, manis) dilipat ke depan menutupi ibu jari.',
      gerakanTangan: 'Statis dengan punggung jari menghadap ke depan.',
      warnaHex: 0xFF8B5CF6,
    ),
    HurufIsyarat(
      huruf: 'N',
      kelompok: 'Modul 3 • Huruf K - O',
      posisiJari: 'Dua jari (telunjuk dan tengah) dilipat ke depan menutupi ibu jari.',
      gerakanTangan: 'Statis menyerupai dua lengkungan huruf N.',
      warnaHex: 0xFF8B5CF6,
    ),
    HurufIsyarat(
      huruf: 'O',
      kelompok: 'Modul 3 • Huruf K - O',
      posisiJari: 'Semua ujung jari melengkung dan bertemu dengan ujung ibu jari membentuk lingkaran.',
      gerakanTangan: 'Statis membentuk huruf O.',
      warnaHex: 0xFF8B5CF6,
    ),

    // MODUL 4: P - T
    HurufIsyarat(
      huruf: 'P',
      kelompok: 'Modul 4 • Huruf P - T',
      posisiJari: 'Telunjuk menunjuk ke depan bawah, jari tengah ditekuk menyentuh ibu jari.',
      gerakanTangan: 'Statis dengan pergelangan tangan sedikit menunduk.',
      warnaHex: 0xFFF59E0B,
    ),
    HurufIsyarat(
      huruf: 'Q',
      kelompok: 'Modul 4 • Huruf P - T',
      posisiJari: 'Telunjuk dan ibu jari mengarah ke bawah membentuk capit terbuka.',
      gerakanTangan: 'Statis menghadap ke bawah.',
      warnaHex: 0xFFF59E0B,
    ),
    HurufIsyarat(
      huruf: 'R',
      kelompok: 'Modul 4 • Huruf P - T',
      posisiJari: 'Jari telunjuk dan jari tengah diluruskan ke atas dalam posisi menyilang.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFF59E0B,
    ),
    HurufIsyarat(
      huruf: 'S',
      kelompok: 'Modul 4 • Huruf P - T',
      posisiJari: 'Tangan mengepal penuh dengan ibu jari melintang di depan jari-jari.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFF59E0B,
      tipsTambahan: 'Bedakan dengan huruf A: pada huruf S ibu jari berada di depan kepalan.',
    ),
    HurufIsyarat(
      huruf: 'T',
      kelompok: 'Modul 4 • Huruf P - T',
      posisiJari: 'Tangan mengepal dengan ibu jari diselipkan di antara jari telunjuk dan jari tengah.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFF59E0B,
    ),

    // MODUL 5: U - Z
    HurufIsyarat(
      huruf: 'U',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Jari telunjuk dan jari tengah diluruskan rapat tegak ke atas.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFEC4899,
    ),
    HurufIsyarat(
      huruf: 'V',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Jari telunjuk dan jari tengah tegak terbuka membentuk huruf V.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFEC4899,
    ),
    HurufIsyarat(
      huruf: 'W',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Tiga jari (telunjuk, tengah, manis) tegak terbuka ke atas menyerupai huruf W.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFEC4899,
    ),
    HurufIsyarat(
      huruf: 'X',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Jari telunjuk ditekuk setengah menyerupai kait, jari lainnya mengepal.',
      gerakanTangan: 'Statis dengan posisi sedikit menyamping.',
      warnaHex: 0xFFEC4899,
    ),
    HurufIsyarat(
      huruf: 'Y',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Ibu jari dan jari kelingking terentang keluar, tiga jari tengah dilipat.',
      gerakanTangan: 'Statis menghadap ke depan.',
      warnaHex: 0xFFEC4899,
    ),
    HurufIsyarat(
      huruf: 'Z',
      kelompok: 'Modul 5 • Huruf U - Z',
      posisiJari: 'Jari telunjuk menunjuk ke depan lalu digerakkan membentuk garis zig-zag huruf Z.',
      gerakanTangan: 'Dinamis menggambar pola huruf Z di udara.',
      warnaHex: 0xFFEC4899,
      tipsTambahan: 'Gerakkan telunjuk secara horizontal, diagonal ke bawah, lalu horizontal lagi.',
    ),
  ];

  // Daftar soal kuis pilihan ganda (mencakup huruf A - Z)
  static List<SoalKuis> getDaftarKuis() {
    return [
      SoalKuis(
        targetHuruf: daftarAbjad[0], // A
        pertanyaan: 'Perhatikan foto posisi jari di atas. Huruf BISINDO apakah ini?',
        pilihanJawaban: ['A', 'S', 'E', 'M'],
        jawabanBenar: 'A',
      ),
      SoalKuis(
        targetHuruf: daftarAbjad[2], // C
        pertanyaan: 'Seluruh jari dan ibu jari melengkung terbuka seperti gambar melambangkan huruf...',
        pilihanJawaban: ['D', 'C', 'O', 'G'],
        jawabanBenar: 'C',
      ),
      SoalKuis(
        targetHuruf: daftarAbjad[11], // L
        pertanyaan: 'Telunjuk tegak ke atas dan ibu jari terentang ke samping membentuk huruf...',
        pilihanJawaban: ['K', 'L', 'Y', 'P'],
        jawabanBenar: 'L',
      ),
      SoalKuis(
        targetHuruf: daftarAbjad[21], // V
        pertanyaan: 'Dua jari (telunjuk dan tengah) tegak terbuka ke atas adalah gestur huruf...',
        pilihanJawaban: ['U', 'W', 'V', 'R'],
        jawabanBenar: 'V',
      ),
      SoalKuis(
        targetHuruf: daftarAbjad[24], // Y
        pertanyaan: 'Ibu jari dan kelingking terentang sementara tiga jari tengah dilipat adalah huruf...',
        pilihanJawaban: ['I', 'J', 'W', 'Y'],
        jawabanBenar: 'Y',
      ),
      SoalKuis(
        targetHuruf: daftarAbjad[25], // Z
        pertanyaan: 'Jari telunjuk bergerak membentuk pola zig-zag di udara melambangkan huruf...',
        pilihanJawaban: ['X', 'Z', 'N', 'T'],
        jawabanBenar: 'Z',
      ),
    ];
  }

  // Validasi Form Input
  static String? validasiNama(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Nama lengkap wajib diisi';
    }
    if (nilai.trim().length < 3) {
      return 'Nama minimal 3 karakter';
    }
    return null;
  }

  static String? validasiEmail(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Email wajib diisi';
    }
    if (!nilai.contains('@') || !nilai.contains('.')) {
      return 'Format email tidak valid (contoh: nama@email.com)';
    }
    return null;
  }

  static String? validasiPassword(String? nilai) {
    if (nilai == null || nilai.isEmpty) {
      return 'Kata sandi wajib diisi';
    }
    if (nilai.length < 6) {
      return 'Kata sandi minimal 6 karakter';
    }
    return null;
  }

  // Logika Bisnis: Registrasi Akun Baru
  static String? daftarAkunBaru({
    required String nama,
    required String email,
    required String password,
  }) {
    final keyEmail = email.trim().toLowerCase();
    if (daftarAkun.containsKey(keyEmail)) {
      return 'Email sudah terdaftar. Silakan pindah ke tab Masuk.';
    }
    daftarAkun[keyEmail] = AkunPengguna(
      nama: nama.trim(),
      email: keyEmail,
      password: password,
    );
    namaPengguna = nama.trim();
    emailAktif = keyEmail;
    avatarAkun[keyEmail] = '🐱';
    avatarAktif = '🐱';
    return null;
  }

  // Logika Bisnis: Autentikasi Masuk (Login)
  static bool loginAkun({
    required String email,
    required String password,
  }) {
    final keyEmail = email.trim().toLowerCase();
    final akun = daftarAkun[keyEmail];
    if (akun != null && akun.password == password) {
      namaPengguna = akun.nama;
      emailAktif = akun.email;
      avatarAktif = avatarAkun[akun.email] ?? '🐱';
      return true;
    }
    return false;
  }

  // Logika Bisnis: Pencarian / Filter Kamus Saku
  static List<HurufIsyarat> cariAbjad(String keyword, {String kategori = 'Semua'}) {
    return daftarAbjad.where((item) {
      final cocokKategori = kategori == 'Semua' || item.kelompok.contains(kategori);
      if (!cocokKategori) return false;
      if (keyword.trim().isEmpty) return true;
      final kataKunci = keyword.toLowerCase();
      return item.huruf.toLowerCase().contains(kataKunci) ||
          item.kelompok.toLowerCase().contains(kataKunci) ||
          item.posisiJari.toLowerCase().contains(kataKunci);
    }).toList();
  }

  // Logika Bisnis: Mencatat progres modul & menambah XP
  static bool tandaiSelesai(String huruf) {
    final baruDikuasai = hurufDikuasai.add(huruf);
    if (baruDikuasai) {
      statistikUser['xp'] = (statistikUser['xp'] ?? 0) + 10;
    }
    return baruDikuasai;
  }

  // Logika Bisnis: Kalkulasi jawaban kuis (XP & pengurangan nyawa)
  static bool prosesJawabanKuis(SoalKuis soal, String jawabanUser) {
    if (soal.cekJawaban(jawabanUser)) {
      statistikUser['xp'] = (statistikUser['xp'] ?? 0) + 20;
      statistikUser['benar'] = (statistikUser['benar'] ?? 0) + 1;
      return true;
    } else {
      statistikUser['salah'] = (statistikUser['salah'] ?? 0) + 1;
      final sisa = (statistikUser['nyawa'] ?? 3) - 1;
      statistikUser['nyawa'] = sisa < 0 ? 0 : sisa;
      return false;
    }
  }

  static void pulihkanNyawa() {
    statistikUser['nyawa'] = 3;
  }

  // ===== LOGIKA PROFIL =====
  static int get level => (statistikUser['xp'] ?? 0) ~/ 100 + 1;
  static int get xpDalamLevel => (statistikUser['xp'] ?? 0) % 100;

  static String get gelar {
    final l = level;
    if (l >= 10) return 'Master Isyarat';
    if (l >= 6) return 'Jago Isyarat';
    if (l >= 3) return 'Pelajar Rajin';
    return 'Pemula Semangat';
  }

  static String get akurasiKuis {
    final b = statistikUser['benar'] ?? 0;
    final s = statistikUser['salah'] ?? 0;
    if (b + s == 0) return '-';
    return '${(b * 100 / (b + s)).round()}%';
  }

  static int totalHurufModul(int modul) =>
      daftarAbjad.where((h) => h.kelompok.startsWith('Modul $modul')).length;

  static int dikuasaiHurufModul(int modul) => daftarAbjad
      .where((h) => h.kelompok.startsWith('Modul $modul') && hurufDikuasai.contains(h.huruf))
      .length;

  static String? perbaruiProfil({required String nama, required String avatar}) {
    final error = validasiNama(nama);
    if (error != null) return error;
    final akun = daftarAkun[emailAktif];
    if (akun != null) {
      daftarAkun[emailAktif] = AkunPengguna(
        nama: nama.trim(),
        email: akun.email,
        password: akun.password,
      );
    }
    namaPengguna = nama.trim();
    avatarAktif = avatar;
    avatarAkun[emailAktif] = avatar;
    return null;
  }

  static String? ubahPassword({required String lama, required String baru}) {
    final akun = daftarAkun[emailAktif];
    if (akun == null) return 'Akun tidak ditemukan.';
    if (akun.password != lama) return 'Kata sandi lama salah.';
    final error = validasiPassword(baru);
    if (error != null) return error;
    daftarAkun[emailAktif] = AkunPengguna(
      nama: akun.nama,
      email: akun.email,
      password: baru,
    );
    return null;
  }

  static List<Lencana> daftarLencana() {
    final xp = statistikUser['xp'] ?? 0;
    final streak = statistikUser['streak'] ?? 0;
    final benar = statistikUser['benar'] ?? 0;
    return [
      Lencana('🌱', 'Langkah Pertama', 'Kuasai 1 huruf', hurufDikuasai.isNotEmpty),
      Lencana('📚', 'Rajin Belajar', 'Kuasai 10 huruf', hurufDikuasai.length >= 10),
      Lencana('🏆', 'Sang Juara', 'Kuasai semua huruf', hurufDikuasai.length >= daftarAbjad.length),
      Lencana('🔥', 'Api Semangat', 'Streak 7 hari', streak >= 7),
      Lencana('⚡', 'Kolektor XP', 'Kumpulkan 500 XP', xp >= 500),
      Lencana('🎯', 'Jitu', 'Jawab 5 kuis benar', benar >= 5),
    ];
  }
}

class Lencana {
  final String emoji;
  final String judul;
  final String deskripsi;
  final bool terbuka;
  const Lencana(this.emoji, this.judul, this.deskripsi, this.terbuka);
}