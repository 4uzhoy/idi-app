import 'package:domain/src/features/document/model/document.dart';

final class MerchContent extends DocumentContent {
  const MerchContent({required MerchContentID id}) : super(id: id);
}

final class MerchContentID extends DocumentContentID {
  const MerchContentID(super.value);
}
