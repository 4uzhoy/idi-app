import 'package:domain/domain.dart';

final class Price extends Entity {
  const Price({required PriceID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class PriceID extends ID {
  const PriceID(super.value);
}
