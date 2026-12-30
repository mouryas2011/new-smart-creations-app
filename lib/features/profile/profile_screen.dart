import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../admin/admin_panel_screen.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../services/app_data_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _openAdminPinDialog(BuildContext context, AppDataService store) {
    final pinCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Komal Ashish Admin Access'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter studio Admin PIN (default: 2026) to manage designs, prices, fabrics, and orders.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pinCtrl,
              obscureText: true,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Admin PIN'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (store.authenticateAdmin(pinCtrl.text)) {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminPanelScreen()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Invalid Admin PIN')),
                );
              }
            },
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Privacy Policy & Data Safety'),
        content: const SingleChildScrollView(
          child: Text(
            'New Smart Creations (By Komal Ashish, Korba) collects your Name, Phone Number, Pickup/Delivery Address, Body Measurements, and Reference Photos solely to fulfill custom stitching orders.\n\n'
            'We use Android\'s native Photo Picker API without requesting broad storage access. Google AdMob may use an advertising ID on supported browsing screens.\n\n'
            'You can permanently delete your account and all saved measurements/orders anytime using the "Delete My Account & Data" button below.',
            style: TextStyle(fontSize: 13, height: 1.45),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAccount(BuildContext context, AppDataService store) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account & Data?'),
        content: const Text(
          'This will permanently remove your profile, saved body measurements, wishlist, and personal order history from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () async {
              await store.deleteAccountAndData();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Account and local data deleted.'),
                  ),
                );
              }
            },
            child: const Text('Delete Permanently'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('navProfile', lang)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Customer Header Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppTheme.luxuryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: AppTheme.lightGold,
                  child: Icon(Icons.person, size: 32, color: AppTheme.velvetBlack),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.isLoggedIn ? store.userName : 'Guest Customer',
                        style: const TextStyle(
                          color: AppTheme.lightGold,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        store.isLoggedIn
                            ? '${store.userPhone} • ${store.userEmail}'
                            : 'Account deleted / Signed out',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Language Toggle
          Card(
            child: ListTile(
              leading: const Icon(Icons.translate, color: AppTheme.deepRose),
              title: Text(AppStrings.get('language', lang)),
              subtitle: Text(lang == 'hi' ? 'हिन्दी (Hindi)' : 'English'),
              trailing: Switch(
                value: lang == 'hi',
                activeColor: AppTheme.deepRose,
                onChanged: (isHi) => store.setLanguage(isHi ? 'hi' : 'en'),
              ),
            ),
          ),
          // Saved Body Measurements
          Card(
            child: ExpansionTile(
              leading: const Icon(Icons.straighten, color: AppTheme.deepRose),
              title: Text(AppStrings.get('savedMeasurements', lang)),
              subtitle: Text('${store.savedMeasurements.length} saved profiles'),
              children: store.savedMeasurements
                  .map(
                    (m) => ListTile(
                      title: Text(m.label,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                        'Bust ${m.bust}" • Waist ${m.waist}" • Hip ${m.hip}" • Length ${m.length}"',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          // Admin Panel Entry
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.admin_panel_settings,
                color: AppTheme.antiqueGold,
              ),
              title: Text(AppStrings.get('adminPanel', lang)),
              subtitle: const Text('Manage Designs, Prices, Fabrics & Orders'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openAdminPinDialog(context, store),
            ),
          ),
          // Privacy Policy
          Card(
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined, color: AppTheme.deepRose),
              title: Text(AppStrings.get('privacyPolicy', lang)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showPrivacyPolicy(context),
            ),
          ),
          const SizedBox(height: 16),
          // Mandatory Play Store In-App Account Deletion
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red.shade700,
              side: BorderSide(color: Colors.red.shade300),
              padding: const EdgeInsets.symmetric(vertical: 13),
            ),
            icon: const Icon(Icons.delete_forever_outlined),
            label: Text(AppStrings.get('deleteAccount', lang)),
            onPressed: () => _confirmDeleteAccount(context, store),
          ),
        ],
      ),
    );
  }
}
