import 'dart:async';
import 'dart:io';

import 'package:args/args.dart';
import 'package:heycrew_gateway/heycrew_gateway.dart';
import 'package:path/path.dart' as p;

/// The hub this gateway was built for: `dart compile exe --define=HEYCREW_HUB=https://...`.
const _builtFor = String.fromEnvironment('HEYCREW_HUB');

const _usage = '''
Connects the crew in HeyAgent on this PC to the HeyCrew app on your phone.

  heycrew setup --folder <project>   add the Lead and the Reviewer to HeyAgent
  heycrew [start] --hub <address>    connect this PC (the address is remembered)
''';

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(
      'hub',
      help: 'The address of the hub, like https://my-app.api.serverpod.space/',
    )
    ..addOption('name', help: 'The name of this PC on your phone')
    ..addOption('folder', help: 'setup: the project the crew works in')
    ..addFlag(
      'yes',
      abbr: 'y',
      negatable: false,
      help: 'setup: don’t ask before writing',
    )
    ..addFlag('help', abbr: 'h', negatable: false);
  final ArgResults args;
  try {
    args = parser.parse(arguments);
  } on FormatException catch (e) {
    stderr.writeln('${e.message}\n\n$_usage\n${parser.usage}');
    exitCode = 64;
    return;
  }
  final command = args.rest.firstOrNull ?? 'start';
  if (args.flag('help')) {
    stdout.writeln('$_usage\n${parser.usage}');
  } else if (command == 'setup') {
    exitCode = _setup(args.option('folder'), sure: args.flag('yes'));
  } else if (command == 'start') {
    exitCode = await _start(args);
  } else {
    stderr.writeln('There is no "$command".\n\n$_usage');
    exitCode = 64;
  }
}

Future<int> _start(ArgResults args) async {
  final settings = Settings.load();
  final hub =
      args.option('hub') ??
      Platform.environment['HEYCREW_HUB'] ??
      settings.hub ??
      (_builtFor.isEmpty ? null : _builtFor);
  final address = hub == null ? null : _address(hub);
  if (address == null) {
    stderr.writeln(
      hub == null
          ? 'Say where the hub is: heycrew start --hub https://…'
          : 'The hub needs an address with https://. Only a hub on this computer may do without: $hub',
    );
    return 64;
  }
  if (settings.hub != address) settings.hub = address;
  final gateway = Gateway(
    hub: address,
    settings: settings,
    heyAgent: heyAgentHome(),
    pcName: args.option('name'),
    print: stdout.writeln,
  );
  stdout.writeln('HeyCrew Gateway. Close it with Ctrl+C.');
  final signals = [
    ProcessSignal.sigint.watch().listen((_) => gateway.stop()),
    if (!Platform.isWindows)
      ProcessSignal.sigterm.watch().listen((_) => gateway.stop()),
  ];
  await gateway.run();
  for (final signal in signals) {
    unawaited(signal.cancel());
  }
  return 0;
}

/// Your messages and the secret of this PC go there, so it has to be encrypted.
String? _address(String text) {
  final uri = Uri.tryParse(text.trim());
  if (uri == null || uri.host.isEmpty) return null;
  final here = const {'localhost', '127.0.0.1', '::1'}.contains(uri.host);
  if (uri.scheme != 'https' && !(uri.scheme == 'http' && here)) return null;
  final address = uri.toString();
  return address.endsWith('/') ? address : '$address/';
}

int _setup(String? folder, {required bool sure}) {
  if (folder == null || !Directory(expandHome(folder)).existsSync()) {
    stderr.writeln(
      folder == null
          ? 'Say which project the crew works in: heycrew setup --folder <project>'
          : 'There is no folder $folder',
    );
    return 64;
  }
  final project = p.normalize(p.absolute(expandHome(folder)));
  final file = File(p.join(heyAgentHome().path, 'config.toml'));
  final before = file.existsSync() ? file.readAsStringSync() : '';
  final SetupResult result;
  try {
    result = addCrew(before, folder: project);
  } on Exception catch (e) {
    stderr.writeln('HeyAgent’s config has a mistake in it: $e\n${file.path}');
    return 1;
  }
  if (result.changes.isEmpty) {
    stdout.writeln('The crew is already in ${file.path}');
    return 0;
  }
  stdout.writeln('This goes into ${file.path}:');
  for (final change in result.changes) {
    stdout.writeln('  - $change');
  }
  if (!sure) {
    stdout.write('Okay? [y/N] ');
    final answer = stdin.readLineSync()?.trim().toLowerCase();
    if (answer != 'y' && answer != 'yes') {
      stdout.writeln('Nothing was changed.');
      return 0;
    }
  }
  if (before.isNotEmpty) {
    final stamp = DateTime.now().toIso8601String().replaceAll(
      RegExp('[:.]'),
      '-',
    );
    final copy = file.copySync('${file.path}.$stamp.bak');
    stdout.writeln('Your old config is kept in ${copy.path}');
  }
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(result.text);
  stdout.writeln(
    'Done. Restart HeyAgent (heyagent stop, then heyagent start), and then: heycrew start',
  );
  return 0;
}
