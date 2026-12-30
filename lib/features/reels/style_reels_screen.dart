import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../services/app_data_service.dart';
import '../calculator/price_calculator_screen.dart';
import '../design_detail/dress_3d_viewer.dart';
import '../order/custom_order_screen.dart';

/// Vertical swipeable Style Lookbook Reels feed with floating action buttons:
/// "Book This Design", "Check Price", and "Save to Wishlist".
class StyleReelsScreen extends StatefulWidget {
  const StyleReelsScreen({super.key});

  @override
  State<StyleReelsScreen> createState() => _StyleReelsScreenState();
}

class _StyleReelsScreenState extends State<StyleReelsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;
    final reels = store.designs;

    return Scaffold(
      backgroundColor: AppTheme.velvetBlack,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: reels.length,
        itemBuilder: (context, index) {
          final design = reels[index];
          final isSaved = store.wishlistIds.contains(design.id);

          return Stack(
            fit: StackFit.expand,
            children: [
              // Animated lookbook backdrop
              AnimatedBuilder(
                animation: _pulseController,
                builder: (_, __) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          design.accentColor,
                          Color.lerp(
                            design.accentColor,
                            AppTheme.velvetBlack,
                            0.55 + _pulseController.value * 0.2,
                          )!,
                          AppTheme.velvetBlack,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  );
                },
              ),
              // Center stitching-reveal visual
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.08),
                        border: Border.all(
                          color: AppTheme.lightGold.withOpacity(0.75),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.checkroom_rounded,
                        size: 96,
                        color: AppTheme.lightGold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.lightGold.withOpacity(0.4)),
                      ),
                      child: Text(
                        '${design.code} • ${design.category} Lookbook Reel',
                        style: const TextStyle(
                          color: AppTheme.lightGold,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Top header
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.get('styleReelsPreview', lang),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                      const Text(
                        'Swipe ↑',
                        style: TextStyle(color: AppTheme.lightGold, fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
              ),
              // Right floating action column
              Positioned(
                right: 14,
                bottom: 100,
                child: Column(
                  children: [
                    _ReelActionBtn(
                      icon: isSaved ? Icons.favorite : Icons.favorite_border,
                      label: isSaved ? 'Saved' : 'Wishlist',
                      active: isSaved,
                      onTap: () => store.toggleWishlist(design.id),
                    ),
                    const SizedBox(height: 16),
                    _ReelActionBtn(
                      icon: Icons.calculate_rounded,
                      label: 'Price',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PriceCalculatorScreen(initialDesign: design),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _ReelActionBtn(
                      icon: Icons.view_in_ar_rounded,
                      label: '3D View',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Dress3DViewerScreen(design: design),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Bottom info + Book This Design CTA
              Positioned(
                left: 16,
                right: 84,
                bottom: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      design.localizedTitle(lang),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      design.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.antiqueGold,
                      ),
                      icon: const Icon(Icons.design_services_rounded, size: 18),
                      label: Text(
                        '${AppStrings.get('bookThisDesign', lang)} • ₹${design.baseStitchingPrice}',
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CustomOrderScreen(preselectedDesign: design),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ReelActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ReelActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black54,
              border: Border.all(
                color: active ? AppTheme.lightGold : Colors.white30,
              ),
            ),
            child: Icon(
              icon,
              color: active ? AppTheme.lightGold : Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
