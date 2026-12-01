import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../widgets/duo_widgets.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isModeDaftar = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _isiAkunDemo() {
    setState(() {
      _isModeDaftar = false;
      _emailController.text = 'fitri@isyaratku.id';
      _passwordController.text = '123456';
    });
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    if (_isModeDaftar) {
      final errorMsg = IsyaratRepository.daftarAkunBaru(
        nama: _namaController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (errorMsg != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg), backgroundColor: const Color(0xFFFF4B4B)),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yeay! Akun berhasil dibuat! Selamat belajar BISINDO 🎉'),
          backgroundColor: Color(0xFF58CC02),
        ),
      );
    } else {
      final berhasil = IsyaratRepository.loginAkun(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!berhasil) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ups! Email atau kata sandi salah. Coba akun demo ya!'),
            backgroundColor: Color(0xFFFF4B4B),
          ),
        );
        return;
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD7F2BA), Color(0xFFEFFBE6), Color(0xFFF7F9FC)],
          ),
        ),
        child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              // Maskot Kiko + Balon Sapaan Lucu
              Row(
                children: [
                  const DuoMascot(size: 84, happy: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DuoSpeechBubble(
                      color: const Color(0xFFEFFBE6),
                      borderColor: const Color(0xFFB8E986),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Hai! Aku Mochi 🐱',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                              color: Color(0xFF3E8E00),
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Yuk belajar abjad BISINDO dengan cara seru & menyenangkan!',
                            style: TextStyle(fontSize: 12.5, color: Color(0xFF3C3C3C)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Judul Brand Playful
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF4D6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFFFC800), width: 1.5),
                      ),
                      child: const Text(
                        '✨ BELAJAR BAHASA ISYARAT ✨',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFFB27800),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Isyaratku',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF3E8E00),
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Kartu Form Login 3D
              DuoCard(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Pilihan Tab Masuk / Daftar
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F2F5),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _isModeDaftar = false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: !_isModeDaftar ? const Color(0xFF1CB0F6) : Colors.transparent,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Text(
                                    'MASUK',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: !_isModeDaftar ? Colors.white : const Color(0xFF777777),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _isModeDaftar = true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: _isModeDaftar ? const Color(0xFF1CB0F6) : Colors.transparent,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Text(
                                    'DAFTAR BARU',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: _isModeDaftar ? Colors.white : const Color(0xFF777777),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      if (_isModeDaftar) ...[
                        TextFormField(
                          controller: _namaController,
                          validator: IsyaratRepository.validasiNama,
                          decoration: InputDecoration(
                            labelText: 'Nama Panggilanmu',
                            prefixIcon: const Icon(Icons.face_retouching_natural, color: Color(0xFF58CC02)),
                            filled: true,
                            fillColor: const Color(0xFFF7F7F7),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: IsyaratRepository.validasiEmail,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: const Icon(Icons.email_rounded, color: Color(0xFF1CB0F6)),
                          filled: true,
                          fillColor: const Color(0xFFF7F7F7),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        validator: IsyaratRepository.validasiPassword,
                        decoration: InputDecoration(
                          labelText: 'Kata Sandi',
                          prefixIcon: const Icon(Icons.lock_rounded, color: Color(0xFFFF9600)),
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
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
                        text: _isModeDaftar ? 'BUAT AKUN & MULAI!' : 'AYO MASUK!',
                        icon: Icons.rocket_launch_rounded,
                        onPressed: _submitForm,
                      ),
                      const SizedBox(height: 10),

                      TextButton.icon(
                        onPressed: _isiAkunDemo,
                        icon: const Icon(Icons.auto_awesome, size: 17, color: Color(0xFFCE82FF)),
                        label: const Text(
                          'Isi Otomatis Akun Demo',
                          style: TextStyle(
                            color: Color(0xFF9B51E0),
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}