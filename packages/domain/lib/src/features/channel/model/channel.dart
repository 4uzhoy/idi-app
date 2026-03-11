import 'package:domain/domain.dart';

final class Channel extends Entity {
  const Channel({required ChannelID id, super.name}) : super(id: id);
}

final class ChannelID extends ID {
  const ChannelID(super.value);
}
