import 'package:domain/domain.dart';
import 'package:domain/src/features/order/model/order.dart';
import 'package:domain/src/features/price/model/price.dart';

abstract interface class PriceRepository implements Restorable<Price> {
  Future<Entities<Price>> byOrder(OrderID orderId);
}
