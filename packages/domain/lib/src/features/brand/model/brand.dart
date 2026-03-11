import 'package:domain/domain.dart';

final class Brand extends Entity {
  const Brand({required BrandID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class BrandID extends ID {
  const BrandID(super.value);
}
