import 'package:heycrew_client/heycrew_client.dart';

/// What you can tell the crew of one PC.
class CrewActions {
  const CrewActions(this._crew, this._pc);

  final EndpointCrew _crew;
  final UuidValue _pc;

  Future<void> say(String text) => _crew.say(_pc, text);

  Future<void> answer(Ask ask, AskAnswer answer, {String? text}) =>
      _crew.answer(_pc, ask.id!, answer, text: text);

  Future<void> stop() => _crew.stop(_pc);

  Future<void> pickModel(String role, String model) =>
      _crew.pickModel(_pc, role, model);

  Future<void> pickPermission(String role, String permission) =>
      _crew.pickPermission(_pc, role, permission);
}
