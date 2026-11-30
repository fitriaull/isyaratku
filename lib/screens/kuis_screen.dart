import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../models/huruf_isyarat.dart';
import '../widgets/duo_widgets.dart';
import '../widgets/isyarat_visual.dart';

class KuisScreen extends StatefulWidget {
  const KuisScreen({super.key});

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  final List<SoalKuis> _daftarSoal = IsyaratRepository.getDaftarKuis();
  int _indeksSoal = 0;
  int _skorBenar = 0;

  String? _pilihanUser;
  bool? _jawabanBenar;

  void _pilihOpsi(String opsi) {
    if (_jawabanBenar != null) return; // Sudah dijawab pada soal ini
    final soalSaatIni = _daftarSoal[_indeksSoal];
    final benar = IsyaratRepository.prosesJawabanKuis(soalSaatIni, opsi);

    setState(() {
      _pilihanUser = opsi;
      _jawabanBenar = benar;
      if (benar) _skorBenar++;
    });
  }

  void _lanjutSoal() {
    final sisaNyawa = IsyaratRepository.statistikUser['nyawa'] ?? 0;

    if (sisaNyawa <= 0) {
      _tampilkanRingkasan('Nyawa kamu habis! Yuk pulihkan nyawa untuk latihan lagi.');
    } else if (_indeksSoal < _daftarSoal.length - 1) {
      setState(() {
        _indeksSoal++;
        _pilihanUser = null;
        _jawabanBenar = null;
      });
    } else {
      _tampilkanRingkasan('Kuis Selesai! Kamu menjawab $_skorBenar dari ${_daftarSoal.length} soal dengan tepat!');
    }
  }

  void _tampilkanRingkasan(String pesan) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const DuoMascot(size: 84, happy: true),
              const SizedBox(height: 12),
              const Text(
                'Sesi Kuis Selesai! 🎉',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Color(0xFF58CC02)),
              ),
              const SizedBox(height: 8),
              Text(pesan, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 8),
              Text(
                'Total Poin: ⚡ ${IsyaratRepository.statistikUser['xp']} XP',
                style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFFF9600), fontSize: 15),
              ),
              const SizedBox(height: 18),
              if ((IsyaratRepository.statistikUser['nyawa'] ?? 0) <= 0) ...[
                DuoButton(
                  text: 'PULIHKAN 3 NYAWA ❤️',
                  color: const Color(0xFF1CB0F6),
                  shadowColor: const Color(0xFF1899D6),
                  onPressed: () {
                    setState(() {
                      IsyaratRepository.pulihkanNyawa();
                      _indeksSoal = 0;
                      _skorBenar = 0;
                      _pilihanUser = null;
                      _jawabanBenar = null;
                    });
                    Navigator.pop(ctx);
                  },
                ),
                const SizedBox(height: 8),
              ],
              DuoButton(
                text: 'KEMBALI KE BERANDA',
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final soal = _daftarSoal[_indeksSoal];
    final nyawa = IsyaratRepository.statistikUser['nyawa'] ?? 3;
    final progres = (_indeksSoal + (_jawabanBenar != null ? 1 : 0)) / _daftarSoal.length;
    final hurufLabels = ['A', 'B', 'C', 'D'];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header Kuis dengan Progress Bar ala Duolingo
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, color: Color(0xFFAFAFAF), size: 28),
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 16,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5E5E5),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: progres < 0.08 ? 0.08 : progres.clamp(0.0, 1.0),
                          child: Container(
                            height: 16,
                            decoration: BoxDecoration(
                              color: const Color(0xFF58CC02),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                height: 4,
                                margin: const EdgeInsets.fromLTRB(6, 3, 6, 0),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.45),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    children: [
                      const Text('❤️', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 4),
                      Text(
                        '$nyawa',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: Color(0xFFFF4B4B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Area Soal & Pilihan Jawaban
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Tebak huruf dari gestur ini!',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19, color: Color(0xFF2B2B2B)),
                    ),
                    const SizedBox(height: 12),

                    // Maskot Kiko + Balon Soal + Foto Tangan (Tanpa Bocoran Huruf)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DuoMascot(size: 64, happy: _jawabanBenar ?? true),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DuoSpeechBubble(
                            child: Column(
                              children: [
                                IsyaratVisual(
                                  huruf: soal.targetHuruf.huruf,
                                  size: 112,
                                  showLabel: false,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  soal.pertanyaan,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF3C3C3C),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Pilihan Jawaban 3D Tactile
                    ...List.generate(soal.pilihanJawaban.length, (i) {
                      final opsi = soal.pilihanJawaban[i];
                      final dipilih = _pilihanUser == opsi;
                      final adalahKunci = opsi == soal.jawabanBenar;

                      Color bgColor = Colors.white;
                      Color borderColor = const Color(0xFFE5E5E5);
                      Color textColor = const Color(0xFF3C3C3C);

                      if (_jawabanBenar != null) {
                        if (adalahKunci) {
                          bgColor = const Color(0xFFD7FFB8);
                          borderColor = const Color(0xFF58CC02);
                          textColor = const Color(0xFF3E8E00);
                        } else if (dipilih && !_jawabanBenar!) {
                          bgColor = const Color(0xFFFFDFE0);
                          borderColor = const Color(0xFFFF4B4B);
                          textColor = const Color(0xFFEA2B2B);
                        }
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: DuoCard(
                          color: bgColor,
                          borderColor: borderColor,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                          onTap: () => _pilihOpsi(opsi),
                          child: Row(
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: borderColor, width: 2),
                                ),
                                child: Center(
                                  child: Text(
                                    hurufLabels[i],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'Huruf $opsi',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w800,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Panel Feedback Bawah khas Duolingo setelah memilih jawaban
            if (_jawabanBenar != null)
              Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                decoration: BoxDecoration(
                  color: _jawabanBenar! ? const Color(0xFFD7FFB8) : const Color(0xFFFFDFE0),
                  border: Border(
                    top: BorderSide(
                      color: _jawabanBenar! ? const Color(0xFF58CC02) : const Color(0xFFFF4B4B),
                      width: 2,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _jawabanBenar! ? Icons.check_circle_rounded : Icons.cancel_rounded,
                          color: _jawabanBenar! ? const Color(0xFF58CC02) : const Color(0xFFFF4B4B),
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _jawabanBenar!
                                ? 'Luar biasa! (+20 XP) 🎉'
                                : 'Ups! Jawaban tepat: Huruf "${soal.jawabanBenar}"',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: _jawabanBenar! ? const Color(0xFF3E8E00) : const Color(0xFFEA2B2B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DuoButton(
                      text: 'LANJUTKAN',
                      color: _jawabanBenar! ? const Color(0xFF58CC02) : const Color(0xFFFF4B4B),
                      shadowColor: _jawabanBenar! ? const Color(0xFF46A302) : const Color(0xFFD93636),
                      onPressed: _lanjutSoal,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}