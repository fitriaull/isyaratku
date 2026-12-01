import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../widgets/duo_widgets.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _snack(String pesan, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        backgroundColor: error ? const Color(0xFFFF4B4B) : const Color(0xFF58CC02),
      ),
    );
  }

  Future<void> _editProfil() async {
    final namaCtrl = TextEditingController(text: IsyaratRepository.namaPengguna);
    String avatarDipilih = IsyaratRepository.avatarAktif;
    String? errorNama;

    final disimpan = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            return Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 44,
                        height: 5,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5E5E5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Edit Profil',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Color(0xFF2B2B2B)),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Pilih avatar',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF777777)),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: IsyaratRepository.pilihanAvatar.map((e) {
                        final aktif = e == avatarDipilih;
                        return GestureDetector(
                          onTap: () => setSheet(() => avatarDipilih = e),
                          child: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: aktif ? const Color(0xFFD7FFB8) : const Color(0xFFF7F7F7),
                              border: Border.all(
                                color: aktif ? const Color(0xFF58CC02) : const Color(0xFFE5E5E5),
                                width: 3,
                              ),
                            ),
                            child: Center(child: Text(e, style: const TextStyle(fontSize: 27))),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: namaCtrl,
                      decoration: InputDecoration(
                        labelText: 'Nama panggilan',
                        errorText: errorNama,
                        prefixIcon: const Icon(Icons.face_retouching_natural, color: Color(0xFF58CC02)),
                        filled: true,
                        fillColor: const Color(0xFFF7F7F7),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    DuoButton(
                      text: 'SIMPAN PERUBAHAN',
                      icon: Icons.check_rounded,
                      onPressed: () {
                        final err = IsyaratRepository.validasiNama(namaCtrl.text);
                        if (err != null) {
                          setSheet(() => errorNama = err);
                          return;
                        }
                        IsyaratRepository.perbaruiProfil(nama: namaCtrl.text, avatar: avatarDipilih);
                        Navigator.pop(ctx, true);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    namaCtrl.dispose();
    if (disimpan == true && mounted) {
      setState(() {});
      _snack('Profil berhasil diperbarui! ✨');
    }
  }

  Future<void> _ubahSandi() async {
    final lamaCtrl = TextEditingController();
    final baruCtrl = TextEditingController();
    String? pesanError;

    final berhasil = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialog) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
              title: const Text('Ubah Kata Sandi', style: TextStyle(fontWeight: FontWeight.w900)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: lamaCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Kata sandi lama'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: baruCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Kata sandi baru (min. 6)'),
                  ),
                  if (pesanError != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      pesanError!,
                      style: const TextStyle(color: Color(0xFFEA2B2B), fontWeight: FontWeight.w700, fontSize: 12.5),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Batal', style: TextStyle(color: Color(0xFF777777), fontWeight: FontWeight.w800)),
                ),
                TextButton(
                  onPressed: () {
                    final err = IsyaratRepository.ubahPassword(lama: lamaCtrl.text, baru: baruCtrl.text);
                    if (err != null) {
                      setDialog(() => pesanError = err);
                      return;
                    }
                    Navigator.pop(ctx, true);
                  },
                  child: const Text('Simpan', style: TextStyle(color: Color(0xFF1CB0F6), fontWeight: FontWeight.w900)),
                ),
              ],
            );
          },
        );
      },
    );

    lamaCtrl.dispose();
    baruCtrl.dispose();
    if (berhasil == true && mounted) _snack('Kata sandi berhasil diubah 🔒');
  }

  void _keluar() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final stat = IsyaratRepository.statistikUser;
    final xp = stat['xp'] ?? 0;
    final nyawa = stat['nyawa'] ?? 0;
    final streak = stat['streak'] ?? 0;
    final selesai = IsyaratRepository.hurufDikuasai.length;
    final total = IsyaratRepository.daftarAbjad.length;
    final lencana = IsyaratRepository.daftarLencana();
    final lencanaTerbuka = lencana.where((l) => l.terbuka).length;

    const modulWarna = [
      Color(0xFF58CC02),
      Color(0xFF1CB0F6),
      Color(0xFFCE82FF),
      Color(0xFFFF9600),
      Color(0xFFFF4B4B),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== Header gradasi + avatar =====
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 26),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF58CC02), Color(0xFF2FB36A), Color(0xFF1CB0F6)],
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                        ),
                        const Expanded(
                          child: Text(
                            'Profil Saya',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
                          ),
                        ),
                        IconButton(
                          onPressed: _editProfil,
                          tooltip: 'Edit profil',
                          icon: const Icon(Icons.edit_rounded, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    DuoAvatar(emoji: IsyaratRepository.avatarAktif, size: 96),
                    const SizedBox(height: 12),
                    Text(
                      IsyaratRepository.namaPengguna,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      IsyaratRepository.emailAktif,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '🎖️ ${IsyaratRepository.gelar} • Level ${IsyaratRepository.level}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        children: [
                          DuoProgressBar(
                            value: IsyaratRepository.xpDalamLevel / 100,
                            color: const Color(0xFFFFC800),
                            trackColor: Colors.white.withValues(alpha: 0.3),
                            height: 14,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${IsyaratRepository.xpDalamLevel}/100 XP menuju Level ${IsyaratRepository.level + 1}',
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.95), fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ===== Kartu statistik =====
                  Row(
                    children: [
                      Expanded(child: _statCard('🔥', '$streak', 'Streak Hari', const Color(0xFFFF9600), const Color(0xFFFFF4E0))),
                      const SizedBox(width: 10),
                      Expanded(child: _statCard('⚡', '$xp', 'Total XP', const Color(0xFFE5A400), const Color(0xFFFFF8D6))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _statCard('❤️', '$nyawa', 'Nyawa', const Color(0xFFFF4B4B), const Color(0xFFFFE8E8))),
                      const SizedBox(width: 10),
                      Expanded(child: _statCard('🎯', IsyaratRepository.akurasiKuis, 'Akurasi Kuis', const Color(0xFF1CB0F6), const Color(0xFFE1F5FE))),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ===== Progres per modul =====
                  const Text('Progres Belajar', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: Color(0xFF2B2B2B))),
                  const SizedBox(height: 4),
                  Text(
                    '$selesai dari $total huruf sudah kamu kuasai',
                    style: const TextStyle(fontSize: 12.5, color: Color(0xFF777777)),
                  ),
                  const SizedBox(height: 10),
                  DuoCard(
                    child: Column(
                      children: List.generate(5, (i) {
                        final modul = i + 1;
                        final ok = IsyaratRepository.dikuasaiHurufModul(modul);
                        final tot = IsyaratRepository.totalHurufModul(modul);
                        final nilai = tot == 0 ? 0.0 : ok / tot;
                        return Padding(
                          padding: EdgeInsets.only(bottom: i == 4 ? 0 : 14),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Modul $modul', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
                                  Text('$ok/$tot', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: modulWarna[i])),
                                ],
                              ),
                              const SizedBox(height: 6),
                              DuoProgressBar(value: nilai, color: modulWarna[i], height: 12),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ===== Lencana =====
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Lencana', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: Color(0xFF2B2B2B))),
                      Text('$lencanaTerbuka/${lencana.length}', style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFFF9600))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.85,
                    children: lencana.map(_badgeCard).toList(),
                  ),
                  const SizedBox(height: 20),

                  // ===== Pengaturan akun =====
                  const Text('Akun', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: Color(0xFF2B2B2B))),
                  const SizedBox(height: 10),
                  DuoCard(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    child: Column(
                      children: [
                        _menuTile(Icons.edit_rounded, 'Edit Profil', const Color(0xFF58CC02), _editProfil),
                        const Divider(height: 1, color: Color(0xFFF0F0F0)),
                        _menuTile(Icons.lock_rounded, 'Ubah Kata Sandi', const Color(0xFFFF9600), _ubahSandi),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  DuoButton(
                    text: 'KELUAR',
                    icon: Icons.logout_rounded,
                    color: const Color(0xFFFF4B4B),
                    shadowColor: const Color(0xFFD93636),
                    onPressed: _keluar,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String emoji, String nilai, String label, Color warna, Color bg) {
    return DuoCard(
      color: bg,
      borderColor: warna.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nilai, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19, color: warna)),
                Text(label, style: const TextStyle(fontSize: 11.5, color: Color(0xFF666666), fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badgeCard(Lencana l) {
    return DuoCard(
      color: l.terbuka ? const Color(0xFFFFF8D6) : const Color(0xFFF7F7F7),
      borderColor: l.terbuka ? const Color(0xFFFFC800) : const Color(0xFFE5E5E5),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Opacity(
            opacity: l.terbuka ? 1 : 0.3,
            child: Text(l.emoji, style: const TextStyle(fontSize: 30)),
          ),
          const SizedBox(height: 6),
          Text(
            l.judul,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 11.5,
              color: l.terbuka ? const Color(0xFF4A3200) : const Color(0xFFAFAFAF),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l.deskripsi,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 9.5, color: Color(0xFF888888)),
          ),
        ],
      ),
    );
  }

  Widget _menuTile(IconData icon, String judul, Color warna, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: warna.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: warna, size: 22),
      ),
      title: Text(judul, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFAFAFAF)),
    );
  }
}