import 'package:flutter_test/flutter_test.dart';
import 'package:new_smart_creations/services/app_data_service.dart';

void main() {
  test('AppDataService initializes with NSC designs and all 8 fabrics', () {
    final service = AppDataService();
    expect(service.designs.length, greaterThanOrEqualTo(7));
    expect(service.fabrics.length, 8);
    expect(service.authenticateAdmin('2026'), isTrue);
    expect(service.authenticateAdmin('0000'), isFalse);
  });

  test('Admin price update reflects immediately', () {
    final service = AppDataService();
    final firstId = service.designs.first.id;
    service.updateDesignPrice(firstId, 999);
    expect(service.designs.first.baseStitchingPrice, 999);
  });
}
