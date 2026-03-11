import 'package:domain/src/features/document/repository/document_processor.dart';
import 'package:domain/src/features/order/model/order.dart';
import 'package:domain/src/features/order/model/order_content.dart';

abstract interface class OrderRepository implements DocumentProcessor<Order>, DocumentContentProcessor<OrderContent> {}
