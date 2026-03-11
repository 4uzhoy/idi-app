import 'package:domain/src/features/document/model/document.dart';

final class OrderContent extends DocumentContent {
  const OrderContent({required OrderContentID id}) : super(id: id);
}

final class OrderContentID extends DocumentContentID {
  const OrderContentID(super.value);
}
