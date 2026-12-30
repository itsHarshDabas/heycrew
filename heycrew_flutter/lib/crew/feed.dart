import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:heycrew_client/heycrew_client.dart';

/// Everything the phone knows about one PC, kept up to date by the hub.
class CrewFeed extends ChangeNotifier {
  CrewFeed(this.pc, {Stream<CrewUpdate> Function()? watch}) : _watch = watch {
    if (watch != null) _connect();
  }

  final Stream<CrewUpdate> Function()? _watch;
  Pc pc;
  List<CrewTask> tasks = [];
  List<Entry> entries = [];
  List<Ask> asks = [];

  /// False until the first picture of everything is here.
  bool loaded = false;

  /// The line to the hub. When it breaks, the feed keeps trying.
  bool connected = false;

  StreamSubscription<CrewUpdate>? _line;
  Timer? _retry;
  Timer? _expiry;
  var _tries = 0;
  var _closed = false;

  void _connect() {
    if (_closed) return;
    _line = _watch!().listen(
      apply,
      onError: (_) => _again(),
      onDone: _again,
      cancelOnError: true,
    );
  }

  void _again() {
    if (_closed || (_retry?.isActive ?? false)) return;
    connected = false;
    notifyListeners();
    final wait = [1, 2, 4, 8, 15][_tries.clamp(0, 4)];
    _tries++;
    _retry = Timer(Duration(seconds: wait), _connect);
  }

  /// Try right now, for example when the app is opened again.
  void hurry() {
    if (connected || !(_retry?.isActive ?? false)) return;
    _retry!.cancel();
    _tries = 0;
    _connect();
  }

  void apply(CrewUpdate update) {
    pc = update.pc ?? pc;
    if (update.snapshot) {
      tasks = update.tasks;
      entries = update.entries;
      asks = update.asks;
      loaded = true;
    } else {
      tasks = _merge(tasks, update.tasks, (t) => t.id);
      entries = _merge(entries, update.entries, (e) => e.id);
      asks = _merge(asks, update.asks, (a) => a.id);
    }
    connected = true;
    _tries = 0;
    _watchExpiry();
    notifyListeners();
  }

  static List<T> _merge<T>(
    List<T> known,
    List<T> news,
    Object? Function(T) id,
  ) {
    if (news.isEmpty) return known;
    final all = [...known];
    for (final item in news) {
      final at = all.lastIndexWhere((k) => id(k) == id(item));
      at < 0 ? all.add(item) : all[at] = item;
    }
    return all;
  }

  /// The question that waits for you. A question whose time is up doesn't count any more.
  Ask? get open {
    if (!pc.online) return null;
    final now = DateTime.now();
    for (final ask in asks.reversed) {
      if (ask.answer == null && ask.expiresAt.isAfter(now)) return ask;
    }
    return null;
  }

  void _watchExpiry() {
    _expiry?.cancel();
    final ask = open;
    if (ask == null) return;
    _expiry = Timer(
      ask.expiresAt.difference(DateTime.now()) + const Duration(seconds: 1),
      notifyListeners,
    );
  }

  bool get busy => const {
    CrewPhase.planning,
    CrewPhase.building,
    CrewPhase.checking,
  }.contains(pc.phase);

  CrewTask? get task => tasks.where((t) => t.id == pc.taskId).firstOrNull;

  @override
  void dispose() {
    _closed = true;
    _retry?.cancel();
    _expiry?.cancel();
    unawaited(_line?.cancel());
    super.dispose();
  }
}
