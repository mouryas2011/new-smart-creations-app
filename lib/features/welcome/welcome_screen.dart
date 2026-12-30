import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/animations/gold_shimmer.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../services/app_data_service.dart';
import '../home/main_shell.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late final AnimationController _dustController;
  late final AnimationController _entranceController;
  late final Animation<double> _kenBurnsScale;
  late final Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _dustController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _kenBurnsScale = Tween<double>(begin: 0.94, end: 1.04).animate(
      CurvedAnimation(parent: _dustController, curve: Curves.easeInOut),
    );

    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _dustController.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;
    final thought = lang == 'hi'
        ? store.dailyContent.thoughtOfTheDayHi
        : store.dailyContent.thoughtOfTheDay;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.luxuryGradient),
        child: Stack(
          children: [
            // Gold-dust animated reveal
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _dustController,
                builder: (_, __) => CustomPaint(
                  painter: GoldDustPainter(progress: _dustController.value),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                child: Column(
                  children: [
                    // Top bar: Offer Badge + HI/EN toggle
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppTheme.goldGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${store.dailyContent.discountPercent}% OFF • ${store.dailyContent.offerTitle}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppTheme.lightGold.withOpacity(0.45),
                            ),
                          ),
                          child: Row(
                            children: [
                              _LangChip(
                                label: 'EN',
                                selected: lang == 'en',
                                onTap: () => store.setLanguage('en'),
                              ),
                              _LangChip(
                                label: 'हिं',
                                selected: lang == 'hi',
                                onTap: () => store.setLanguage('hi'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Ken Burns Emblem & Brand Title
                    ScaleTransition(
                      scale: _kenBurnsScale,
                      child: const NscBrandEmblem(size: 102),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      AppStrings.get('appName', lang),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppTheme.lightGold,
                            letterSpacing: 0.6,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.get('tagline', lang),
                      style: const TextStyle(
                        color: AppTheme.blushPink,
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.get('founderLine', lang),
                      style: TextStyle(
                        color: AppTheme.lightGold.withOpacity(0.82),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 22),
                    // Thought of the Day Card
                    FadeTransition(
                      opacity: _entranceController,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.09),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: AppTheme.lightGold.withOpacity(0.35),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.format_quote_rounded,
                                  color: AppTheme.lightGold,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  AppStrings.get('thoughtLabel', lang)
                                      .toUpperCase(),
                                  style: const TextStyle(
                                    color: AppTheme.lightGold,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              thought,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Staggered slide-up Latest Designs preview card
                    SlideTransition(
                      position: _slideUp,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.blushPink,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.35),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.auto_awesome,
                                  color: AppTheme.antiqueGold,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  AppStrings.get('latestDesigns', lang),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.deepRose,
                                    fontSize: 14,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${store.designs.length} Styles',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.mutedText,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 60,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: store.designs.take(4).length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (_, i) {
                                  final d = store.designs[i];
                                  return Container(
                                    width: 165,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color:
                                            AppTheme.antiqueGold.withOpacity(0.25),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 17,
                                          backgroundColor: d.accentColor,
                                          child: const Icon(
                                            Icons.checkroom,
                                            color: AppTheme.lightGold,
                                            size: 18,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                d.category,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              Text(
                                                '₹${d.baseStitchingPrice}+',
                                                style: const TextStyle(
                                                  color: AppTheme.deepRose,
                                                  fontSize: 11.5,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) => const MainShell(),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: Text(AppStrings.get('getStarted', lang)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LangChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? AppTheme.lightGold : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppTheme.velvetBlack : Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
