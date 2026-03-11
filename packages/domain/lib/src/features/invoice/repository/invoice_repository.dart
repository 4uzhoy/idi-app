import 'package:domain/src/features/document/repository/document_processor.dart';
import 'package:domain/src/features/invoice/model/invoice.dart';
import 'package:domain/src/features/invoice/model/invoice_content.dart';

abstract interface class InvoiceRepository
    implements DocumentProcessor<Invoice>, DocumentContentProcessor<InvoiceContent> {}
