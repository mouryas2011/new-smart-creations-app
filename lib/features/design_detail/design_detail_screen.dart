import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/animations/gold_shimmer.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';
import '../../services/app_data_service.dart';
import '../calculator/price_calculator_screen.dart';
import '../explore/design_artwork.dart';
import '../order/custom_order_screen.dart';
import 'dress_3d_viewer.dart';

class DesignDetailScreen extends StatelessWidget {
  final DesignModel design;
  const DesignDetailScreen({super.key, required this.design});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;
    final isWishlisted = store.wishlistIds.contains(design.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppTheme.deepRose,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(
                  isWishlisted ? Icons.favorite : Icons.favorite_border,
                  color: isWishlisted ? AppTheme.lightGold : Colors.white,
                ),
                onPressed: () => store.toggleWishlist(design.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'design_${design.id}',
                child: Material(
                  color: Colors.transparent,
                  child: DesignArtwork(
                    design: design,
                    height: 320,
                    showCodeBadge: true,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              design.localizedTitle(lang),
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${design.category} • ${design.code}',
                              style: const TextStyle(
                                color: AppTheme.antiqueGold,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            AppStrings.get('baseStitching', lang),
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.mutedText,
                            ),
                          ),
                          AnimatedRupeeCounter(
                            amount: design.baseStitchingPrice,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // 360° 3D Mannequin Viewer CTA
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.deepRose,
                        side: const BorderSide(color: AppTheme.antiqueGold, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.view_in_ar_rounded),
                      label: Text(
                        AppStrings.get('view3d', lang),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Dress3DViewerScreen(design: design),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    design.description,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: AppTheme.velvetBlack,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Customization Highlights',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: design.customizationTags
                        .map(
                          (tag) => Chip(
                            label: Text(tag, style: const TextStyle(fontSize: 12)),
                            backgroundColor: AppTheme.beige,
                            side: BorderSide(
                              color: AppTheme.antiqueGold.withOpacity(0.3),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Seasons & Occasions',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ...design.season.map(
                        (s) => Chip(
                          label: Text(s, style: const TextStyle(fontSize: 11.5)),
                          backgroundColor: Colors.white,
                        ),
                      ),
                      ...design.occasion.map(
                        (o) => Chip(
                          label: Text(
                            o,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppTheme.deepRose,
                            ),
                          ),
                          backgroundColor: AppTheme.blushPink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: AppTheme.deepRose),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.calculate_outlined),
                          label: Text(AppStrings.get('checkPrice', lang)),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PriceCalculatorScreen(
                                  initialDesign: design,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.design_services_rounded),
                          label: Text(AppStrings.get('bookThisDesign', lang)),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CustomOrderScreen(
                                  preselectedDesign: design,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
