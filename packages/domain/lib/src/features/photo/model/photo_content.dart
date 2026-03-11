import 'package:domain/src/features/document/model/document.dart';

final class PhotoContent extends DocumentContent {
  const PhotoContent({required PhotoContentID id}) : super(id: id);
}

final class PhotoContentID extends DocumentContentID {
  const PhotoContentID(super.value);
}
