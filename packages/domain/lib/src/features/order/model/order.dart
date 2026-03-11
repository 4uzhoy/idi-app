import 'package:domain/src/features/document/model/document.dart';

final class Order extends Document {
  const Order({required OrderID id, required super.status, required super.visitId}) : super(id: id);
}

final class OrderID extends DocumentID {
  const OrderID(super.value);
}
