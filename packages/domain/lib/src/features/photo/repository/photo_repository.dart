import 'package:domain/src/features/document/repository/document_processor.dart';
import 'package:domain/src/features/photo/model/photo.dart';
import 'package:domain/src/features/photo/model/photo_content.dart';

abstract interface class PhotoRepository implements DocumentProcessor<Photo>, DocumentContentProcessor<PhotoContent> {}
