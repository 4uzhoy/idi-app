import 'package:domain/src/features/document/model/document.dart';

final class InvoiceContent extends DocumentContent {
  const InvoiceContent({required InvoiceContentID id}) : super(id: id);
}

final class InvoiceContentID extends DocumentContentID {
  const InvoiceContentID(super.value);
}
