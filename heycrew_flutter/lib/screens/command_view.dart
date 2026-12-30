import 'dart:async';

import 'package:heycrew_client/heycrew_client.dart';

import '../crew/feed.dart';
import '../crew/roles.dart';
import '../crew/words.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// A command that waits for you, over the whole screen, because nothing else can happen before you answer.
class CommandView extends StatelessWidget {
  const CommandView({
    required this.feed,
    required this.ask,
    required this.onAnswer,
    required this.onChat,
    super.key,
  });

  final CrewFeed feed;
  final Ask ask;
  final Future<void> Function(AskAnswer) onAnswer;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    // On a small screen or with big letters the question scrolls, and the answers stay in sight.
    final tight =
        MediaQuery.sizeOf(context).height < 700 ||
        MediaQuery.textScalerOf(context).scale(10) > 12;
    final title = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Semantics(
        header: true,
        liveRegion: true,
        child: Text(
          commandQuestion(feed.pc, ask),
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: tight ? Type.displayL : Type.displayXL,
        ),
      ),
    );
    return ColoredBox(
      color: Paints.call,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SizedBox(width: 8),
                  Expanded(child: Text(feed.pc.name, style: Type.bodyMStrong)),
                  RoundButton(
                    'chat',
                    label: 'See the chat first',
                    onTap: onChat,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (tight)
                Expanded(
                  child: ListView(
                    children: [
                      title,
                      const SizedBox(height: 16),
                      CommandCard(ask),
                    ],
                  ),
                )
              else ...[
                title,
                Expanded(child: _asker()),
                CommandCard(ask),
              ],
              SizedBox(height: tight ? 12 : 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Countdown(ask),
              ),
              SizedBox(height: tight ? 12 : 20),
              AnswerButtons(
                yes: 'Allow once',
                no: 'Don’t allow',
                onAnswer: onAnswer,
                stacked: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _asker() => ClipRect(
    child: LayoutBuilder(
      builder: (context, box) {
        // The chin is behind the card.
        final size = (box.maxHeight / 0.84).clamp(0.0, 330.0);
        if (size < 60) return const SizedBox();
        return OverflowBox(
          alignment: Alignment.bottomCenter,
          maxHeight: double.infinity,
          child: Transform.translate(
            offset: Offset(0, size * 0.16),
            child: CrewArt(ask.role, mood: Mood.asking, size: size),
          ),
        );
      },
    ),
  );
}

/// The command itself, always complete, and where it would run.
class CommandCard extends StatelessWidget {
  const CommandCard(this.ask, {super.key});

  final Ask ask;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Paints.sheet,
      borderRadius: BorderRadius.circular(28),
    ),
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 150),
          child: SingleChildScrollView(
            primary: false,
            child: SelectableText(ask.title, style: Type.codeM),
          ),
        ),
        if (ask.cut) ...[
          const SizedBox(height: 8),
          Text(
            'There is more of it than HeyAgent shows. See the rest on your PC.',
            style: Type.bodySStrong.on(Paints.bad),
          ),
        ],
        if (ask.folder.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Glyph('pc', size: 18, color: Paints.muted),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'in ${ask.folder}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Type.bodyS.on(Paints.muted),
                ),
              ),
            ],
          ),
        ],
      ],
    ),
  );
}

/// The time that is left. When it runs out, the answer is no.
class Countdown extends StatefulWidget {
  const Countdown(this.ask, {super.key});

  final Ask ask;

  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  late final Timer _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _tick.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final whole = widget.ask.expiresAt.difference(widget.ask.at);
    final left = widget.ask.expiresAt.difference(DateTime.now());
    final seconds = left.isNegative ? 0 : left.inSeconds;
    final part = whole.inMilliseconds <= 0
        ? 0.0
        : (left.inMilliseconds / whole.inMilliseconds).clamp(0.0, 1.0);
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text('No answer means no', style: Type.bodyM)),
            Text(
              '${seconds ~/ 60}:${'${seconds % 60}'.padLeft(2, '0')}',
              style: Type.displayM,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            height: 8,
            color: Paints.callPressed,
            alignment: Alignment.centerLeft,
            child: AnimatedFractionallySizedBox(
              duration: const Duration(seconds: 1),
              widthFactor: part,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Paints.ink,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Yes and no. After a tap both rest until the hub has it, so nobody answers twice.
class AnswerButtons extends StatefulWidget {
  const AnswerButtons({
    required this.yes,
    required this.no,
    required this.onAnswer,
    this.onChange,
    this.stacked = false,
    super.key,
  });

  final String yes;
  final String no;
  final Future<void> Function(AskAnswer) onAnswer;
  final VoidCallback? onChange;
  final bool stacked;

  @override
  State<AnswerButtons> createState() => _AnswerButtonsState();
}

class _AnswerButtonsState extends State<AnswerButtons> {
  var _sending = false;

  Future<void> _tap(AskAnswer answer) async {
    setState(() => _sending = true);
    await widget.onAnswer(answer);
    if (mounted) setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final yes = Pill(
      widget.yes,
      height: widget.stacked ? 64 : 56,
      onTap: _sending ? null : () => _tap(AskAnswer.yes),
    );
    final no = Pill(
      widget.no,
      fill: Fill.outline,
      height: widget.stacked ? 64 : 56,
      padding: 16,
      onTap: _sending ? null : () => _tap(AskAnswer.no),
    );
    final change = widget.onChange == null
        ? null
        : Pill(
            'Change it',
            fill: Fill.outline,
            padding: 16,
            onTap: _sending ? null : widget.onChange,
          );
    return LayoutBuilder(
      builder: (context, box) => !widget.stacked && box.maxWidth > 420
          ? Row(
              children: [
                Expanded(flex: 2, child: yes),
                const SizedBox(width: 8),
                if (change != null) ...[
                  Expanded(child: change),
                  const SizedBox(width: 8),
                ],
                Expanded(child: no),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                yes,
                const SizedBox(height: 10),
                if (change == null)
                  no
                else
                  Row(
                    children: [
                      Expanded(child: change),
                      const SizedBox(width: 8),
                      Expanded(child: no),
                    ],
                  ),
              ],
            ),
    );
  }
}
