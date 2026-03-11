import 'package:domain/domain.dart';
import 'package:domain/src/features/store/model/store.dart';

final class Visit extends Entity {
  const Visit({required VisitID id, required this.storeId, super.createdAt}) : super(id: id);

  final StoreID storeId;
}

final class VisitDraft extends ValueObject {
  const VisitDraft({required this.storeId});

  final StoreID storeId;

  @override
  List<Object?> get props => [storeId];
}

final class VisitID extends ID {
  const VisitID(super.value);
}
