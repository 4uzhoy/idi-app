import 'package:domain/domain.dart';

final class Activity extends Entity {
  const Activity({required ActivityID id, required this.code, required this.title}) : super(id: id, name: title);

  final String code;
  final String title;
}

final class ActivityID extends ID {
  const ActivityID(super.value);
}
