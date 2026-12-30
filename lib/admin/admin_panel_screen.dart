import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';
import '../../models/order_model.dart';
import '../../services/app_data_service.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showAddDesignDialog(BuildContext context, AppDataService store) {
    final codeCtrl = TextEditingController(
      text: 'NSC-${800 + store.designs.length}',
    );
    final titleCtrl = TextEditingController();
    final priceCtrl = TextEditingController(text: '750');
    String category = 'Kurti';

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add New Design'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: codeCtrl,
                decoration: const InputDecoration(labelText: 'Design Code'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Design Title'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: category,
                items: const [
                  'Kurti',
                  'Blouse',
                  'Suit',
                  'Gown',
                  'Western Dresses',
                  'Party Wear',
                  'Traditional Wear',
                ]
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) category = v;
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Base Stitching Charge (₹)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              store.addNewDesign(
                DesignModel(
                  id: 'd_${DateTime.now().millisecondsSinceEpoch}',
                  code: codeCtrl.text.trim(),
                  title: titleCtrl.text.trim(),
                  titleHi: titleCtrl.text.trim(),
                  category: category,
                  season: const ['Festival', 'Wedding'],
                  occasion: const ['Traditional', 'Party Wear'],
                  images: const ['custom'],
                  baseStitchingPrice: int.tryParse(priceCtrl.text) ?? 750,
                  isTrending: true,
                  accentColorValue: 0xFF881337,
                  description:
                      'Added via Komal Ashish Studio Admin Panel.',
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Publish Design'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.velvetBlack,
        foregroundColor: AppTheme.lightGold,
        title: const Text(
          'Komal Ashish Admin Panel',
          style: TextStyle(color: AppTheme.lightGold, fontSize: 18),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.lightGold,
          unselectedLabelColor: Colors.white60,
          indicatorColor: AppTheme.lightGold,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Orders'),
            Tab(text: 'Designs & Prices'),
            Tab(text: 'Fabrics'),
            Tab(text: 'Daily & Reports'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. Order Management
          ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: store.orders.length,
            itemBuilder: (_, i) {
              final o = store.orders[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${o.id} • ${o.customerName}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '₹${o.totalAmount}',
                            style: const TextStyle(
                              color: AppTheme.deepRose,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${o.designTitle} (${o.fabricName ?? o.fabricSource})',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Measurements: ${o.measurements.entries.map((e) => "${e.key}:${e.value}").join(", ")}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppTheme.mutedText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<OrderStatus>(
                        value: o.status,
                        decoration: const InputDecoration(
                          labelText: 'Update Order Status',
                        ),
                        items: OrderStatus.values
                            .map(
                              (s) => DropdownMenuItem(
                                value: s,
                                child: Text(s.label),
                              ),
                            )
                            .toList(),
                        onChanged: (s) {
                          if (s != null) store.updateOrderStatus(o.id, s);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // 2. Media & Design + Dynamic Price Manager
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Add New Design to Catalog'),
                onPressed: () => _showAddDesignDialog(context, store),
              ),
              const SizedBox(height: 14),
              ...store.designs.map(
                (d) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text('${d.code} • ${d.title}'),
                    subtitle: Text('Base Stitching: ₹${d.baseStitchingPrice}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if (d.baseStitchingPrice > 100) {
                              store.updateDesignPrice(
                                d.id,
                                d.baseStitchingPrice - 50,
                              );
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () {
                            store.updateDesignPrice(
                              d.id,
                              d.baseStitchingPrice + 50,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 3. Fabric Catalog Control
          ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: store.fabrics.length,
            itemBuilder: (_, i) {
              final f = store.fabrics[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: SwitchListTile(
                  title: Text('${f.name} (₹${f.pricePerMeter}/m)'),
                  subtitle: Text(f.inStock ? 'In Stock' : 'Out of Stock'),
                  value: f.inStock,
                  activeColor: AppTheme.deepRose,
                  onChanged: (val) => store.updateFabric(f.id, inStock: val),
                ),
              );
            },
          ),

          // 4. Daily Thought, Offers, Broadcast & Sales Reports
          _AdminDailyAndReportsTab(store: store),
        ],
      ),
    );
  }
}

class _AdminDailyAndReportsTab extends StatefulWidget {
  final AppDataService store;
  const _AdminDailyAndReportsTab({required this.store});

  @override
  State<_AdminDailyAndReportsTab> createState() =>
      _AdminDailyAndReportsTabState();
}

class _AdminDailyAndReportsTabState extends State<_AdminDailyAndReportsTab> {
  late final TextEditingController _thoughtCtrl;
  late final TextEditingController _offerCtrl;
  late final TextEditingController _discountCtrl;
  final _pushTitleCtrl = TextEditingController();
  final _pushBodyCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _thoughtCtrl =
        TextEditingController(text: widget.store.dailyContent.thoughtOfTheDay);
    _offerCtrl =
        TextEditingController(text: widget.store.dailyContent.offerTitle);
    _discountCtrl = TextEditingController(
      text: widget.store.dailyContent.discountPercent.toString(),
    );
  }

  @override
  void dispose() {
    _thoughtCtrl.dispose();
    _offerCtrl.dispose();
    _discountCtrl.dispose();
    _pushTitleCtrl.dispose();
    _pushBodyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Sales & Revenue Summary
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: AppTheme.luxuryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatBox(label: 'Total Orders', value: '${store.orders.length}'),
              _StatBox(label: 'Revenue', value: '₹${store.totalRevenue}'),
              _StatBox(label: 'Designs', value: '${store.designs.length}'),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Daily Thought & Festive Offer',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _thoughtCtrl,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'Thought of the Day (EN)'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: TextField(
                controller: _offerCtrl,
                decoration: const InputDecoration(labelText: 'Offer Title'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _discountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Discount %'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            store.updateDailyContent(
              thoughtEn: _thoughtCtrl.text,
              thoughtHi: store.dailyContent.thoughtOfTheDayHi,
              offerTitle: _offerCtrl.text,
              discountPercent: int.tryParse(_discountCtrl.text) ?? 10,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Daily Thought & Offer updated!')),
            );
          },
          child: const Text('Update Welcome Screen'),
        ),
        const SizedBox(height: 22),
        const Text(
          'Send Push Notification Alert',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _pushTitleCtrl,
          decoration: const InputDecoration(labelText: 'Notification Title'),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _pushBodyCtrl,
          decoration: const InputDecoration(labelText: 'Notification Message'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          icon: const Icon(Icons.send),
          label: const Text('Broadcast Alert'),
          onPressed: () {
            if (_pushTitleCtrl.text.trim().isEmpty) return;
            store.sendBroadcastNotification(
              _pushTitleCtrl.text.trim(),
              _pushBodyCtrl.text.trim(),
            );
            _pushTitleCtrl.clear();
            _pushBodyCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Broadcast sent to customers!')),
            );
          },
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.lightGold,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11.5),
        ),
      ],
    );
  }
}
