import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Gold-dust floating particle effect for the luxury Welcome & Splash screens.
class GoldDustPainter extends CustomPainter {
  final double progress;
  final int particleCount;

  GoldDustPainter({required this.progress, this.particleCount = 34});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(42);
    for (int i = 0; i < particleCount; i++) {
      final baseX = rng.nextDouble() * size.width;
      final baseY = rng.nextDouble() * size.height;
      final speed = 0.4 + rng.nextDouble() * 0.9;
      final radius = 1.2 + rng.nextDouble() * 2.6;

      final dy = (baseY - progress * size.height * speed) % size.height;
      final dx = baseX + sin(progress * 2 * pi + i) * 10;
      final alpha = (0.25 + 0.65 * sin(progress * pi * 2 + i).abs()).clamp(0.15, 0.9);

      final paint = Paint()
        ..color = AppTheme.lightGold.withOpacity(alpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

      canvas.drawCircle(Offset(dx, dy < 0 ? dy + size.height : dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant GoldDustPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Golden-bordered emblem with designer dress silhouette and needle-and-thread motif.
class NscBrandEmblem extends StatelessWidget {
  final double size;
  const NscBrandEmblem({super.key, this.size = 86});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppTheme.luxuryGradient,
        border: Border.all(color: AppTheme.lightGold, width: 2.4),
        boxShadow: [
          BoxShadow(
            color: AppTheme.antiqueGold.withOpacity(0.45),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.checkroom_rounded,
            size: size * 0.48,
            color: AppTheme.lightGold,
          ),
          Positioned(
            bottom: size * 0.14,
            right: size * 0.18,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: AppTheme.deepRose,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.auto_awesome,
                size: size * 0.16,
                color: AppTheme.lightGold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Animated price counter for smooth Hero detail transitions and live Price Calculator.
class AnimatedRupeeCounter extends StatelessWidget {
  final int amount;
  final TextStyle? style;

  const AnimatedRupeeCounter({
    super.key,
    required this.amount,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: amount.toDouble()),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Text(
          '₹${value.round()}',
          style: style ??
              const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.deepRose,
              ),
        );
      },
    );
  }
}
