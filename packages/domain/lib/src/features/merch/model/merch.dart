import 'package:domain/src/features/document/model/document.dart';

final class Merch extends Document {
  const Merch({required MerchID id, required super.status, required super.visitId}) : super(id: id);
}

final class MerchID extends DocumentID {
  const MerchID(super.value);
}
