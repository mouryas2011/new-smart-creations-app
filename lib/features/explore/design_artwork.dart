import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';

/// Renders a bespoke luxury fashion card visual with dress silhouette,
/// gold embroidery border, and design code badge.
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

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Blouse':
        return Icons.dry_cleaning_rounded;
      case 'Gown':
      case 'Traditional Wear':
        return Icons.woman_2_rounded;
      case 'Western Dresses':
        return Icons.checkroom_rounded;
      default:
        return Icons.checkroom_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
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
        children: [
          // Subtle decorative gold rings
          Positioned(
            right: -24,
            top: -24,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.lightGold.withOpacity(0.22),
                  width: 2,
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                    border: Border.all(
                      color: AppTheme.lightGold.withOpacity(0.6),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    _iconForCategory(design.category),
                    size: height * 0.34,
                    color: AppTheme.lightGold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  design.category.toUpperCase(),
                  style: TextStyle(
                    color: AppTheme.lightGold.withOpacity(0.9),
                    fontSize: 10.5,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (showCodeBadge)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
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
