import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../models/order_model.dart';
import '../../services/app_data_service.dart';
import 'custom_order_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<AppDataService>();
    final lang = store.lang;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.get('myOrders', lang)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.deepRose,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text(AppStrings.get('bookStitching', lang)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CustomOrderScreen()),
          );
        },
      ),
      body: store.orders.isEmpty
          ? const Center(child: Text('No stitching orders yet.'))
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 84),
              itemCount: store.orders.length,
              itemBuilder: (context, index) {
                final order = store.orders[index];
                final currentStep = order.status.index;

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              order.id,
                              style: const TextStyle(
                                color: AppTheme.antiqueGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.blushPink,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                lang == 'hi'
                                    ? order.status.labelHi
                                    : order.status.label,
                                style: const TextStyle(
                                  color: AppTheme.deepRose,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          order.designTitle,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${order.fabricSource} • ${order.fabricName ?? ""}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.mutedText,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // 6-Stage Real-time Status Tracker
                        Row(
                          children: List.generate(OrderStatus.values.length, (i) {
                            final done = i <= currentStep;
                            return Expanded(
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 2),
                                height: 6,
                                decoration: BoxDecoration(
                                  color: done
                                      ? AppTheme.deepRose
                                      : AppTheme.beige,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text('Pending', style: TextStyle(fontSize: 10)),
                            Text('Cutting', style: TextStyle(fontSize: 10)),
                            Text('Stitching', style: TextStyle(fontSize: 10)),
                            Text('Finishing', style: TextStyle(fontSize: 10)),
                            Text('Ready', style: TextStyle(fontSize: 10)),
                            Text('Delivered', style: TextStyle(fontSize: 10)),
                          ],
                        ),
                        const Divider(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Delivery: ${DateFormat('dd MMM').format(order.deliveryDate)}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppTheme.mutedText,
                              ),
                            ),
                            Text(
                              'Total: ₹${order.totalAmount}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: AppTheme.deepRose,
                              ),
                            ),
                          ],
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
