import 'package:flutter/services.dart';
import 'package:heycrew_client/heycrew_client.dart';

import '../crew/actions.dart';
import '../crew/feed.dart';
import '../crew/roles.dart';
import '../crew/words.dart';
import '../ui/crew_views.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';
import 'chat_view.dart';
import 'command_view.dart';
import 'composer.dart';
import 'crew_screen.dart';
import 'log_screen.dart';

/// One PC with its crew: who works, the chat, and the questions that wait for you.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.feed,
    required this.actions,
    required this.onPcs,
    this.onSignIn,
    this.onLeave,
    super.key,
  });

  final CrewFeed feed;
  final CrewActions actions;

  /// Opens the list of PCs.
  final VoidCallback onPcs;

  /// For guests of the demo crew.
  final VoidCallback? onSignIn;
  final VoidCallback? onLeave;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _message = TextEditingController();
  final _typing = FocusNode();

  /// The command question you put aside to look at the chat first.
  UuidValue? _aside;

  /// The plan you want to be different.
  UuidValue? _changing;

  /// The question that made the phone buzz.
  UuidValue? _felt;

  CrewFeed get feed => widget.feed;

  @override
  void initState() {
    super.initState();
    feed.addListener(_feel);
  }

  @override
  void didUpdateWidget(HomeScreen old) {
    super.didUpdateWidget(old);
    if (old.feed != feed) {
      old.feed.removeListener(_feel);
      feed.addListener(_feel);
      _message.clear();
    }
  }

  @override
  void dispose() {
    feed.removeListener(_feel);
    _message.dispose();
    _typing.dispose();
    super.dispose();
  }

  void _feel() {
    final ask = feed.open?.id;
    if (ask != null && ask != _felt) HapticFeedback.mediumImpact();
    _felt = ask ?? _felt;
  }

  void _change(Ask ask) {
    setState(() => _changing = ask.id);
    WidgetsBinding.instance.addPostFrameCallback((_) => _typing.requestFocus());
  }

  Future<void> _send() async {
    final text = _message.text.trim();
    if (text.isEmpty) {
      _typing.requestFocus();
      return;
    }
    final plan = feed.open;
    final changes = plan != null && plan.id == _changing;
    final sent = await attempt(
      context,
      () => changes
          ? widget.actions.answer(plan, AskAnswer.change, text: text)
          : widget.actions.say(text),
    );
    if (!sent || !mounted) return;
    _message.clear();
    setState(() => _changing = null);
  }

  Future<void> _answer(Ask ask, AskAnswer answer) =>
      attempt(context, () => widget.actions.answer(ask, answer));

  void _open(Widget Function() screen) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) =>
          ListenableBuilder(listenable: feed, builder: (_, _) => screen()),
    ),
  );

  void _openCrew() =>
      _open(() => CrewScreen(feed: feed, actions: widget.actions));

  void _openLog() => _open(() => LogScreen(feed: feed));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: feed,
    builder: (context, _) {
      final wide = isWide(context);
      final ask = feed.open;
      final Widget body;
      if (wide) {
        body = _laptop(context, ask);
      } else if (ask != null &&
          ask.kind == AskKind.command &&
          ask.id != _aside) {
        body = CommandView(
          key: ValueKey(ask.id),
          feed: feed,
          ask: ask,
          onAnswer: (answer) => _answer(ask, answer),
          onChat: () => setState(() => _aside = ask.id),
        );
      } else {
        body = _phone(context, ask);
      }
      final offline = !feed.pc.online;
      return AnnotatedRegion(
        value: offline && !feed.pc.demo
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: Scaffold(
          body: Column(
            children: [
              if (feed.pc.demo) _demoBar(context),
              Expanded(
                child: feed.pc.demo
                    ? MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: body,
                      )
                    : body,
              ),
            ],
          ),
        ),
      );
    },
  );

  Widget _demoBar(BuildContext context) => AnnotatedRegion(
    value: SystemUiOverlayStyle.light,
    child: Material(
      color: Paints.ink,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
          child: Row(
            children: [
              if (widget.onLeave != null)
                RoundButton(
                  'back',
                  label: 'Leave the demo',
                  back: Colors.transparent,
                  color: Colors.white,
                  onTap: widget.onLeave,
                )
              else
                const SizedBox(width: 12),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'This is the demo crew. Nothing here runs on a real PC.',
                  style: (isWide(context) ? Type.bodyM : Type.bodyS).on(
                    Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              if (widget.onSignIn != null)
                Pill(
                  'Sign in',
                  fill: Fill.white,
                  height: 44,
                  padding: 20,
                  onTap: widget.onSignIn,
                ),
            ],
          ),
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------- layouts

  Color _tint(Ask? ask) => !feed.pc.online
      ? Paints.night
      : ask != null
      ? Paints.call
      : Role.of(feed.busy ? feed.pc.role ?? 'lead' : 'lead').tint;

  /// Who stands taller, and how everybody looks.
  (String?, Mood, Mood) _moods(Ask? ask) {
    final pc = feed.pc;
    if (!pc.online) return (null, Mood.asleep, Mood.asleep);
    if (ask != null) return (ask.role, Mood.asking, Mood.ready);
    if (feed.busy) return (pc.role ?? 'lead', Mood.working, Mood.ready);
    return switch (pc.phase) {
      CrewPhase.done => ('lead', Mood.done, Mood.done),
      _ => ('lead', Mood.ready, Mood.ready),
    };
  }

  Widget _phone(BuildContext context, Ask? ask) {
    final media = MediaQuery.of(context);
    final top = media.padding.top;
    final fresh = feed.entries.isEmpty && feed.loaded;
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    final low = media.size.height < 560;
    final edge = typing || low
        ? 118.0
        : fresh
        ? (media.size.height * 0.46 - top).clamp(250.0, 386.0)
        : 228.0;
    final (active, mood, others) = _moods(ask);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      color: _tint(ask),
      child: Stack(
        children: [
          if (!typing && !low)
            Positioned(
              left: 0,
              right: 0,
              top: top + (fresh ? 124 : edge - CrewRow.height),
              height: fresh ? edge - 124 : CrewRow.height,
              child: fresh
                  ? CrewGroup(crew: feed.pc.crew, mood: others)
                  : CrewRow(
                      crew: feed.pc.crew,
                      active: active,
                      activeMood: mood,
                      othersMood: others,
                    ),
            ),
          Positioned(
            left: 24,
            right: 16,
            top: top + 6,
            child: _header(context, wide: false),
          ),
          Positioned.fill(
            top: top + edge,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Paints.sheet,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: _conversation(context, ask),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _laptop(BuildContext context, Ask? ask) {
    final (active, mood, others) = _moods(ask);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 33,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            color: _tint(ask),
            clipBehavior: Clip.hardEdge,
            decoration: null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 20, 16, 12),
                  child: _header(context, wide: true),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 380),
                      child: CrewGroup(
                        crew: feed.pc.crew,
                        mood: others,
                        front: active ?? 'lead',
                        frontMood: mood,
                        close: true,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(flex: 41, child: _conversation(context, ask)),
        Expanded(
          flex: 26,
          child: ColoredBox(
            color: Paints.quiet,
            child: LogView(feed: feed, side: true),
          ),
        ),
      ],
    );
  }

  Widget _header(BuildContext context, {required bool wide}) {
    final dark = !feed.pc.online;
    final front = dark ? Colors.white : Paints.ink;
    final (title, line) = headline(feed, h24: h24(context));
    final button = dark ? Paints.nightRaised : Colors.white;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Tooltip(
                  message: 'Your PCs',
                  child: InkWell(
                    onTap: widget.onPcs,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: dark ? Paints.hint : Paints.good,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              feed.pc.name,
                              style: Type.bodyMStrong.on(front),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            RoundButton(
              'crew',
              label: 'Your crew',
              onTap: _openCrew,
              back: button,
              color: front,
            ),
            if (!wide) ...[
              const SizedBox(width: 8),
              RoundButton(
                'log',
                label: 'Log',
                onTap: _openLog,
                back: button,
                color: front,
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          header: true,
          liveRegion: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: (wide ? Type.displayXL : Type.displayL).on(front),
            ),
          ),
        ),
        Text(
          feed.connected || !feed.loaded
              ? line
              : 'No line to the hub. Trying again',
          maxLines: wide ? 3 : 1,
          overflow: TextOverflow.ellipsis,
          style: (wide ? Type.bodyM : Type.bodyS).on(
            dark ? Paints.nightText : Paints.ink,
          ),
        ),
      ],
    );
  }

  Widget _conversation(BuildContext context, Ask? ask) {
    if (!feed.loaded) {
      return const Center(child: CircularProgressIndicator(color: Paints.ink));
    }
    final changing = ask != null && ask.id == _changing;
    final planOpen = ask?.kind == AskKind.plan && !changing;
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(
            child: feed.entries.isEmpty
                ? _ideas()
                : ChatView(
                    feed: feed,
                    onAnswer: _answer,
                    onChange: _change,
                    changing: _changing,
                  ),
          ),
          // An open question gets an answer first. HeyAgent would take a message for one.
          if (ask == null || changing)
            Composer(
              feed: feed,
              controller: _message,
              focus: _typing,
              changing: changing,
              onSend: _send,
              onStop: () => attempt(context, widget.actions.stop),
              onCancel: () => setState(() => _changing = null),
            )
          else if (!planOpen)
            const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _ideas() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
    children: [
      Text('What should we build?', style: Type.displayL),
      const SizedBox(height: 18),
      for (final idea in const [
        'Find out why a test fails',
        'Add a page to the app',
        'Review my last commit',
      ])
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: Paints.quiet,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: feed.pc.online
                  ? () {
                      _message.value = TextEditingValue(
                        text: idea,
                        selection: TextSelection.collapsed(offset: idea.length),
                      );
                      _typing.requestFocus();
                    }
                  : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(child: Text(idea, style: Type.bodyM)),
                    const Glyph('next', color: Paints.hint, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
