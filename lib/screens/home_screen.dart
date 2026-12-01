import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../models/huruf_isyarat.dart';
import '../widgets/duo_widgets.dart';
import '../widgets/isyarat_visual.dart';
import 'detail_huruf_screen.dart';
import 'kamus_screen.dart';
import 'kuis_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _refresh() => setState(() {});

  Future<void> _bukaProfil() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfileScreen()),
    );
    if (mounted) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final xp = IsyaratRepository.statistikUser['xp'] ?? 0;
    final nyawa = IsyaratRepository.statistikUser['nyawa'] ?? 3;
    final streak = IsyaratRepository.statistikUser['streak'] ?? 1;
    final selesai = IsyaratRepository.hurufDikuasai.length;
    final total = IsyaratRepository.daftarAbjad.length;
    final progres = total == 0 ? 0.0 : (selesai / total).clamp(0.0, 1.0);

    // Cari huruf pertama yang belum dikuasai untuk diberi label "MULAI!"
    String? hurufAktifBerikutnya;
    for (final item in IsyaratRepository.daftarAbjad) {
      if (!IsyaratRepository.hurufDikuasai.contains(item.huruf)) {
        hurufAktifBerikutnya = item.huruf;
        break;
      }
    }

    // Kelompokkan 26 huruf menjadi 5 Unit Duolingo
    final units = [
      {'judul': 'UNIT 1 • DASAR & VOKAL', 'sub': 'Huruf A sampai E', 'color': 0xFF58CC02, 'lip': 0xFF46A302, 'range': [0, 5]},
      {'judul': 'UNIT 2 • GESTUR HARIAN', 'sub': 'Huruf F sampai J', 'color': 0xFF1CB0F6, 'lip': 0xFF1899D6, 'range': [5, 10]},
      {'judul': 'UNIT 3 • POLA TENGAH', 'sub': 'Huruf K sampai O', 'color': 0xFFCE82FF, 'lip': 0xFFA55EEA, 'range': [10, 15]},
      {'judul': 'UNIT 4 • KOMBINASI JARI', 'sub': 'Huruf P sampai T', 'color': 0xFFFF9600, 'lip': 0xFFE07A00, 'range': [15, 20]},
      {'judul': 'UNIT 5 • TANTANGAN AKHIR', 'sub': 'Huruf U sampai Z', 'color': 0xFFFF4B4B, 'lip': 0xFFD93636, 'range': [20, 26]},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            // Header gradasi: avatar (buka profil) + statistik
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF58CC02), Color(0xFF2FB36A), Color(0xFF1CB0F6)],
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _bukaProfil,
                        child: DuoAvatar(emoji: IsyaratRepository.avatarAktif, size: 50),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Halo, ${IsyaratRepository.namaPengguna}! 👋',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${IsyaratRepository.gelar} • Level ${IsyaratRepository.level}',
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontWeight: FontWeight.w700, fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTopPill('🔥', '$streak hari', const Color(0xFFFF9600)),
                      _buildTopPill('⚡', '$xp XP', const Color(0xFFE5A400)),
                      _buildTopPill('❤️', '$nyawa', const Color(0xFFFF4B4B)),
                    ],
                  ),
                ],
              ),
            ),

            // Isi Utama Beranda
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Kartu progres + maskot
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFF7FBF2), Color(0xFFE6F7FF)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFD7F2BA), width: 2),
                        boxShadow: const [
                          BoxShadow(color: Color(0xFFD7F2BA), offset: Offset(0, 4), blurRadius: 0),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const DuoMascot(size: 62, happy: true),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Semangat belajar!',
                                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFF2B2B2B)),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Kamu sudah menguasai $selesai dari $total abjad BISINDO!',
                                      style: const TextStyle(fontSize: 12.5, color: Color(0xFF555555)),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${(progres * 100).round()}%',
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Color(0xFF3E8E00)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          DuoProgressBar(value: progres, height: 16),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 2 Tombol Cepat 3D (Kuis Kilat & Kamus Saku)
                    Row(
                      children: [
                        Expanded(
                          child: DuoButton(
                            text: 'KUIS KILAT',
                            icon: Icons.videogame_asset_rounded,
                            color: const Color(0xFFFFC800),
                            shadowColor: const Color(0xFFE5A400),
                            textColor: const Color(0xFF4A3200),
                            fontSize: 13.5,
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const KuisScreen()),
                              );
                              _refresh();
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DuoButton(
                            text: 'KAMUS A-Z',
                            icon: Icons.menu_book_rounded,
                            color: const Color(0xFF1CB0F6),
                            shadowColor: const Color(0xFF1899D6),
                            fontSize: 13.5,
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const KamusScreen()),
                              );
                              _refresh();
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Jalur Belajar Berkelok per Unit ala Duolingo
                    ...units.map((u) {
                      final range = u['range'] as List<int>;
                      final unitColor = Color(u['color'] as int);
                      final unitLip = Color(u['lip'] as int);
                      final items = IsyaratRepository.daftarAbjad.sublist(range[0], range[1]);

                      return Column(
                        children: [
                          // Banner Judul Unit 3D
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: unitColor,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: unitLip,
                                  offset: const Offset(0, 4),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        u['judul'] as String,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        u['sub'] as String,
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.92),
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(Icons.stars_rounded, color: Colors.white, size: 24),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Batu Loncatan Melingkar Zig-Zag (A - Z)
                          ...List.generate(items.length, (idx) {
                            final item = items[idx];
                            final sudah = IsyaratRepository.hurufDikuasai.contains(item.huruf);
                            final isCurrent = item.huruf == hurufAktifBerikutnya;

                            // Pola berkelok: tengah -> kiri -> tengah -> kanan
                            const offsets = [0.0, -48.0, 0.0, 48.0, 0.0];
                            final dx = offsets[idx % offsets.length];

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: Transform.translate(
                                offset: Offset(dx, 0),
                                child: _buildSteppingNode(
                                  item: item,
                                  sudah: sudah,
                                  isCurrent: isCurrent,
                                  unitColor: unitColor,
                                  unitLip: unitLip,
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: 8),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    Widget item(IconData icon, String label, Color color, VoidCallback onTap, {bool aktif = false}) {
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: aktif ? color.withValues(alpha: 0.16) : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: aktif ? color : const Color(0xFFAFAFAF), size: 26),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: aktif ? color : const Color(0xFFAFAFAF),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E5E5), width: 2)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            item(Icons.home_rounded, 'Belajar', const Color(0xFF58CC02), () {}, aktif: true),
            item(Icons.videogame_asset_rounded, 'Kuis', const Color(0xFFFFC800), () async {
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const KuisScreen()));
              _refresh();
            }),
            item(Icons.menu_book_rounded, 'Kamus', const Color(0xFF1CB0F6), () async {
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const KamusScreen()));
              _refresh();
            }),
            item(Icons.person_rounded, 'Profil', const Color(0xFFCE82FF), _bukaProfil),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPill(String emoji, String label, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 15)),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13.5, color: textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildSteppingNode({
    required HurufIsyarat item,
    required bool sudah,
    required bool isCurrent,
    required Color unitColor,
    required Color unitLip,
  }) {
    final ringColor = sudah ? const Color(0xFFFFC800) : unitColor;
    final lipColor = sudah ? const Color(0xFFE5A400) : unitLip;

    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailHurufScreen(hurufData: item)),
        );
        _refresh();
      },
      child: Column(
        children: [
          if (isCurrent)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: unitColor, width: 2),
                boxShadow: [
                  BoxShadow(color: unitColor.withValues(alpha: 0.25), offset: const Offset(0, 3)),
                ],
              ),
              child: Text(
                'MULAI!',
                style: TextStyle(
                  color: unitColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 11.5,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 82,
                height: 82,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ringColor,
                  boxShadow: [
                    BoxShadow(
                      color: lipColor,
                      offset: const Offset(0, 5),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Container(
                    color: Colors.white,
                    child: Center(
                      child: IsyaratVisual(huruf: item.huruf, size: 64, showLabel: false),
                    ),
                  ),
                ),
              ),
              // Lencana huruf di pojok kanan bawah lingkaran
              Positioned(
                right: -4,
                bottom: -2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: sudah ? const Color(0xFF58CC02) : const Color(0xFF2B2B2B),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item.huruf,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                      if (sudah) ...[
                        const SizedBox(width: 2),
                        const Icon(Icons.star_rounded, color: Color(0xFFFFC800), size: 13),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}