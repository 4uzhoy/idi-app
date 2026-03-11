import 'package:domain/domain.dart';

final class Store extends Entity {
  const Store({required StoreID id, super.name}) : super(id: id);
}

final class StoreID extends ID {
  const StoreID(super.value);
}
