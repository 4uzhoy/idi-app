import 'package:domain/domain.dart';
import 'package:domain/src/features/order/model/order.dart';
import 'package:domain/src/features/payment/model/payment.dart';

abstract interface class PaymentRepository implements Restorable<Payment> {
  Future<Entities<Payment>> byOrder(OrderID orderId);
}
