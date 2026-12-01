import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const IsyaratkuApp());
}

class IsyaratkuApp extends StatelessWidget {
  const IsyaratkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Isyaratku - Belajar BISINDO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF10B981),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Segoe UI',
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      // Membungkus tampilan dalam ukuran layar ponsel (max 430px) saat dibuka di browser/desktop
      builder: (context, child) {
        return Container(
          color: const Color(0xFFE2E8F0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 430),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: child,
            ),
          ),
        );
      },
      home: const LoginScreen(),
    );
  }
}