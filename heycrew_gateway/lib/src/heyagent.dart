import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// Where HeyAgent keeps its files, the same on each system as in HeyAgent itself.
Directory heyAgentHome([Map<String, String>? env]) {
  env ??= Platform.environment;
  final own = env['HEYAGENT_HOME'];
  if (own != null && own.isNotEmpty) return Directory(expandHome(own, env));
  final home = homeOf(env);
  if (Platform.isWindows) {
    return Directory(
      p.join(
        env['APPDATA'] ?? p.join(home, 'AppData', 'Roaming'),
        'HeyAgent',
      ),
    );
  }
  if (Platform.isMacOS) {
    return Directory(
      p.join(home, 'Library', 'Application Support', 'HeyAgent'),
    );
  }
  return Directory(
    p.join(env['XDG_CONFIG_HOME'] ?? p.join(home, '.config'), 'heyagent'),
  );
}

String homeOf(Map<String, String> env) =>
    env['HOME'] ?? env['USERPROFILE'] ?? Directory.current.path;

String expandHome(String path, [Map<String, String>? env]) =>
    path == '~' || path.startsWith('~/') || path.startsWith(r'~\')
    ? p.join(
        homeOf(env ?? Platform.environment),
        path.length > 2 ? path.substring(2) : '',
      )
    : path;

class HeyAgentAway implements Exception {
  HeyAgentAway(this.message);
  final String message;
  @override
  String toString() => message;
}

/// The local control channel of HeyAgent: one JSON object per line, on this computer only. The token for it stays
/// here and never goes to the hub.
class HeyAgentLink {
  HeyAgentLink._(this._socket, this.hello, this.events);

  final Socket _socket;

  /// HeyAgent's first message: its version and a snapshot of all agents.
  final Map<String, dynamic> hello;

  /// What happens from now on. Ends when HeyAgent stops.
  final Stream<Map<String, dynamic>> events;

  static Future<HeyAgentLink> connect(Directory home) async {
    final file = File(p.join(home.path, 'control.json'));
    final int port;
    final String token;
    try {
      final info = jsonDecode(await file.readAsString()) as Map;
      port = info['port'] as int;
      token = info['token'] as String;
    } on Object {
      throw HeyAgentAway(
        'HeyAgent isn’t running. Start it with: heyagent start',
      );
    }
    final Socket socket;
    try {
      socket = await Socket.connect(
        InternetAddress.loopbackIPv4,
        port,
        timeout: const Duration(seconds: 3),
      );
    } on SocketException {
      throw HeyAgentAway(
        'HeyAgent isn’t running. Start it with: heyagent start',
      );
    }
    final first = Completer<Map<String, dynamic>>();
    final events = StreamController<Map<String, dynamic>>();
    socket
        .cast<List<int>>()
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .listen(
          (line) {
            final Object? event;
            try {
              event = jsonDecode(line);
            } on FormatException {
              return;
            }
            if (event is! Map<String, dynamic>) return;
            if (!first.isCompleted) {
              first.complete(event);
            } else if (event['replay'] != true) {
              // HeyAgent repeats its recent past to everybody who connects. That is in the log already.
              events.add(event);
            }
          },
          onError: (Object _) {},
          onDone: () {
            if (!first.isCompleted) first.complete(const {});
            events.close();
          },
        );
    socket.write('${jsonEncode({'token': token})}\n');
    // After a crash the port can belong to another program, which never says hello.
    final hello = await first.future.timeout(
      const Duration(seconds: 6),
      onTimeout: () => const {},
    );
    if (hello['type'] != 'hello') {
      socket.destroy();
      throw HeyAgentAway(
        'HeyAgent doesn’t answer. Restart it with: heyagent stop, then heyagent start',
      );
    }
    // Without this, a line that breaks while writing ends the whole program.
    unawaited(socket.done.then((_) {}, onError: (Object _) {}));
    return HeyAgentLink._(socket, hello, events.stream);
  }

  void send(Map<String, Object?> command) =>
      _socket.write('${jsonEncode(command)}\n');

  void close() => _socket.destroy();
}
