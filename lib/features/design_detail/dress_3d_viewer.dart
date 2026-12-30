import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';

/// Interactive 360-degree 3D Dress & Mannequin Viewer.
/// Supports horizontal drag rotation to inspect front neckline, sleeve flare,
/// and back-design silhouette before booking.
class Dress3DViewerScreen extends StatefulWidget {
  final DesignModel design;
  const Dress3DViewerScreen({super.key, required this.design});

  @override
  State<Dress3DViewerScreen> createState() => _Dress3DViewerScreenState();
}

class _Dress3DViewerScreenState extends State<Dress3DViewerScreen>
    with SingleTickerProviderStateMixin {
  double _rotationY = 0.0;
  bool _autoRotate = true;
  late final AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addListener(() {
        if (_autoRotate) {
          setState(() {
            _rotationY = (_spinController.value * 2 * pi);
          });
        }
      });
    _spinController.repeat();
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  String get _angleLabel {
    final deg = ((_rotationY * 180 / pi) % 360).round();
    if (deg < 45 || deg > 315) return 'Front Neckline & Bodice';
    if (deg >= 45 && deg < 135) return 'Right Sleeve & Side Seam';
    if (deg >= 135 && deg < 225) return 'Back Silhouette & Dori';
    return 'Left Drape & Flare';
  }

  @override
  Widget build(BuildContext context) {
    final deg = ((_rotationY * 180 / pi) % 360).round();

    return Scaffold(
      backgroundColor: AppTheme.velvetBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.velvetBlack,
        foregroundColor: AppTheme.lightGold,
        title: Text(
          '360° 3D Mannequin • ${widget.design.code}',
          style: const TextStyle(color: AppTheme.lightGold, fontSize: 17),
        ),
        actions: [
          IconButton(
            tooltip: _autoRotate ? 'Pause Rotation' : 'Auto Rotate',
            icon: Icon(_autoRotate ? Icons.pause_circle : Icons.play_circle),
            onPressed: () => setState(() => _autoRotate = !_autoRotate),
          ),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragUpdate: (details) {
          setState(() {
            _autoRotate = false;
            _rotationY += details.delta.dx * 0.015;
          });
        },
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.lightGold.withOpacity(0.35)),
              ),
              child: Text(
                '$_angleLabel ($deg°)',
                style: const TextStyle(
                  color: AppTheme.lightGold,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0012)
                    ..rotateY(_rotationY),
                  child: Container(
                    width: 240,
                    height: 360,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: LinearGradient(
                        colors: [
                          widget.design.accentColor,
                          AppTheme.deepRose,
                          AppTheme.velvetBlack,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      border: Border.all(color: AppTheme.lightGold, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.antiqueGold.withOpacity(0.45),
                          blurRadius: 30,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: CustomPaint(
                      painter: _MannequinSilhouettePainter(
                        angle: _rotationY,
                        accent: widget.design.accentColor,
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 18),
                          child: Text(
                            widget.design.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppTheme.lightGold,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.touch_app, color: AppTheme.lightGold, size: 20),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Drag horizontally to inspect 360° neckline, sleeve & back design',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Done'),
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

class _MannequinSilhouettePainter extends CustomPainter {
  final double angle;
  final Color accent;
  _MannequinSilhouettePainter({required this.angle, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final goldPaint = Paint()
      ..color = AppTheme.lightGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.12)
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final path = Path()
      ..moveTo(cx - 26, 65)
      ..lineTo(cx + 26, 65)
      ..lineTo(cx + 42, 115)
      ..lineTo(cx + 24, 155)
      ..lineTo(cx + 68, 285)
      ..lineTo(cx - 68, 285)
      ..lineTo(cx - 24, 155)
      ..lineTo(cx - 42, 115)
      ..close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, goldPaint);

    // Waistband shimmer
    canvas.drawLine(
      Offset(cx - 24, 155),
      Offset(cx + 24, 155),
      goldPaint..strokeWidth = 3,
    );

    // Neckline detail changes slightly on back vs front
    final isBack = cos(angle) < 0;
    final neckRect = Rect.fromCenter(
      center: Offset(cx, 74),
      width: 34,
      height: isBack ? 32 : 20,
    );
    canvas.drawArc(neckRect, 0, pi, false, goldPaint..strokeWidth = 2);
  }

  @override
  bool shouldRepaint(covariant _MannequinSilhouettePainter oldDelegate) =>
      oldDelegate.angle != angle;
}
