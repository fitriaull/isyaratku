import 'package:flutter/material.dart';

/// Tombol 3D yang membal saat ditekan
class DuoButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final Color color;
  final Color shadowColor;
  final Color textColor;
  final VoidCallback? onPressed;
  final double height;
  final double fontSize;

  const DuoButton({
    super.key,
    required this.text,
    this.icon,
    this.color = const Color(0xFF58CC02),
    this.shadowColor = const Color(0xFF46A302),
    this.textColor = Colors.white,
    required this.onPressed,
    this.height = 52,
    this.fontSize = 15,
  });

  @override
  State<DuoButton> createState() => _DuoButtonState();
}

class _DuoButtonState extends State<DuoButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final bg = enabled ? widget.color : const Color(0xFFE5E5E5);
    final lip = enabled ? widget.shadowColor : const Color(0xFFAFAFAF);
    final fg = enabled ? widget.textColor : const Color(0xFFAFAFAF);

    return GestureDetector(
      onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: enabled
          ? (_) {
              setState(() => _pressed = false);
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 70),
        height: widget.height,
        margin: EdgeInsets.only(top: _pressed ? 4 : 0, bottom: _pressed ? 0 : 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: _pressed
              ? []
              : [
                  BoxShadow(
                    color: lip,
                    offset: const Offset(0, 4),
                    blurRadius: 0,
                  ),
                ],
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: fg, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                widget.text,
                style: TextStyle(
                  color: fg,
                  fontWeight: FontWeight.w800,
                  fontSize: widget.fontSize,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu 3D dengan garis tepi dan bayangan padat
class DuoCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color borderColor;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  const DuoCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.borderColor = const Color(0xFFE5E5E5),
    this.padding = const EdgeInsets.all(16),
    this.radius = 18,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: borderColor,
            offset: const Offset(0, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, child: card);
  }
}

/// Maskot Kucing Lucu "Mochi" (menggantikan burung hijau)
class DuoMascot extends StatelessWidget {
  final double size;
  final bool happy;

  const DuoMascot({super.key, this.size = 76, this.happy = true});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MochiCatPainter(happy: happy),
      ),
    );
  }
}

