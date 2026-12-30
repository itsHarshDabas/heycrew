import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:path/path.dart' as p;

import 'heyagent.dart';

/// What the gateway remembers: its secret for the hub, and what each of the crew may do.
class Settings {
  Settings._(this._file, this._values);

  final File _file;
  final Map<String, dynamic> _values;

  static Directory folder([Map<String, String>? env]) {
    env ??= Platform.environment;
    final own = env['HEYCREW_HOME'];
    if (own != null && own.isNotEmpty) return Directory(expandHome(own, env));
    final home = homeOf(env);
    if (Platform.isWindows) {
      return Directory(
        p.join(env['APPDATA'] ?? p.join(home, 'AppData', 'Roaming'), 'HeyCrew'),
      );
    }
    return Directory(
      p.join(env['XDG_CONFIG_HOME'] ?? p.join(home, '.config'), 'heycrew'),
    );
  }

  static Settings load([Directory? folder]) {
    final file = File(
      p.join((folder ?? Settings.folder()).path, 'gateway.json'),
    );
    var values = <String, dynamic>{};
    try {
      final read = jsonDecode(file.readAsStringSync());
      if (read is Map<String, dynamic>) values = read;
    } on Object {
      // The first start, or a damaged file. Then this PC pairs again.
    }
    return Settings._(file, values);
  }

  String? get hub => _values['hub'] as String?;
  set hub(String? value) => _set('hub', value);

  /// Made up here, once for each hub. The hub only keeps a hash of it.
  String secretFor(String hub) {
    final secrets = _values['secrets'];
    final all = secrets is Map ? {...secrets} : <String, dynamic>{};
    final known = all[hub];
    if (known is String) return known;
    final random = Random.secure();
    final secret = base64UrlEncode([
      for (var i = 0; i < 32; i++) random.nextInt(256),
    ]);
    _set('secrets', {...all, hub: secret});
    return secret;
  }

  Map<String, String> get permissions => {
    if (_values['permissions'] case final Map<String, dynamic> kept)
      for (final MapEntry(:key, :value) in kept.entries)
        if (value is String) key: value,
  };
  set permissions(Map<String, String> value) => _set('permissions', value);

  void _set(String key, Object? value) {
    _values[key] = value;
    _file.parent.createSync(recursive: true);
    final next = File('${_file.path}.new');
    next.writeAsStringSync('');
    if (!Platform.isWindows) Process.runSync('chmod', ['600', next.path]);
    next.writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert(_values),
      flush: true,
    );
    next.renameSync(_file.path);
  }
}
