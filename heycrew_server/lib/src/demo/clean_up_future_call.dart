import 'package:serverpod/serverpod.dart';

import 'demo_crew.dart';

/// Once a day: forgets the demo crews of visitors who left.
class CleanUpFutureCall extends FutureCall {
  Future<void> demos(Session session) => DemoCrew.cleanUp(session);
}
