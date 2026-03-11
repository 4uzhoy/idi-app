import 'package:domain/domain.dart';
import 'package:domain/src/features/document/model/document_status.dart';
import 'package:domain/src/features/visit/model/visit.dart';

base class Document extends Entity {
  const Document({required DocumentID id, required this.status, required this.visitId}) : super(id: id);

  final DocumentStatus status;
  final VisitID visitId;
}

base class DocumentID extends ID {
  const DocumentID(super.value);
}

base class DocumentContent extends Entity {
  const DocumentContent({required DocumentContentID id}) : super(id: id);
}

base class DocumentContentID extends ID {
  const DocumentContentID(super.value);
}
