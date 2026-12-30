import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';

/// Renders high-resolution studio dress photography with a luxury gradient
/// fallback, design code badge, and trending indicator.
class DesignArtwork extends StatelessWidget {
  final DesignModel design;
  final double height;
  final bool showCodeBadge;

  const DesignArtwork({
    super.key,
    required this.design,
    this.height = 170,
    this.showCodeBadge = true,
  });

  @override
  Widget build(BuildContext context) {
    final assetPath = design.images.isNotEmpty ? design.images.first : '';
    final hasAssetImage = assetPath.startsWith('assets/');

    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            design.accentColor,
            design.accentColor.withOpacity(0.75),
            AppTheme.velvetBlack,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasAssetImage)
            Image.asset(
              assetPath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _FallbackIcon(
                category: design.category,
                height: height,
              ),
            )
          else
            _FallbackIcon(category: design.category, height: height),
          // Subtle bottom vignette for legibility
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.35),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          if (showCodeBadge)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.62),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.lightGold.withOpacity(0.5)),
                ),
                child: Text(
                  design.code,
                  style: const TextStyle(
                    color: AppTheme.lightGold,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          if (design.isTrending)
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'TRENDING',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FallbackIcon extends StatelessWidget {
  final String category;
  final double height;
  const _FallbackIcon({required this.category, required this.height});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.checkroom_rounded,
            size: height * 0.34,
            color: AppTheme.lightGold,
          ),
          const SizedBox(height: 6),
          Text(
            category.toUpperCase(),
            style: TextStyle(
              color: AppTheme.lightGold.withOpacity(0.9),
              fontSize: 10.5,
              letterSpacing: 1.6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
