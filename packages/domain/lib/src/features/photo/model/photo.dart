import 'package:domain/src/features/document/model/document.dart';

final class Photo extends Document {
  const Photo({required PhotoID id, required super.status, required super.visitId}) : super(id: id);
}

final class PhotoID extends DocumentID {
  const PhotoID(super.value);
}
