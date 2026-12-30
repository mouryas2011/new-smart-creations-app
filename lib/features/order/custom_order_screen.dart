import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../models/design_model.dart';
import '../../models/fabric_model.dart';
import '../../models/order_model.dart';
import '../../services/app_data_service.dart';

class CustomOrderScreen extends StatefulWidget {
  final DesignModel? preselectedDesign;
  const CustomOrderScreen({super.key, this.preselectedDesign});

  @override
  State<CustomOrderScreen> createState() => _CustomOrderScreenState();
}

class _CustomOrderScreenState extends State<CustomOrderScreen> {
  int _step = 0;
  DesignModel? _selectedDesign;
  FabricModel? _selectedFabric;
  String _fabricSource = 'Shop Provided';
  String? _referenceImageName;

  final _bustCtrl = TextEditingController(text: '36');
  final _waistCtrl = TextEditingController(text: '30');
  final _hipCtrl = TextEditingController(text: '39');
  final _shoulderCtrl = TextEditingController(text: '14.5');
  final _sleeveCtrl = TextEditingController(text: '17');
  final _lengthCtrl = TextEditingController(text: '44');
  final _addressCtrl =
      TextEditingController(text: 'TP Nagar, Korba, Chhattisgarh 495677');
  DateTime _deliveryDate = DateTime.now().add(const Duration(days: 6));

  @override
  void initState() {
    super.initState();
    _selectedDesign = widget.preselectedDesign;
  }

  @override
  void dispose() {
    _bustCtrl.dispose();
    _waistCtrl.dispose();
    _hipCtrl.dispose();
    _shoulderCtrl.dispose();
    _sleeveCtrl.dispose();
    _lengthCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickReferencePhoto() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75, // Automatic client-side compression before upload
    );
    if (file != null) {
      setState(() => _referenceImageName = file.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;
    final design = _selectedDesign ?? store.designs.first;
    final fabric = _selectedFabric ?? store.fabrics.first;

    final fabricCost =
        _fabricSource == 'Customer Provided' ? 0 : fabric.pricePerMeter * 2;
    final stitchingCost = design.baseStitchingPrice;
    final addonCost = store.liningCharge;
    final total = fabricCost + stitchingCost + addonCost;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('bookStitching', lang)),
      ),
      body: Stepper(
        currentStep: _step,
        onStepContinue: () {
          if (_step < 2) {
            setState(() => _step += 1);
          } else {
            final newOrder = OrderModel(
              id: 'NSC-${1043 + store.orders.length}',
              userId: 'u_priya',
              customerName: store.userName,
              customerPhone: store.userPhone,
              designId: design.id,
              designTitle: design.title,
              customImagePath: _referenceImageName,
              fabricSource: _fabricSource,
              fabricName: _fabricSource == 'Customer Provided'
                  ? 'Customer Fabric'
                  : '${fabric.name} (2m)',
              measurements: {
                'Bust': '${_bustCtrl.text}"',
                'Waist': '${_waistCtrl.text}"',
                'Hip': '${_hipCtrl.text}"',
                'Shoulder': '${_shoulderCtrl.text}"',
                'Sleeve': '${_sleeveCtrl.text}"',
                'Length': '${_lengthCtrl.text}"',
              },
              costBreakdown: {
                'Fabric Cost': fabricCost,
                'Stitching Charges': stitchingCost,
                'Additional Material': addonCost,
              },
              totalAmount: total,
              deliveryDate: _deliveryDate,
              pickupAddress: _addressCtrl.text,
              status: OrderStatus.pending,
              paymentStatus: 'Booking Confirmed (Pay at Studio/UPI)',
              createdAt: DateTime.now(),
            );
            store.addOrder(newOrder);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Order ${newOrder.id} booked with Komal Ashish Studio!'),
              ),
            );
            Navigator.pop(context);
          }
        },
        onStepCancel: () {
          if (_step > 0) setState(() => _step -= 1);
        },
        steps: [
          Step(
            title: const Text('Design & Fabric Choice'),
            isActive: _step >= 0,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<DesignModel>(
                  value: design,
                  decoration: const InputDecoration(labelText: 'Select Design'),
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
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'Shop Provided',
                      label: Text('Shop Fabric'),
                    ),
                    ButtonSegment(
                      value: 'Customer Provided',
                      label: Text('My Own Fabric'),
                    ),
                  ],
                  selected: {_fabricSource},
                  onSelectionChanged: (s) =>
                      setState(() => _fabricSource = s.first),
                ),
                if (_fabricSource == 'Shop Provided') ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<FabricModel>(
                    value: fabric,
                    decoration: const InputDecoration(labelText: 'Select Fabric'),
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
                ],
              ],
            ),
          ),
          Step(
            title: const Text('Body Measurements (Inches)'),
            isActive: _step >= 1,
            content: Column(
              children: [
                if (store.savedMeasurements.isNotEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ActionChip(
                      avatar: const Icon(Icons.straighten, size: 16),
                      label: Text('Load "${store.savedMeasurements.first.label}"'),
                      onPressed: () {
                        final m = store.savedMeasurements.first;
                        _bustCtrl.text = m.bust;
                        _waistCtrl.text = m.waist;
                        _hipCtrl.text = m.hip;
                        _shoulderCtrl.text = m.shoulder;
                        _sleeveCtrl.text = m.sleeve;
                        _lengthCtrl.text = m.length;
                      },
                    ),
                  ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _bustCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Bust'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _waistCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Waist'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _hipCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Hip'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _shoulderCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Shoulder'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _sleeveCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Sleeve'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _lengthCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Length'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Reference, Delivery & Confirm'),
            isActive: _step >= 2,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OutlinedButton.icon(
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(
                    _referenceImageName ?? AppStrings.get('uploadReference', lang),
                  ),
                  onPressed: _pickReferencePhoto,
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today, color: AppTheme.deepRose),
                  title: const Text('Preferred Delivery Date'),
                  subtitle: Text(DateFormat('dd MMM yyyy').format(_deliveryDate)),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _deliveryDate,
                      firstDate: DateTime.now().add(const Duration(days: 2)),
                      lastDate: DateTime.now().add(const Duration(days: 60)),
                    );
                    if (picked != null) setState(() => _deliveryDate = picked);
                  },
                ),
                TextField(
                  controller: _addressCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Pickup / Delivery Address',
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.beige,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Order Estimate',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '₹$total',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          color: AppTheme.deepRose,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
