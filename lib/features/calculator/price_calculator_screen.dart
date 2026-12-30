import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/animations/gold_shimmer.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';
import '../../models/fabric_model.dart';
import '../../services/app_data_service.dart';
import '../order/custom_order_screen.dart';

class PriceCalculatorScreen extends StatefulWidget {
  final DesignModel? initialDesign;
  const PriceCalculatorScreen({super.key, this.initialDesign});

  @override
  State<PriceCalculatorScreen> createState() => _PriceCalculatorScreenState();
}

class _PriceCalculatorScreenState extends State<PriceCalculatorScreen> {
  DesignModel? _selectedDesign;
  FabricModel? _selectedFabric;
  bool _customerProvidedFabric = false;
  double _meters = 2.5;
  bool _addLining = true;
  bool _addEmbroidery = false;
  bool _addPiping = false;

  @override
  void initState() {
    super.initState();
    _selectedDesign = widget.initialDesign;
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;

    final design = _selectedDesign ?? store.designs.first;
    final fabric = _selectedFabric ?? store.fabrics.first;

    final fabricCost =
        _customerProvidedFabric ? 0 : (fabric.pricePerMeter * _meters).round();
    final stitchingCost = design.baseStitchingPrice;
    final addonsCost = (_addLining ? store.liningCharge : 0) +
        (_addEmbroidery ? store.embroideryCharge : 0) +
        (_addPiping ? store.pipingLatkanCharge : 0);
    final rawTotal = fabricCost + stitchingCost + addonsCost;
    final discount =
        (rawTotal * (store.rewardedBonusPercent / 100)).round();
    final total = rawTotal - discount;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('priceCalculator', lang)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Live Breakdown Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppTheme.luxuryGradient,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.lightGold.withOpacity(0.5)),
            ),
            child: Column(
              children: [
                Text(
                  AppStrings.get('totalEstimate', lang),
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 6),
                AnimatedRupeeCounter(
                  amount: total,
                  style: const TextStyle(
                    color: AppTheme.lightGold,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Divider(color: Colors.white24, height: 24),
                _RowItem(
                  label: AppStrings.get('fabricCost', lang),
                  value: '₹$fabricCost',
                ),
                _RowItem(
                  label: AppStrings.get('stitchingCharge', lang),
                  value: '₹$stitchingCost',
                ),
                _RowItem(
                  label: AppStrings.get('additionalMaterial', lang),
                  value: '₹$addonsCost',
                ),
                if (discount > 0)
                  _RowItem(
                    label: 'Rewarded Ad Coupon (${store.rewardedBonusPercent}%)',
                    value: '-₹$discount',
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            '1. Select Design Style',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<DesignModel>(
            value: design,
            items: store.designs
                .map(
                  (d) => DropdownMenuItem(
                    value: d,
                    child: Text('${d.title} (₹${d.baseStitchingPrice})'),
                  ),
                )
                .toList(),
            onChanged: (d) => setState(() => _selectedDesign = d),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('I will provide my own fabric'),
            subtitle: const Text('Fabric cost becomes ₹0'),
            value: _customerProvidedFabric,
            activeColor: AppTheme.deepRose,
            onChanged: (v) => setState(() => _customerProvidedFabric = v),
          ),
          if (!_customerProvidedFabric) ...[
            const SizedBox(height: 8),
            const Text(
              '2. Select Shop Fabric & Meters',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<FabricModel>(
              value: fabric,
              items: store.fabrics
                  .map(
                    (f) => DropdownMenuItem(
                      value: f,
                      child: Text('${f.name} (₹${f.pricePerMeter}/m)'),
                    ),
                  )
                  .toList(),
              onChanged: (f) => setState(() => _selectedFabric = f),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text('Meters: ${_meters.toStringAsFixed(1)} m'),
                Expanded(
                  child: Slider(
                    value: _meters,
                    min: 1.0,
                    max: 6.0,
                    divisions: 10,
                    activeColor: AppTheme.deepRose,
                    onChanged: (v) => setState(() => _meters = v),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          const Text(
            '3. Add-on Finishing & Embroidery',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          CheckboxListTile(
            title: Text('Inner Cotton/Crepe Lining (+₹${store.liningCharge})'),
            value: _addLining,
            activeColor: AppTheme.deepRose,
            onChanged: (v) => setState(() => _addLining = v ?? false),
          ),
          CheckboxListTile(
            title: Text('Custom Zari / Hand Embroidery (+₹${store.embroideryCharge})'),
            value: _addEmbroidery,
            activeColor: AppTheme.deepRose,
            onChanged: (v) => setState(() => _addEmbroidery = v ?? false),
          ),
          CheckboxListTile(
            title: Text('Piping, Dori & Latkan Tassels (+₹${store.pipingLatkanCharge})'),
            value: _addPiping,
            activeColor: AppTheme.deepRose,
            onChanged: (v) => setState(() => _addPiping = v ?? false),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              label: Text(AppStrings.get('bookThisDesign', lang)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CustomOrderScreen(preselectedDesign: design),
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

class _RowItem extends StatelessWidget {
  final String label;
  final String value;
  const _RowItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }
}
