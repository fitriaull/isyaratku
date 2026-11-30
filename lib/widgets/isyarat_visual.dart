import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IsyaratVisual extends StatelessWidget {
  final String huruf;
  final double size;
  final bool showLabel;

  const IsyaratVisual({
    super.key,
    required this.huruf,
    this.size = 110,
    this.showLabel = true,
  });

  static ui.Image? _cachedSheet;
  static Future<ui.Image?>? _loadingFuture;

  static Future<ui.Image?> _loadHandSheet() {
    if (_cachedSheet != null) return Future.value(_cachedSheet);
    _loadingFuture ??= _tryLoadCandidates();
    return _loadingFuture!;
  }

  static Future<ui.Image?> _tryLoadCandidates() async {
    const candidates = [
      'assets/abjad.jpeg',
      'assets/abjad.jpg',
      'assets/abjad.jpeg.jpg',
      'assets/abjad.jpeg.jpeg',
      'assets/abjad.png',
    ];

    for (final path in candidates) {
      try {
        final data = await rootBundle.load(path);
        final bytes = data.buffer.asUint8List();
        final codec = await ui.instantiateImageCodec(bytes);
        final frame = await codec.getNextFrame();
        _cachedSheet = frame.image;
        return _cachedSheet;
      } catch (_) {
        // Lanjut cek nama file kandidat berikutnya
      }
    }
    _loadingFuture = null;
    return null;
  }

  // Koordinat potongan longgar untuk seluruh tangan A - Z agar ujung jari & sisi samping tidak terpotong
  static const Map<String, Rect> _cropMap = {
    'A': Rect.fromLTRB(0.080, 0.015, 0.162, 0.268),
    'B': Rect.fromLTRB(0.168, 0.000, 0.235, 0.268),
    'C': Rect.fromLTRB(0.256, 0.012, 0.343, 0.268),
    'D': Rect.fromLTRB(0.345, 0.000, 0.431, 0.268),
    'E': Rect.fromLTRB(0.437, 0.032, 0.518, 0.268),
    'F': Rect.fromLTRB(0.533, 0.000, 0.608, 0.268),
    'G': Rect.fromLTRB(0.613, 0.072, 0.750, 0.268),
    'H': Rect.fromLTRB(0.750, 0.062, 0.910, 0.268),
    'I': Rect.fromLTRB(0.084, 0.270, 0.161, 0.548),
    'J': Rect.fromLTRB(0.163, 0.325, 0.288, 0.548),
    'K': Rect.fromLTRB(0.285, 0.272, 0.378, 0.548),
    'L': Rect.fromLTRB(0.384, 0.262, 0.494, 0.548),
    'M': Rect.fromLTRB(0.494, 0.320, 0.578, 0.548),
    'N': Rect.fromLTRB(0.588, 0.325, 0.678, 0.548),
    'O': Rect.fromLTRB(0.692, 0.305, 0.778, 0.548),
    'P': Rect.fromLTRB(0.773, 0.335, 0.926, 0.548),
    'Q': Rect.fromLTRB(0.094, 0.585, 0.236, 0.798),
    'R': Rect.fromLTRB(0.248, 0.545, 0.325, 0.798),
    'S': Rect.fromLTRB(0.330, 0.600, 0.418, 0.798),
    'T': Rect.fromLTRB(0.422, 0.595, 0.508, 0.798),
    'U': Rect.fromLTRB(0.524, 0.548, 0.604, 0.798),
    'V': Rect.fromLTRB(0.614, 0.548, 0.692, 0.798),
    'W': Rect.fromLTRB(0.704, 0.548, 0.786, 0.798),
    'X': Rect.fromLTRB(0.802, 0.568, 0.884, 0.798),
    'Y': Rect.fromLTRB(0.358, 0.785, 0.486, 1.000),
    'Z': Rect.fromLTRB(0.526, 0.764, 0.602, 1.000),
  };

  // Masker putih untuk menutup huruf bawaan di sudut foto agar kuis tidak bocor
  static const Map<String, Rect> _maskBoxes = {
    'A': Rect.fromLTRB(0.0, 0.0, 0.44, 0.24),
    'D': Rect.fromLTRB(0.0, 0.0, 0.35, 0.28),
    'E': Rect.fromLTRB(0.0, 0.0, 0.25, 0.20),
    'I': Rect.fromLTRB(0.0, 0.78, 0.16, 1.0),
    'J': Rect.fromLTRB(0.0, 0.65, 0.42, 1.0),
    'K': Rect.fromLTRB(0.0, 0.72, 0.26, 1.0),
    'L': Rect.fromLTRB(0.0, 0.0, 0.34, 0.38),
    'M': Rect.fromLTRB(0.0, 0.0, 0.20, 0.24),
    'N': Rect.fromLTRB(0.0, 0.0, 0.22, 0.22),
    'Q': Rect.fromLTRB(0.0, 0.0, 0.24, 0.25),
    'S': Rect.fromLTRB(0.0, 0.0, 0.20, 0.22),
    'T': Rect.fromLTRB(0.0, 0.0, 0.20, 0.22),
    'Y': Rect.fromLTRB(0.0, 0.66, 0.32, 1.0),
    'Z': Rect.fromLTRB(0.0, 0.0, 0.58, 0.12),
  };

  @override
  Widget build(BuildContext context) {
    final char = huruf.toUpperCase();
    final crop = _cropMap[char] ?? const Rect.fromLTRB(0.080, 0.015, 0.162, 0.268);
    final maskBox = _maskBoxes[char];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.18),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          FutureBuilder<ui.Image?>(
            future: _loadHandSheet(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting && _cachedSheet == null) {
                return const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                );
              }

              final sheet = snapshot.data ?? _cachedSheet;
              if (sheet != null) {
                return Padding(
                  padding: EdgeInsets.all(size * 0.08),
                  child: CustomPaint(
                    size: Size(size * 0.84, size * 0.84),
                    painter: _CroppedHandPainter(
                      sheet: sheet,
                      crop: crop,
                      maskBox: maskBox,
                    ),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image_not_supported_outlined, size: size * 0.32, color: Colors.grey),
                    if (size >= 80)
                      const Text(
                        'Cek folder assets/',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                  ],
                ),
              );
            },
          ),
          if (showLabel && size >= 80)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF065F46),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  char,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CroppedHandPainter extends CustomPainter {
  final ui.Image sheet;
  final Rect crop;
  final Rect? maskBox;

  _CroppedHandPainter({
    required this.sheet,
    required this.crop,
    this.maskBox,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final imgW = sheet.width.toDouble();
    final imgH = sheet.height.toDouble();

    final srcRect = Rect.fromLTRB(
      crop.left * imgW,
      crop.top * imgH,
      crop.right * imgW,
      crop.bottom * imgH,
    );

    final srcAspect = srcRect.width / srcRect.height;
    final dstAspect = size.width / size.height;

    Rect dstRect;
    if (srcAspect > dstAspect) {
      final drawH = size.width / srcAspect;
      final offsetY = (size.height - drawH) / 2;
      dstRect = Rect.fromLTWH(0, offsetY, size.width, drawH);
    } else {
      final drawW = size.height * srcAspect;
      final offsetX = (size.width - drawW) / 2;
      dstRect = Rect.fromLTWH(offsetX, 0, drawW, size.height);
    }

    canvas.drawImageRect(
      sheet,
      srcRect,
      dstRect,
      Paint()..filterQuality = FilterQuality.high,
    );

    if (maskBox != null) {
      final cleanPatch = Rect.fromLTRB(
        dstRect.left + maskBox!.left * dstRect.width,
        dstRect.top + maskBox!.top * dstRect.height,
        dstRect.left + maskBox!.right * dstRect.width,
        dstRect.top + maskBox!.bottom * dstRect.height,
      );
      canvas.drawRect(cleanPatch, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _CroppedHandPainter oldDelegate) {
    return oldDelegate.sheet != sheet ||
        oldDelegate.crop != crop ||
        oldDelegate.maskBox != maskBox;
  }
}