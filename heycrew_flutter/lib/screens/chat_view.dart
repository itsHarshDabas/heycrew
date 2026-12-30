import 'dart:math';

import 'package:heycrew_client/heycrew_client.dart';

import '../crew/chat.dart';
import '../crew/feed.dart';
import '../crew/roles.dart';
import '../crew/words.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';
import 'command_view.dart';

class ChatView extends StatelessWidget {
  const ChatView({
    required this.feed,
    required this.onAnswer,
    required this.onChange,
    required this.changing,
    super.key,
  });

  final CrewFeed feed;
  final Future<void> Function(Ask, AskAnswer) onAnswer;
  final void Function(Ask) onChange;
  final UuidValue? changing;

  @override
  Widget build(BuildContext context) {
    final items = chatOf(feed).reversed.toList();
    final planning =
        feed.pc.online &&
        feed.pc.phase == CrewPhase.planning &&
        feed.open == null;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        // From the bottom up, so new things are always in sight.
        child: ListView.builder(
          reverse: true,
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          itemCount: items.length + 1,
          itemBuilder: (context, i) => i == 0
              ? (planning ? const _ReadOnlyHint() : const SizedBox())
              : _item(context, items[i - 1]),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, ChatItem item) => switch (item) {
    Line(:final entry) => switch (entry.kind) {
      EntryKind.you => _you(context, entry),
      EntryKind.said => _said(context, entry, item.sameSpeaker),
      EntryKind.asked || EntryKind.answered => _between(entry),
      EntryKind.note || EntryKind.step => _note(entry),
    },
    Steps() => _steps(item),
    Question(:final ask) =>
      ask.kind == AskKind.plan ? _plan(context, ask) : _command(context, ask),
  };

  Widget _you(BuildContext context, Entry entry) => Padding(
    padding: const EdgeInsets.only(left: 64, bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: const BoxDecoration(
            color: Paints.ink,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(8),
            ),
          ),
          child: Text(entry.text, style: Type.bodyM.on(Colors.white)),
        ),
        const SizedBox(height: 4),
        Text(
          clock(entry.at, h24: h24(context)),
          style: Type.bodyXS.on(Paints.hint),
        ),
      ],
    ),
  );

  Widget _said(BuildContext context, Entry entry, bool sameSpeaker) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!sameSpeaker)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                CrewArt(entry.role, size: 32),
                const SizedBox(width: 10),
                Text(labelOf(feed.pc, entry.role), style: Type.bodyMStrong),
                const SizedBox(width: 10),
                Text(
                  clock(entry.at, h24: h24(context)),
                  style: Type.bodyS.on(Paints.hint),
                ),
              ],
            ),
          ),
        Said(entry.text, style: Type.bodyM),
      ],
    ),
  );

  Widget _between(Entry entry) {
    final to = entry.toRole ?? 'lead';
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Role.of(to).tint,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CrewArt(entry.role, size: 36),
              const SizedBox(width: 8),
              const Glyph('pass', size: 20),
              const SizedBox(width: 8),
              CrewArt(to, size: 36),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  entry.kind == EntryKind.asked
                      ? '${labelOf(feed.pc, entry.role)} asked ${labelOf(feed.pc, to)}'
                      : '${labelOf(feed.pc, entry.role)} answered',
                  style: Type.bodyMStrong,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Said(entry.text, style: Type.bodyM),
        ],
      ),
    );
  }

  Widget _note(Entry entry) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
    child: Said(entry.text, style: Type.bodyS.on(Paints.muted)),
  );

  Widget _steps(Steps steps) {
    // A long list of steps only tells the last ones. All of them are in the log.
    final all = steps.entries;
    final shown = all.length > 5 ? all.sublist(all.length - 4) : all;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: Paints.quiet,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (shown.length < all.length)
            StepRow('${all.length - shown.length} steps before', plain: true),
          for (final step in shown)
            StepRow(
              step.text,
              running: steps.running && identical(step, all.last),
            ),
        ],
      ),
    );
  }

  Widget _plan(BuildContext context, Ask ask) {
    final open = ask.id == feed.open?.id;
    final plan = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ask.title, style: Type.displayM),
        const SizedBox(height: 10),
        for (final (i, step) in ask.steps.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 26,
                  child: Text('${i + 1}', style: Type.displayS),
                ),
                Expanded(child: Said(step.text, style: Type.bodyM)),
                const SizedBox(width: 10),
                Tooltip(
                  message: labelOf(feed.pc, step.role),
                  child: CrewArt(step.role, size: 26),
                ),
              ],
            ),
          ),
      ],
    );
    if (!open) {
      final yes = ask.answer == AskAnswer.yes;
      return Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Paints.quiet,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            plan,
            Row(
              children: [
                Glyph(
                  yes
                      ? 'check'
                      : ask.answer == AskAnswer.change
                      ? 'chat'
                      : 'cross',
                  size: 20,
                  color: yes
                      ? Paints.good
                      : ask.answer == AskAnswer.change
                      ? Paints.muted
                      : Paints.bad,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    ask.answer == null
                        ? 'Not answered'
                        : planOutcome(ask, h24: h24(context)),
                    style: Type.bodySStrong,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Paints.call,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            decoration: BoxDecoration(
              color: Paints.sheet,
              borderRadius: BorderRadius.circular(22),
            ),
            child: plan,
          ),
          if (ask.id != changing)
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
              child: AnswerButtons(
                yes: 'Approve the plan',
                no: 'No',
                onAnswer: (answer) => onAnswer(ask, answer),
                onChange: () => onChange(ask),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Tell Lead what should be different.',
                style: Type.bodySStrong,
              ),
            ),
        ],
      ),
    );
  }

  Widget _command(BuildContext context, Ask ask) {
    if (ask.id == feed.open?.id) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Paints.call,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
              child: Text(
                commandQuestion(feed.pc, ask),
                style: Type.displayM,
              ),
            ),
            CommandCard(ask),
            const SizedBox(height: 14),
            Countdown(ask),
            const SizedBox(height: 14),
            AnswerButtons(
              yes: 'Allow once',
              no: 'Don’t allow',
              onAnswer: (answer) => onAnswer(ask, answer),
            ),
          ],
        ),
      );
    }
    if (ask.answer == AskAnswer.yes) {
      return Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          border: Border.all(color: Paints.line, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Glyph('check', size: 20, color: Paints.good),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${ask.what.isEmpty ? 'You allowed a command' : 'You allowed it'}'
                '${ask.onPc ? ' at the PC' : ''}',
                style: Type.bodySStrong,
              ),
            ),
            Text(
              clock(ask.answeredAt ?? ask.at, h24: h24(context)),
              style: Type.bodyS.on(Paints.hint),
            ),
          ],
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: Paints.quiet,
        borderRadius: BorderRadius.circular(20),
      ),
      child: StepRow('Not allowed ${ask.title}', denied: true),
    );
  }
}

