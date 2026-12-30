enum OrderStatus {
  pending,
  cutting,
  stitching,
  finishing,
  ready,
  delivered,
}

extension OrderStatusExt on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.cutting:
        return 'Cutting';
      case OrderStatus.stitching:
        return 'Stitching';
      case OrderStatus.finishing:
        return 'Finishing';
      case OrderStatus.ready:
        return 'Ready';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  String get labelHi {
    switch (this) {
      case OrderStatus.pending:
        return 'लंबित';
      case OrderStatus.cutting:
        return 'कटिंग';
      case OrderStatus.stitching:
        return 'सिलाई';
      case OrderStatus.finishing:
        return 'फिनिशिंग';
      case OrderStatus.ready:
        return 'तैयार';
      case OrderStatus.delivered:
        return 'डिलीवर';
    }
  }
}

class OrderModel {
  final String id;
  final String userId;
  final String customerName;
  final String customerPhone;
  final String designId;
  final String designTitle;
  final String? customImagePath;
  final String fabricSource; // "Customer Provided" or "Shop Provided"
  final String? fabricName;
  final Map<String, String> measurements;
  final Map<String, int> costBreakdown;
  final int totalAmount;
  DateTime deliveryDate;
  final String pickupAddress;
  OrderStatus status;
  String paymentStatus;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.customerName,
    required this.customerPhone,
    required this.designId,
    required this.designTitle,
    this.customImagePath,
    required this.fabricSource,
    this.fabricName,
    required this.measurements,
    required this.costBreakdown,
    required this.totalAmount,
    required this.deliveryDate,
    required this.pickupAddress,
    this.status = OrderStatus.pending,
    this.paymentStatus = 'Advance Pending',
    required this.createdAt,
  });
}
