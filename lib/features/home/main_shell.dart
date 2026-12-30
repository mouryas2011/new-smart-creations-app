import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../services/app_data_service.dart';
import '../explore/explore_screen.dart';
import '../order/orders_screen.dart';
import '../profile/profile_screen.dart';
import '../reels/style_reels_screen.dart';
import 'home_dashboard.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppDataService>().lang;

    final screens = [
      HomeDashboard(
        onSwitchTab: (idx) => setState(() => _currentIndex = idx),
      ),
      const ExploreScreen(),
      const StyleReelsScreen(),
      const OrdersScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: Colors.white,
        indicatorColor: AppTheme.blushPink,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: AppTheme.deepRose),
            label: AppStrings.get('navHome', lang),
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view_rounded, color: AppTheme.deepRose),
            label: AppStrings.get('navExplore', lang),
          ),
          NavigationDestination(
            icon: const Icon(Icons.play_circle_outline),
            selectedIcon: const Icon(Icons.play_circle_fill, color: AppTheme.deepRose),
            label: AppStrings.get('navReels', lang),
          ),
          NavigationDestination(
            icon: const Icon(Icons.shopping_bag_outlined),
            selectedIcon: const Icon(Icons.shopping_bag, color: AppTheme.deepRose),
            label: AppStrings.get('navOrders', lang),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person, color: AppTheme.deepRose),
            label: AppStrings.get('navProfile', lang),
          ),
        ],
      ),
    );
  }
}
