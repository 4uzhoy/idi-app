import 'package:domain/src/features/document/repository/document_processor.dart';
import 'package:domain/src/features/merch/model/merch.dart';
import 'package:domain/src/features/merch/model/merch_content.dart';

abstract interface class MerchRepository implements DocumentProcessor<Merch>, DocumentContentProcessor<MerchContent> {}
