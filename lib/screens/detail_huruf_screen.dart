import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../models/huruf_isyarat.dart';
import '../widgets/duo_widgets.dart';
import '../widgets/isyarat_visual.dart';

class DetailHurufScreen extends StatelessWidget {
  final HurufIsyarat hurufData;

  const DetailHurufScreen({super.key, required this.hurufData});

  @override
  Widget build(BuildContext context) {
    final sudahDikuasai = IsyaratRepository.hurufDikuasai.contains(hurufData.huruf);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Belajar Huruf "${hurufData.huruf}"',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF58CC02),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Kartu Utama Foto Tangan 3D
            DuoCard(
              color: const Color(0xFFF7FBF2),
              borderColor: const Color(0xFFB8E986),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  IsyaratVisual(huruf: hurufData.huruf, size: 140),
                  const SizedBox(height: 12),
                  Text(
                    'Huruf "${hurufData.huruf}"',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF3E8E00),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFFBE6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      hurufData.kelompok,
                      style: const TextStyle(
                        color: Color(0xFF3E8E00),
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Kartu Posisi Jari & Gerakan
            DuoCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1F5FE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.pan_tool_alt_rounded, color: Color(0xFF1CB0F6)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Posisi Jari',
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hurufData.posisiJari,
                          style: const TextStyle(fontSize: 13.5, color: Color(0xFF3C3C3C)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            DuoCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF4D6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.sync_alt_rounded, color: Color(0xFFFF9600)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Arah & Gerakan',
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hurufData.gerakanTangan,
                          style: const TextStyle(fontSize: 13.5, color: Color(0xFF3C3C3C)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tips dari Maskot Kiko dalam Balon Dialog
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const DuoMascot(size: 64, happy: true),
                const SizedBox(width: 10),
                Expanded(
                  child: DuoSpeechBubble(
                    color: const Color(0xFFF3E8FF),
                    borderColor: const Color(0xFFD8B4FE),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '💡 Tips dari Kiko:',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                            color: Color(0xFF7E22CE),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          hurufData.dapatkanTips(),
                          style: const TextStyle(fontSize: 12.5, color: Color(0xFF3C3C3C)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
          child: DuoButton(
            text: sudahDikuasai ? 'SUDAH DIKUASAI (KEMBALI)' : 'AKU SUDAH PAHAM! (+10 XP)',
            icon: sudahDikuasai ? Icons.check_circle_rounded : Icons.stars_rounded,
            onPressed: () {
              final baru = IsyaratRepository.tandaiSelesai(hurufData.huruf);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF58CC02),
                  content: Text(
                    baru
                        ? 'Keren! Huruf ${hurufData.huruf} berhasil dikuasai (+10 XP) 🎉'
                        : 'Huruf ${hurufData.huruf} sudah pernah kamu kuasai!',
                  ),
                ),
              );
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}