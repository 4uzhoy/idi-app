import 'package:domain/src/features/document/model/document.dart';

final class Invoice extends Document {
  const Invoice({required InvoiceID id, required super.status, required super.visitId}) : super(id: id);
}

final class InvoiceID extends DocumentID {
  const InvoiceID(super.value);
}
