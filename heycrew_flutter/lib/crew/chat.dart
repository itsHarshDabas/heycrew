import 'package:heycrew_client/heycrew_client.dart';

import 'feed.dart';

/// One thing in the chat.
sealed class ChatItem {
  const ChatItem(this.at);
  final DateTime at;
}

class Line extends ChatItem {
  Line(this.entry, {this.sameSpeaker = false}) : super(entry.at);
  final Entry entry;

  /// The one before was from the same crew member, so the name isn't shown again.
  final bool sameSpeaker;
}

class Steps extends ChatItem {
  Steps(this.entries) : super(entries.first.at);
  final List<Entry> entries;

  /// The last one is still going on.
  bool running = false;
}

class Question extends ChatItem {
  Question(this.ask) : super(ask.at);
  final Ask ask;
}

/// The chat: messages, steps that belong together, and questions, in the order they happened.
List<ChatItem> chatOf(CrewFeed feed) {
  final all = <(DateTime, Object)>[
    for (final entry in feed.entries) (entry.at, entry),
    for (final ask in feed.asks) (ask.at, ask),
  ];
  // Sorting has to keep the order of things that happened at the same moment.
  final order = {for (final (i, item) in all.indexed) item.$2: i};
  all.sort((a, b) {
    final time = a.$1.compareTo(b.$1);
    return time != 0 ? time : order[a.$2]! - order[b.$2]!;
  });

  final items = <ChatItem>[];
  for (final (_, thing) in all) {
    final last = items.lastOrNull;
    switch (thing) {
      case Ask():
        items.add(Question(thing));
      case Entry(kind: EntryKind.step):
        if (last is Steps && last.entries.last.role == thing.role) {
          last.entries.add(thing);
        } else {
          items.add(Steps([thing]));
        }
      case Entry():
        items.add(
          Line(
            thing,
            sameSpeaker:
                thing.kind == EntryKind.said &&
                last is Line &&
                last.entry.kind == EntryKind.said &&
                last.entry.role == thing.role &&
                last.entry.taskId == thing.taskId,
          ),
        );
    }
  }
  final last = items.lastOrNull;
  if (last is Steps && feed.busy && feed.pc.online && feed.open == null) {
    last.running = true;
  }
  return items;
}
