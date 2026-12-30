import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';
import '../../services/app_data_service.dart';
import '../calculator/price_calculator_screen.dart';
import '../design_detail/dress_3d_viewer.dart';
import '../order/custom_order_screen.dart';

/// Vertical swipeable Style Lookbook Reels feed playing bundled lookbook MP4
/// videos with floating "Book This Design", "Check Price", and "Save to Wishlist".
class StyleReelsScreen extends StatelessWidget {
  const StyleReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final reels = store.designs;

    return Scaffold(
      backgroundColor: AppTheme.velvetBlack,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: reels.length,
        itemBuilder: (context, index) => _ReelPageItem(design: reels[index]),
      ),
    );
  }
}

class _ReelPageItem extends StatefulWidget {
  final DesignModel design;
  const _ReelPageItem({required this.design});

  @override
  State<_ReelPageItem> createState() => _ReelPageItemState();
}

class _ReelPageItemState extends State<_ReelPageItem> {
  VideoPlayerController? _videoController;
  bool _initialized = false;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    final videoPath = widget.design.videoUrl;
    if (videoPath != null && videoPath.startsWith('assets/')) {
      _videoController = VideoPlayerController.asset(videoPath)
        ..setLooping(true)
        ..setVolume(0)
        ..initialize().then((_) {
          if (!mounted) return;
          setState(() => _initialized = true);
          _videoController?.play();
        });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  void _togglePlay() {
    final ctrl = _videoController;
    if (ctrl == null || !_initialized) return;
    setState(() {
      if (ctrl.value.isPlaying) {
        ctrl.pause();
        _paused = true;
      } else {
        ctrl.play();
        _paused = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;
    final design = widget.design;
    final isSaved = store.wishlistIds.contains(design.id);

    return GestureDetector(
      onTap: _togglePlay,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video or Photo backdrop
          if (_initialized && _videoController != null)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _videoController!.value.size.width,
                height: _videoController!.value.size.height,
                child: VideoPlayer(_videoController!),
              ),
            )
          else if (design.images.isNotEmpty &&
              design.images.first.startsWith('assets/'))
            Image.asset(design.images.first, fit: BoxFit.cover)
          else
            Container(color: design.accentColor),

          // Dark gradient overlay for text readability
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.45),
                  Colors.transparent,
                  Colors.black.withOpacity(0.78),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          if (_paused)
            const Center(
              child: CircleAvatar(
                radius: 34,
                backgroundColor: Colors.black54,
                child: Icon(Icons.play_arrow_rounded,
                    color: AppTheme.lightGold, size: 42),
              ),
            ),

          // Top header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.videocam_rounded,
                          color: AppTheme.lightGold, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        AppStrings.get('styleReelsPreview', lang),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(14),
                      border:
                          Border.all(color: AppTheme.lightGold.withOpacity(0.5)),
                    ),
                    child: Text(
                      '${design.code} • Swipe ↑',
                      style: const TextStyle(
                        color: AppTheme.lightGold,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
