import 'dart:io';

import 'package:path/path.dart' as p;

/// The tools of Claude Code that change one file and nothing else.
const editTools = {'Write', 'Edit', 'MultiEdit', 'NotebookEdit'};

/// HeyAgent cuts what it tells about a tool call here, so anything this long may have more to it.
const heyAgentCut = 400;

/// Files that make something run by itself, or hold your secrets. An approved plan doesn't cover these.
final _special = RegExp(
  r'(^|/)(\.git|\.claude|\.github|\.vscode|\.idea|\.husky|\.ssh)(/|$)|(^|/)(\.env[^/]*|\.mcp\.json|\.npmrc|\.envrc)$',
  caseSensitive: false,
);

/// Whether an approved plan covers this edit: a normal file inside the project folder.
///
/// When anything is unclear the answer is no, and then you get the question on your phone.
bool planCovers({
  required String tool,
  required String file,
  required String? project,
}) {
  if (!editTools.contains(tool) || project == null || project.isEmpty) {
    return false;
  }
  if (file.isEmpty || file.length >= heyAgentCut || !p.isAbsolute(file)) {
    return false;
  }
  final String root;
  final String target;
  try {
    root = Directory(project).resolveSymbolicLinksSync();
    target = _real(p.normalize(file));
  } on FileSystemException {
    return false;
  }
  if (!p.isWithin(root, target)) return false;
  final inside = p.split(p.relative(target, from: root)).join('/');
  return !_special.hasMatch(inside);
}

/// The path with every link followed, also when the file itself doesn't exist yet.
String _real(String path) {
  final type = FileSystemEntity.typeSync(path, followLinks: false);
  if (type != FileSystemEntityType.notFound) {
    return File(path).resolveSymbolicLinksSync();
  }
  final parent = p.dirname(path);
  if (parent == path) return path;
  return p.join(_real(parent), p.basename(path));
}
