import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Policy-compliant Google AdMob Native Advanced Ad slot styled for NSC's blush/gold theme.
/// Placed subtly inside Explore grid and Fabric list with a clear "Ad" badge.
class NscNativeAdCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onWatchRewarded;

  const NscNativeAdCard({
    super.key,
    this.title = 'Festive Bridal Couture Fabrics',
    this.subtitle = 'Sponsored • Tap to explore luxury silk & zari trims',
    this.onWatchRewarded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.beige.withOpacity(0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.antiqueGold.withOpacity(0.35)),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.workspace_premium, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.antiqueGold,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Ad',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                          color: AppTheme.velvetBlack,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11.5, color: AppTheme.mutedText),
                ),
              ],
            ),
          ),
          if (onWatchRewarded != null)
            TextButton(
              onPressed: onWatchRewarded,
              child: const Text(
                'Unlock 5% OFF',
                style: TextStyle(
                  color: AppTheme.deepRose,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Adaptive Banner Ad slot for secondary browsing screens (Fabric Guide, Seasonal list).
/// Never placed on Welcome Screen, Checkout/Order Form, or Admin Panel.
class NscAdaptiveBannerAd extends StatelessWidget {
  const NscAdaptiveBannerAd({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppTheme.beige,
        border: Border(
          top: BorderSide(color: AppTheme.antiqueGold.withOpacity(0.25)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: BoxDecoration(
              color: AppTheme.antiqueGold,
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Text(
              'Ad',
              style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Google AdMob Adaptive Banner • Test Mode Ready',
            style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
          ),
        ],
      ),
    );
  }
}
