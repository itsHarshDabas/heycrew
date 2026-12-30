import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:heycrew/client.dart';
import 'package:heycrew/crew/chat.dart';
import 'package:heycrew/crew/feed.dart';
import 'package:heycrew/crew/log.dart';
import 'package:heycrew/crew/words.dart';
import 'package:heycrew_client/heycrew_client.dart';

import 'crew_data.dart';

CrewFeed feedOf(CrewUpdate update) => CrewFeed(update.pc!)..apply(update);

void main() {
  test('steps are told in the past once they are over', () {
    expect(stepWords('Reading main.dart', over: false), (
      'Reading',
      'main.dart',
    ));
    expect(stepWords('Writing a.dart', over: true), ('Wrote', 'a.dart'));
    expect(stepWords('Running flutter test', over: true), (
      'Ran',
      'flutter test',
    ));
    expect(stepWords('Searching for limit', over: true), (
      'Searched for limit',
      '',
    ));
    expect(stepWords('Working', over: true), ('Working', ''));
  });

  test('the clock and the day', () {
    expect(clock(DateTime(2026, 1, 1, 0, 5)), '12:05 AM');
    expect(clock(DateTime(2026, 1, 1, 18, 2)), '6:02 PM');
    expect(clock(DateTime(2026, 1, 1, 18, 2), h24: true), '18:02');
    final now = DateTime(2026, 12, 30, 0, 10);
    expect(day(DateTime(2026, 12, 29, 23, 50), now: now), 'Yesterday');
    expect(day(DateTime(2026, 12, 1), now: now), '1 December');
  });

  group('the headline', () {
    test('an open question wins over what the crew does', () {
      final feed = feedOf(
        all(
          pc(phase: CrewPhase.building, role: 'lead'),
          asks: [ask(AskKind.plan)],
        ),
      );
      expect(headline(feed), ('Your call', 'Lead has a plan for you'));
    });

    test('an offline PC wins over everything', () {
      final feed = feedOf(all(pc(online: false), asks: [ask(AskKind.command)]));
      expect(headline(feed).$1, 'Your PC is offline');
      expect(feed.open, isNull);
    });

    test('a question whose time is up is not open any more', () {
      final feed = feedOf(
        all(
          pc(phase: CrewPhase.building),
          asks: [ask(AskKind.command, expiresAt: DateTime(2020))],
        ),
      );
      expect(feed.open, isNull);
    });

    test('done says how long it took and how often it asked', () {
      final feed = feedOf(
        all(
          pc(phase: CrewPhase.done),
          of: task(endedAt: start.add(const Duration(minutes: 28)), done: true),
          asks: [
            ask(AskKind.plan, answer: AskAnswer.yes),
            ask(AskKind.command, answer: AskAnswer.yes),
          ],
        ),
      );
      expect(headline(feed), (
        'All done',
        'Took 28 minutes and asked you twice',
      ));
    });

    test('no answer', () {
      final feed = feedOf(
        all(
          pc(phase: CrewPhase.stopped),
          asks: [ask(AskKind.command, answer: AskAnswer.timeout)],
        ),
      );
      expect(headline(feed).$1, 'No answer, so no');
    });
  });

  test('the chat puts steps together and only the last one is running', () {
    final feed = feedOf(
      all(
        pc(phase: CrewPhase.building, role: 'lead'),
        entries: [
          entry(0, EntryKind.you, 'Hi'),
          entry(1, EntryKind.step, 'Reading a.dart'),
          entry(2, EntryKind.step, 'Reading b.dart'),
          entry(3, EntryKind.said, 'One'),
          entry(4, EntryKind.said, 'Two'),
          entry(70, EntryKind.step, 'Editing a.dart'),
        ],
        asks: [ask(AskKind.plan, second: 5, answer: AskAnswer.yes)],
      ),
    );
    final items = chatOf(feed);
    expect(items.map((i) => i.runtimeType), [
      Line,
      Steps,
      Line,
      Line,
      Question,
      Steps,
    ]);
    expect((items[1] as Steps).entries, hasLength(2));
    expect((items[1] as Steps).running, isFalse);
    expect((items[2] as Line).sameSpeaker, isFalse);
    expect((items[3] as Line).sameSpeaker, isTrue);
    expect((items.last as Steps).running, isTrue);
  });

  test('the log has every command and every answer, in order', () {
    final feed = feedOf(
      all(
        pc(phase: CrewPhase.stopped),
        of: task(endedAt: after(200)),
        entries: [
          entry(0, EntryKind.you, 'Add a page'),
          entry(1, EntryKind.step, 'Reading a.dart'),
          entry(2, EntryKind.step, 'Reading b.dart'),
          entry(95, EntryKind.step, 'Running flutter test'),
        ],
        asks: [
          ask(AskKind.plan, second: 10, answer: AskAnswer.yes),
          ask(AskKind.command, title: 'git push', answer: AskAnswer.timeout),
        ],
      ),
    );
    final group = logOf(feed).single;
    expect(group.about, endsWith('stopped'));
    expect(group.lines.map((l) => '${l.text} ${l.code}'.trim()), [
      'You wrote',
      'Lead read 2 files',
      'Lead sent a plan with 2 steps',
      'You approved the plan',
      'Lead asked to run git push',
      'No answer from you, so not allowed',
      'Lead ran flutter test',
      'The crew stopped',
    ]);
    expect(
      logOf(feed, filter: LogFilter.commands).single.lines.map((l) => l.text),
      ['Lead asked to run', 'No answer from you, so not allowed', 'Lead ran'],
    );
  });

  test(
    'the feed merges changes and connects again when the line breaks',
    () async {
      final lines = [
        StreamController<CrewUpdate>(),
        StreamController<CrewUpdate>(),
      ];
      var tries = 0;
      final feed = CrewFeed(pc(), watch: () => lines[tries++].stream);
      final open = ask(AskKind.command);
      lines[0].add(all(pc(), asks: [open]));
      lines[0].add(
        CrewUpdate(
          tasks: [],
          entries: [entry(1, EntryKind.said, 'Hi')],
          asks: [open.copyWith(answer: AskAnswer.yes)],
        ),
      );
      await pumpEventQueue();
      expect(feed.asks.single.answer, AskAnswer.yes);
      expect(feed.entries, hasLength(1));
      expect(feed.connected, isTrue);

      await lines[0].close();
      await pumpEventQueue();
      expect(feed.connected, isFalse);
      feed.hurry();
      lines[1].add(all(pc()));
      await pumpEventQueue();
      expect(feed.connected, isTrue);
      expect(feed.entries, isEmpty);
      feed.dispose();
    },
  );

  test('your own hub has to be https, unless it is this computer', () {
    expect(hubAddress('  '), isNull);
    expect(hubAddress('hub.example.com'), 'https://hub.example.com/');
    expect(hubAddress('http://localhost:8080/'), 'http://localhost:8080/');
    expect(() => hubAddress('http://hub.example.com'), throwsFormatException);
  });
}
