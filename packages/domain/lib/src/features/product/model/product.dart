import 'package:domain/domain.dart';

final class Product extends Entity {
  const Product({required ProductID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class ProductID extends ID {
  const ProductID(super.value);
}