class _MochiCatPainter extends CustomPainter {
  final bool happy;
  _MochiCatPainter({required this.happy});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final furCream = Paint()..color = const Color(0xFFFFF8EE);
    final orangePatch = Paint()..color = const Color(0xFFFFA94D);
    final innerEarPink = Paint()..color = const Color(0xFFFFB5C5);
    final outlinePaint = Paint()
      ..color = const Color(0xFF5C4033)
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.028).clamp(1.4, 2.4)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final darkBrown = Paint()..color = const Color(0xFF3D2B1F);
    final whitePaint = Paint()..color = Colors.white;
    final nosePink = Paint()..color = const Color(0xFFFF758F);
    final cheekPaint = Paint()..color = const Color(0xFFFF9EBB).withValues(alpha: 0.65);

    // Ekor melengkung lucu di kanan
    final tailPath = Path()
      ..moveTo(w * 0.76, h * 0.78)
      ..quadraticBezierTo(w * 0.96, h * 0.72, w * 0.90, h * (happy ? 0.52 : 0.68));
    canvas.drawPath(
      tailPath,
      Paint()
        ..color = const Color(0xFFFFA94D)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.11
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      tailPath,
      Paint()
        ..color = const Color(0xFF5C4033)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.11 + (w * 0.03)
        ..strokeCap = StrokeCap.round
        ..blendMode = BlendMode.dstOver,
    );

    // Telinga Kiri
    final leftEar = Path()
      ..moveTo(w * 0.20, h * 0.36)
      ..lineTo(w * 0.22, h * 0.10)
      ..lineTo(w * 0.40, h * 0.24)
      ..close();
    canvas.drawPath(leftEar, orangePatch);
    canvas.drawPath(leftEar, outlinePaint);

    final leftInnerEar = Path()
      ..moveTo(w * 0.23, h * 0.32)
      ..lineTo(w * 0.24, h * 0.16)
      ..lineTo(w * 0.36, h * 0.25)
      ..close();
    canvas.drawPath(leftInnerEar, innerEarPink);

    // Telinga Kanan
    final rightEar = Path()
      ..moveTo(w * 0.80, h * 0.36)
      ..lineTo(w * 0.78, h * 0.10)
      ..lineTo(w * 0.60, h * 0.24)
      ..close();
    canvas.drawPath(rightEar, orangePatch);
    canvas.drawPath(rightEar, outlinePaint);

    final rightInnerEar = Path()
      ..moveTo(w * 0.77, h * 0.32)
      ..lineTo(w * 0.76, h * 0.16)
      ..lineTo(w * 0.64, h * 0.25)
      ..close();
    canvas.drawPath(rightInnerEar, innerEarPink);

    // Badan gemuk mungil
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.24, h * 0.56, w * 0.52, h * 0.34),
      Radius.circular(w * 0.22),
    );
    canvas.drawRRect(bodyRect, furCream);
    canvas.drawRRect(bodyRect, outlinePaint);

    // Kepala bulat menggemaskan
    final headRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.16, h * 0.22, w * 0.68, h * 0.48),
      Radius.circular(w * 0.28),
    );
    canvas.drawRRect(headRect, furCream);
    canvas.drawRRect(headRect, outlinePaint);

    // Corak belang oranye di dahi
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.43, h * 0.23, w * 0.05, h * 0.09), const Radius.circular(4)),
      orangePatch,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.52, h * 0.23, w * 0.05, h * 0.09), const Radius.circular(4)),
      orangePatch,
    );

    // Mata besar berbinar
    canvas.drawCircle(Offset(w * 0.36, h * 0.45), w * 0.075, darkBrown);
    canvas.drawCircle(Offset(w * 0.64, h * 0.45), w * 0.075, darkBrown);
    canvas.drawCircle(Offset(w * 0.34, h * 0.43), w * 0.028, whitePaint);
    canvas.drawCircle(Offset(w * 0.62, h * 0.43), w * 0.028, whitePaint);

    // Pipi merona pink
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.25, h * 0.53), width: w * 0.11, height: h * 0.06), cheekPaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.75, h * 0.53), width: w * 0.11, height: h * 0.06), cheekPaint);

    // Hidung pink mungil
    final nosePath = Path()
      ..moveTo(w * 0.46, h * 0.51)
      ..lineTo(w * 0.54, h * 0.51)
      ..lineTo(w * 0.50, h * 0.56)
      ..close();
    canvas.drawPath(nosePath, nosePink);

    // Mulut kucing imut ("w")
    final mouthPath = Path()
      ..moveTo(w * 0.43, h * 0.58)
      ..quadraticBezierTo(w * 0.465, h * 0.62, w * 0.50, h * 0.57)
      ..quadraticBezierTo(w * 0.535, h * 0.62, w * 0.57, h * 0.58);
    canvas.drawPath(mouthPath, outlinePaint);

    // Kumis tipis di kiri & kanan pipi
    final whiskerPaint = Paint()
      ..color = const Color(0xFF8D6E63)
      ..strokeWidth = (w * 0.018).clamp(1.0, 1.8)
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.10, h * 0.49), Offset(w * 0.21, h * 0.51), whiskerPaint);
    canvas.drawLine(Offset(w * 0.10, h * 0.56), Offset(w * 0.21, h * 0.55), whiskerPaint);
    canvas.drawLine(Offset(w * 0.79, h * 0.51), Offset(w * 0.90, h * 0.49), whiskerPaint);
    canvas.drawLine(Offset(w * 0.79, h * 0.55), Offset(w * 0.90, h * 0.56), whiskerPaint);

    // Dua kaki kecil di bawah
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.31, h * 0.84, w * 0.14, h * 0.10), const Radius.circular(8)),
      furCream,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.31, h * 0.84, w * 0.14, h * 0.10), const Radius.circular(8)),
      outlinePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.55, h * 0.84, w * 0.14, h * 0.10), const Radius.circular(8)),
      furCream,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.55, h * 0.84, w * 0.14, h * 0.10), const Radius.circular(8)),
      outlinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MochiCatPainter oldDelegate) => oldDelegate.happy != happy;
}

/// Balon dialog komik di samping maskot
class DuoSpeechBubble extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color borderColor;

  const DuoSpeechBubble({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.borderColor = const Color(0xFFE5E5E5),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: borderColor,
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Avatar bulat berisi emoji (dipakai di profil & beranda)
class DuoAvatar extends StatelessWidget {
  final String emoji;
  final double size;
  final Color color;
  final Color ringColor;

  const DuoAvatar({
    super.key,
    required this.emoji,
    this.size = 56,
    this.color = const Color(0xFFFFF4D6),
    this.ringColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: ringColor, width: size * 0.06),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(child: Text(emoji, style: TextStyle(fontSize: size * 0.52))),
    );
  }
}

/// Progress bar glossy ala Duolingo
class DuoProgressBar extends StatelessWidget {
  final double value;
  final Color color;
  final Color trackColor;
  final double height;

  const DuoProgressBar({
    super.key,
    required this.value,
    this.color = const Color(0xFF58CC02),
    this.trackColor = const Color(0xFFE5E5E5),
    this.height = 14,
  });

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    return Stack(
      children: [
        Container(
          height: height,
          decoration: BoxDecoration(
            color: trackColor,
            borderRadius: BorderRadius.circular(height),
          ),
        ),
        FractionallySizedBox(
          widthFactor: v < 0.06 ? 0.06 : v,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(height),
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: height * 0.28,
                margin: EdgeInsets.fromLTRB(height * 0.4, height * 0.2, height * 0.4, 0),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}