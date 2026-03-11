import 'package:domain/domain.dart';

final class Payment extends Entity {
  const Payment({required PaymentID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class PaymentID extends ID {
  const PaymentID(super.value);
}