/// "Reading main.dart", or "Read main.dart" once that's over.
class StepRow extends StatelessWidget {
  const StepRow(
    this.text, {
    this.running = false,
    this.denied = false,
    this.plain = false,
    super.key,
  });

  final String text;
  final bool running;
  final bool denied;
  final bool plain;

  @override
  Widget build(BuildContext context) {
    final (word, code) = denied
        ? ('Not allowed', text.substring('Not allowed '.length))
        : plain
        ? (text, '')
        : stepWords(text, over: !running);
    final color = running ? Paints.ink : Paints.muted;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          if (running)
            const Spinner()
          else
            Glyph(
              denied ? 'cross' : 'check',
              size: 18,
              color: denied ? Paints.bad : Paints.good,
            ),
          const SizedBox(width: 10),
          Flexible(
            flex: code.isEmpty ? 1 : 0,
            child: Text(
              word,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: (running ? Type.bodySStrong : Type.bodyS).on(color),
            ),
          ),
          if (code.isNotEmpty) ...[
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                code,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Type.codeS.on(color),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class Spinner extends StatefulWidget {
  const Spinner({super.key});

  @override
  State<Spinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<Spinner> with SingleTickerProviderStateMixin {
  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // For people who asked their phone for less movement.
    MediaQuery.disableAnimationsOf(context) ? _turn.stop() : _turn.repeat();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: AnimatedBuilder(
      animation: _turn,
      builder: (_, child) =>
          Transform.rotate(angle: _turn.value * 2 * pi, child: child),
      child: const Glyph('running', size: 18),
    ),
  );
}

class _ReadOnlyHint extends StatelessWidget {
  const _ReadOnlyHint();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(5, 0, 0, 16),
    child: Row(
      children: [
        const Glyph('read', size: 20, color: Paints.muted),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'The crew can only read until you approve a plan.',
            style: Type.bodyS.on(Paints.muted),
          ),
        ),
      ],
    ),
  );
}
