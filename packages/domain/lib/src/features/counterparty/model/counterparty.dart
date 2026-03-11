import 'package:domain/domain.dart';

final class Counterparty extends Entity {
  const Counterparty({required CounterpartyID id, super.name}) : super(id: id);
}

final class CounterpartyID extends ID {
  const CounterpartyID(super.value);
}
