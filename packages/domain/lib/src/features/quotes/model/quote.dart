import 'package:domain/domain.dart';

final class QuoteEntity extends Entity {
  const QuoteEntity({required this.text, required this.author, required QuoteID id}) : super(id: id);
  final String text;
  final String author;
}

final class QuoteID extends ID {
  const QuoteID(super.value);
}
