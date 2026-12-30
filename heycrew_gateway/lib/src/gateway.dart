import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:heycrew_client/heycrew_client.dart';

import 'foreman.dart';
import 'heyagent.dart';
import 'settings.dart';
import 'setup.dart';

/// Connects HeyAgent on this PC with the hub, and keeps it that way.
class Gateway {
  Gateway({
    required this.hub,
    required this.settings,
    required this.heyAgent,
    required this.print,
    String? pcName,
    this.beat = const Duration(seconds: 20),
    this.retry = const Duration(seconds: 2),
  }) : pcName = pcName ?? Platform.localHostname;

  final String hub;
  final Settings settings;
  final Directory heyAgent;
  final void Function(String line) print;
  final String pcName;
  final Duration beat;
  final Duration retry;

  static const _mostWaiting = 500;

  late final Client _client = Client(hub);
  late final String _secret = settings.secretFor(hub);
  StreamController<GatewayEvent>? _line;
  final _waiting = <GatewayEvent>[];
  bool _stopped = false;
  final _stop = Completer<void>();
  HeyAgentLink? _agentLink;
  String _lastSaid = '';

  void _tell(String line) {
    if (line == _lastSaid) return; // the same problem, every few seconds
    _lastSaid = line;
    print(line);
  }

  Future<void> run() async {
    while (!_stopped) {
      await _pair();
      if (_stopped) break;
      final HeyAgentLink link;
      try {
        link = await HeyAgentLink.connect(heyAgent);
      } on HeyAgentAway catch (e) {
        _tell(e.message);
        await _wait(retry * 2);
        continue;
      }
      _agentLink = link;
      try {
        await _work(link);
      } finally {
        link.close();
        _agentLink = null;
      }
    }
    _client.close();
  }

  void stop() {
    if (_stopped) return;
    _stopped = true;
    _stop.complete();
    _agentLink?.close();
    unawaited(_line?.close());
  }

  Future<void> _wait(Duration time) =>
      Future.any([Future<void>.delayed(time), _stop.future]);

  /// Shows a code until somebody typed it on their phone.
  Future<void> _pair() async {
    var code = '';
    var since = DateTime.now();
    while (!_stopped) {
      try {
        if (await _client.gateway.isPaired(_secret)) {
          if (code.isNotEmpty) print('Your phone is connected.');
          return;
        }
        final age = DateTime.now().difference(since);
        if (code.isEmpty || age > const Duration(minutes: 9)) {
          code = await _client.gateway.requestCode(_secret, pcName);
          since = DateTime.now();
          print(
            '\nType this code in the HeyCrew app:\n\n    ${code.split('').join(' ')}\n',
          );
        }
      } on HubProblem {
        continue; // paired in between
      } on Exception {
        _tell('Can’t reach the hub at $hub. Trying again.');
        await _wait(retry * 2);
      }
      await _wait(retry);
    }
  }

  /// Until HeyAgent goes away, or this PC was removed on the phone.
  Future<void> _work(HeyAgentLink link) async {
    final Foreman foreman;
    final config = HeyAgentConfig.read(heyAgent);
    try {
      foreman = Foreman(
        hello: link.hello,
        tellHeyAgent: link.send,
        tellHub: _toHub,
        projectOf: (role) {
          final folder = config.folderOf(role);
          return folder == null ? null : expandHome(folder);
        },
        permissions: settings.permissions,
        savePermissions: (all) => settings.permissions = all,
        log: print,
      );
    } on StateError {
      _tell(
        'HeyAgent has no Lead yet. Add the crew with: heycrew setup --folder <your project>, then restart HeyAgent.',
      );
      await _wait(retry * 5);
      return;
    }
    _waiting.clear();
    final gone = Completer<void>();
    final events = link.events.listen(
      foreman.heard,
      onDone: () {
        if (!gone.isCompleted) gone.complete();
      },
    );
    var removed = false;
    var tries = 0;
    while (!gone.isCompleted && !_stopped && !removed) {
      final began = DateTime.now();
      removed = await _connect(foreman, gone.future);
      if (removed || gone.isCompleted || _stopped) break;
      if (DateTime.now().difference(began) > const Duration(minutes: 1)) {
        tries = 0;
      }
      _tell('Lost the hub. Connecting again.');
      // Not all at the same moment after the hub restarted.
      final wait = retry * min(1 << min(tries++, 4), 15);
      await Future.any([
        _wait(wait * (0.5 + Random().nextDouble())),
        gone.future,
      ]);
    }
    if (removed) {
      // Nobody can answer any more.
      await foreman.command(StopCrew());
      print('This PC was removed on the phone.');
    }
    await events.cancel();
    if (gone.isCompleted) {
      if (!_stopped) print('HeyAgent was closed.');
      foreman.heyAgentGone();
    } else {
      foreman.dispose();
    }
  }

  /// One connection to the hub, until it breaks. True when the hub doesn't know this PC any more.
  Future<bool> _connect(Foreman foreman, Future<void> gone) async {
    final line = StreamController<GatewayEvent>();
    final over = Completer<bool>();
    void end(bool removed) {
      if (!over.isCompleted) over.complete(removed);
    }

    line.add(foreman.helloToHub(pcName));
    _waiting
      ..forEach(line.add)
      ..clear();
    _line = line;
    var greeted = false;
    final commands = _client.gateway
        .connect(_secret, line.stream)
        .listen(
          (command) => unawaited(foreman.command(command)),
          onError: (Object e) => end(e is NotPaired),
          onDone: () => end(false),
          cancelOnError: true,
        );
    final heart = Timer.periodic(beat, (_) {
      if (!line.isClosed) line.add(GatewayHeartbeat());
    });
    unawaited(
      Future<void>.delayed(const Duration(seconds: 1)).then((_) {
        if (over.isCompleted || greeted) return;
        greeted = true;
        _tell('$pcName is connected. Your crew is ready on your phone.');
      }),
    );
    unawaited(gone.then((_) => end(false)));
    unawaited(_stop.future.then((_) => end(false)));
    final removed = await over.future;
    heart.cancel();
    _line = null;
    // Gives the last events a moment to leave before the line closes.
    unawaited(line.close());
    await commands.cancel().timeout(
      const Duration(seconds: 2),
      onTimeout: () {},
    );
    return removed;
  }

  void _toHub(GatewayEvent event) {
    final line = _line;
    if (line != null && !line.isClosed) {
      line.add(event);
    } else if (event is! PhaseChanged && event is! CrewChanged) {
      // The next hello says how things stand, so only what happened has to wait.
      _waiting.add(event);
      if (_waiting.length > _mostWaiting) _waiting.removeAt(0);
    }
  }
}
