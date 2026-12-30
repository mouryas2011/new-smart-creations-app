import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ad_widgets.dart';
import '../../services/app_data_service.dart';
import '../design_detail/design_detail_screen.dart';
import 'design_artwork.dart';

class ExploreScreen extends StatefulWidget {
  final String? initialCategory;
  const ExploreScreen({super.key, this.initialCategory});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const List<String> _categories = [
    'All',
    'Kurti',
    'Blouse',
    'Suit',
    'Gown',
    'Western Dresses',
    'Party Wear',
    'Traditional Wear',
  ];

  static const List<String> _seasons = [
    'All',
    'Summer',
    'Winter',
    'Rainy',
    'Wedding',
    'Festival',
    'Party Wear',
  ];

  static const List<String> _occasions = [
    'All',
    'Wedding',
    'Engagement',
    'Birthday',
    'Office',
    'Casual',
    'Traditional',
  ];

  late String _selectedCategory;
  String _selectedSeason = 'All';
  String _selectedOccasion = 'All';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'All';
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;

    final filtered = store.designs.where((d) {
      if (!d.active) return false;
      if (_selectedCategory != 'All' && d.category != _selectedCategory) {
        return false;
      }
      if (_selectedSeason != 'All' && !d.season.contains(_selectedSeason)) {
        return false;
      }
      if (_selectedOccasion != 'All' &&
          !d.occasion.contains(_selectedOccasion)) {
        return false;
      }
      if (_searchQuery.isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        return d.title.toLowerCase().contains(q) ||
            d.category.toLowerCase().contains(q) ||
            d.code.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('latestDesigns', lang)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: AppStrings.get('searchHint', lang),
                prefixIcon: const Icon(Icons.search, color: AppTheme.deepRose),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          // Category filter bar
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = _categories[i];
                final selected = cat == _selectedCategory;
                return ChoiceChip(
                  label: Text(cat, style: const TextStyle(fontSize: 12.5)),
                  selected: selected,
                  selectedColor: AppTheme.deepRose,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppTheme.velvetBlack,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Seasonal & Occasion dropdown filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _CompactDropdown(
                    label: 'Season',
                    value: _selectedSeason,
                    items: _seasons,
                    onChanged: (v) => setState(() => _selectedSeason = v),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CompactDropdown(
                    label: 'Occasion',
                    value: _selectedOccasion,
                    items: _occasions,
                    onChanged: (v) => setState(() => _selectedOccasion = v),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text('No designs match this filter. Try "All".'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: filtered.length + 1,
                    itemBuilder: (_, index) {
                      if (index == filtered.length) {
                        return NscNativeAdCard(
                          onWatchRewarded: () {
                            store.applyRewardedDiscount();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Bonus 5% stitching coupon unlocked for your next order!',
                                ),
                              ),
                            );
                          },
                        );
                      }
                      final d = filtered[index];
                      final isFav = store.wishlistIds.contains(d.id);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DesignDetailScreen(design: d),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Hero(
                                tag: 'design_${d.id}',
                                child: Material(
                                  color: Colors.transparent,
                                  child: DesignArtwork(design: d, height: 155),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            d.localizedTitle(lang),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15.5,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${d.category} • ${d.season.join(", ")}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '₹${d.baseStitchingPrice}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16,
                                            color: AppTheme.deepRose,
                                          ),
                                        ),
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          icon: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: isFav
                                                ? AppTheme.deepRose
                                                : AppTheme.mutedText,
                                          ),
                                          onPressed: () =>
                                              store.toggleWishlist(d.id),
                                        ),
                                      ],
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
          ),
        ],
      ),
    );
  }
}

class _CompactDropdown extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const _CompactDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.antiqueGold.withOpacity(0.28)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(
                    '$label: $e',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12.5),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}
