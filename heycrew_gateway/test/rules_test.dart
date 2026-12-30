import 'dart:io';

import 'package:heycrew_gateway/heycrew_gateway.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:toml/toml.dart';

const names = {
  'lead': 'lead',
  'reviewer': 'reviewer',
  'code reviewer': 'reviewer',
};

void main() {
  group('a plan', () {
    test('is read from the reply', () {
      final plan = Plan.find('''
I looked at how sign-in works.

PLAN: Forgot password page
1. Add a reset link to the sign-in page (Lead)
2. Email a link that works once (30 minutes)
3. Check every change (Reviewer)
''', names)!;
      expect(plan.title, 'Forgot password page');
      expect(plan.said, 'I looked at how sign-in works.');
      expect(
        [for (final s in plan.steps) (s.text, s.role)],
        [
          ('Add a reset link to the sign-in page', 'lead'),
          ('Email a link that works once (30 minutes)', 'lead'),
          ('Check every change', 'reviewer'),
        ],
      );
    });

    test('may be written with markdown', () {
      final plan = Plan.find(
        '**PLAN: Dark mode**\n\n1. **Add** a theme **(Lead)**\n2) Check it [Code Reviewer].\n\nOkay?',
        names,
      )!;
      expect(plan.title, 'Dark mode');
      expect([for (final s in plan.steps) s.role], ['lead', 'reviewer']);
      expect(plan.steps.first.text, 'Add a theme');
      expect(plan.said, 'Okay?');
    });

    test('is not in an ordinary reply', () {
      expect(Plan.find('The plan is simple.\n1. Wait', names), isNull);
      expect(Plan.find('PLAN: later, once I know more.', names), isNull);
      expect(Plan.find('', names), isNull);
    });
  });

  group('an approved plan covers', () {
    late Directory temp;
    late String project;
    bool covers(String file, {String tool = 'Edit'}) =>
        planCovers(tool: tool, file: file, project: project);

    setUp(() {
      temp = Directory.systemTemp.createTempSync('heycrew');
      project = p.join(temp.path, 'project');
      Directory(p.join(project, 'lib')).createSync(recursive: true);
      Directory(p.join(temp.path, 'other')).createSync();
      File(p.join(project, 'lib', 'main.dart')).createSync();
    });
    tearDown(() => temp.deleteSync(recursive: true));

    test('normal files in the project', () {
      expect(covers(p.join(project, 'lib', 'main.dart')), isTrue);
      expect(covers(p.join(project, 'new', 'deep', 'a.dart')), isTrue);
      expect(covers(p.join(project, '.gitignore'), tool: 'Write'), isTrue);
    });

    test('nothing outside of it', () {
      expect(covers(p.join(temp.path, 'other', 'a.dart')), isFalse);
      expect(covers(p.join(project, '..', 'other', 'a.dart')), isFalse);
      expect(covers('${project}2/a.dart'), isFalse);
      expect(covers('lib/main.dart'), isFalse);
      expect(covers(project), isFalse);
      Link(p.join(project, 'out')).createSync(p.join(temp.path, 'other'));
      expect(covers(p.join(project, 'out', 'a.dart')), isFalse);
      Link(p.join(project, 'a.dart')).createSync(p.join(temp.path, 'nowhere'));
      expect(covers(p.join(project, 'a.dart')), isFalse);
    });

    test('nothing that runs by itself or is secret', () {
      for (final file in [
        '.git/hooks/pre-commit',
        '.claude/settings.json',
        '.github/workflows/a.yml',
        '.vscode/tasks.json',
        '.env',
        'api/.env.local',
        '.mcp.json',
      ]) {
        expect(covers(p.join(project, file)), isFalse, reason: file);
      }
    });

    test('no commands, and nothing without a known folder', () {
      final file = p.join(project, 'a.dart');
      expect(covers(file, tool: 'Bash'), isFalse);
      expect(planCovers(tool: 'Edit', file: file, project: null), isFalse);
      expect(covers(p.join(project, 'a' * 400)), isFalse);
    });
  });

  group('setup', () {
    test('writes a config HeyAgent can read', () {
      final result = addCrew('', folder: r'C:\Users\me\my "app"');
      final config = TomlDocument.parse(result.text).toMap();
      expect(config['general']['approval_timeout'], 240);
      expect(config['agents']['lead']['workdir'], 'C:/Users/me/my "app"');
      expect(config['agents']['reviewer']['permission'], 'read-only');
      expect(config['agents']['lead']['prompt'], contains('PLAN: '));
      expect(addCrew(result.text, folder: '/x').changes, isEmpty);
    });

    test('keeps what is there', () {
      const before = '''
# mine
[general]
approval_timeout = 90 # short
default_agent = "claude"

[agents.lead]
type = "codex"
workdir = "~/code"
''';
      final result = addCrew(before, folder: '/x');
      expect(result.text, contains('# mine'));
      expect(result.text, contains('default_agent = "claude"'));
      final config = TomlDocument.parse(result.text).toMap();
      expect(config['general']['approval_timeout'], 240);
      expect(config['agents']['lead'], {'type': 'codex', 'workdir': '~/code'});
      expect(config['agents']['reviewer']['workdir'], '/x');
    });
  });

  test('the secret stays the same, and is only yours to read', () {
    final temp = Directory.systemTemp.createTempSync('heycrew');
    addTearDown(() => temp.deleteSync(recursive: true));
    final secret = Settings.load(temp).secretFor('https://a/');
    expect(secret.length, greaterThan(40));
    expect(Settings.load(temp).secretFor('https://a/'), secret);
    expect(Settings.load(temp).secretFor('https://b/'), isNot(secret));
    if (!Platform.isWindows) {
      final mode = File(p.join(temp.path, 'gateway.json')).statSync().mode;
      expect(mode & 0x3F, 0);
    }
  });
}
