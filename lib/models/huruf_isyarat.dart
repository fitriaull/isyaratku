// Model data akun pengguna untuk fitur Daftar & Masuk
class AkunPengguna {
  final String nama;
  final String email;
  final String password;

  AkunPengguna({
    required this.nama,
    required this.email,
    required this.password,
  });
}

// Abstract Class sebagai induk (Konsep OOP: Abstraction & Inheritance)
abstract class MateriBelajar {
  final String id;
  final String judul;
  final String? catatanTambahan; // Nullable variable (Null-Safety)

  MateriBelajar({
    required this.id,
    required this.judul,
    this.catatanTambahan,
  });

  // Method abstrak yang wajib di-override oleh subclass (Polymorphism)
  String infoSingkat();
}

// Class turunan untuk merepresentasikan setiap huruf abjad BISINDO
class HurufIsyarat extends MateriBelajar {
  final String huruf;
  final String kelompok;
  final String posisiJari;
  final String gerakanTangan;
  final int warnaHex;

  HurufIsyarat({
    required this.huruf,
    required this.kelompok,
    required this.posisiJari,
    required this.gerakanTangan,
    required this.warnaHex,
    String? tipsTambahan,
  }) : super(
          id: 'BISINDO_$huruf',
          judul: 'Abjad BISINDO - Huruf $huruf',
          catatanTambahan: tipsTambahan,
        );

  @override
  String infoSingkat() {
    return '$judul ($kelompok) • $posisiJari';
  }

  // Penerapan Null-Safety dengan operator ?? (nilai default jika null)
  String dapatkanTips() {
    return catatanTambahan ??
        'Pastikan arah telapak tangan menghadap ke depan dan posisi jari terlihat jelas.';
  }
}

// Model data untuk soal kuis interaktif
class SoalKuis {
  final HurufIsyarat targetHuruf;
  final String pertanyaan;
  final List<String> pilihanJawaban;
  final String jawabanBenar;

  SoalKuis({
    required this.targetHuruf,
    required this.pertanyaan,
    required this.pilihanJawaban,
    required this.jawabanBenar,
  });

  bool cekJawaban(String pilihanUser) {
    return pilihanUser == jawabanBenar;
  }
}