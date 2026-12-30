import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Without 0/O and 1/I/L, which look alike on a screen across the room.
const _letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
const codeLength = 6;

final _random = Random.secure();

String newCode() => [
  for (var i = 0; i < codeLength; i++)
    _letters[_random.nextInt(_letters.length)],
].join();

/// The hub only keeps this, so a leaked database lets nobody pretend to be your PC.
String hashOf(String secret) => sha256.convert(utf8.encode(secret)).toString();

/// A few tries per person, so that nobody can guess the code on your screen.
class Tries {
  Tries(this.limit, this.window);

  final int limit;
  final Duration window;
  final _seen = <String, List<DateTime>>{};

  bool take(String who) {
    final since = DateTime.now().subtract(window);
    _seen.removeWhere((_, times) => times.last.isBefore(since));
    final times = _seen.putIfAbsent(who, () => [])
      ..removeWhere((t) => t.isBefore(since));
    if (times.length >= limit) return false;
    times.add(DateTime.now());
    return true;
  }
}
