import 'package:domain/domain.dart';

final class Category extends Entity {
  const Category({required CategoryID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class CategoryID extends ID {
  const CategoryID(super.value);
}
