import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ad_widgets.dart';
import '../../services/app_data_service.dart';

/// Fabric & Material Guide covering Cotton, Silk, Rayon, Georgette, Chiffon,
/// Velvet, Linen, and Crepe with price/meter, quality, care & season tags.
class FabricGuideScreen extends StatelessWidget {
  const FabricGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('fabricGuide', lang)),
      ),
      bottomNavigationBar: const NscAdaptiveBannerAd(),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: store.fabrics.length + 1,
        itemBuilder: (context, index) {
          if (index == store.fabrics.length) {
            return const NscNativeAdCard(
              title: 'Wholesale Boutique Fabric Packs',
              subtitle: 'Sponsored • Exclusive festive saree & suit fabric bundles',
            );
          }

          final fabric = store.fabrics[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Macro swatch preview
                  Container(
                    width: 68,
                    height: 82,
                    decoration: BoxDecoration(
                      color: fabric.swatchColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppTheme.antiqueGold.withOpacity(0.45),
                        width: 1.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.texture_rounded,
                      color: Colors.white70,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              fabric.localizedName(lang),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: fabric.inStock
                                    ? Colors.green.withOpacity(0.12)
                                    : Colors.red.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                fabric.inStock
                                    ? AppStrings.get('inStock', lang)
                                    : AppStrings.get('outOfStock', lang),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: fabric.inStock
                                      ? Colors.green.shade800
                                      : Colors.red.shade800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '₹${fabric.pricePerMeter} ${AppStrings.get('perMeter', lang)} • ${fabric.quality}',
                          style: const TextStyle(
                            color: AppTheme.deepRose,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          fabric.description,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.velvetBlack,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Care: ${fabric.careInstructions}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppTheme.mutedText,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          children: fabric.suitableSeason
                              .map(
                                (s) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.beige,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    s,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
