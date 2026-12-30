import '../crew/feed.dart';
import '../crew/log.dart';
import '../crew/roles.dart';
import '../crew/words.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({required this.feed, super.key});

  final CrewFeed feed;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
            child: RoundButton(
              'back',
              label: 'Back',
              onTap: () => Navigator.maybePop(context),
            ),
          ),
          Expanded(child: LogView(feed: feed)),
        ],
      ),
    ),
  );
}

/// Every command and every answer, with the time.
class LogView extends StatefulWidget {
  const LogView({required this.feed, this.side = false, super.key});

  final CrewFeed feed;

  /// Next to the chat on a laptop, where the newest line is at the bottom of the newest task.
  final bool side;

  @override
  State<LogView> createState() => _LogViewState();
}

class _LogViewState extends State<LogView> {
  var _filter = LogFilter.everything;

  @override
  Widget build(BuildContext context) {
    final groups = logOf(widget.feed, filter: _filter);
    return ListView(
      padding: EdgeInsets.fromLTRB(
        widget.side ? 24 : 20,
        widget.side ? 28 : 8,
        20,
        32,
      ),
      children: [
        Semantics(
          header: true,
          child: Text(
            'Log',
            style: widget.side ? Type.displayM : Type.displayL,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final filter in LogFilter.values)
              _chip(filter, filter == _filter),
          ],
        ),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 28),
            child: Text(
              _filter == LogFilter.everything
                  ? 'Nothing yet. Everything the crew does will be here, with the time.'
                  : 'Nothing like that yet.',
              style: Type.bodyM.on(Paints.muted),
            ),
          ),
        for (final group in groups) ...[
          const SizedBox(height: 28),
          Text(group.title, style: Type.displayS),
          Text(group.about, style: Type.bodyS.on(Paints.muted)),
          const SizedBox(height: 14),
          for (final line in group.lines) _line(context, line),
        ],
      ],
    );
  }

  Widget _chip(LogFilter filter, bool picked) => Semantics(
    selected: picked,
    button: true,
    child: Material(
      color: picked
          ? Paints.ink
          : widget.side
          ? Colors.white
          : Paints.quiet,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _filter = filter),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: widget.side ? 12 : 16,
            vertical: widget.side ? 7 : 10,
          ),
          child: Text(
            filter.label,
            style: Type.bodySStrong.on(picked ? Colors.white : Paints.ink),
          ),
        ),
      ),
    ),
  );

  Widget _line(BuildContext context, LogLine line) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 46,
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              clock(line.at, h24: h24(context), suffix: false),
              style: Type.codeXS.on(Paints.hint),
            ),
          ),
        ),
        if (line.you == null)
          CrewArt(line.role, size: 24)
        else
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Paints.ink,
              shape: BoxShape.circle,
            ),
            child: Glyph(
              switch (line.you!) {
                You.wrote => 'chat',
                You.yes => 'check',
                You.no => 'cross',
                You.late => 'clock',
              },
              size: 14,
              color: Paints.call,
            ),
          ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  line.text,
                  style: line.you == null ? Type.bodyS : Type.bodySStrong,
                ),
              ),
              if (line.code.isNotEmpty)
                Text(line.code, style: Type.codeXS.on(Paints.muted)),
              if (line.detail.isNotEmpty)
                Text(
                  line.detail,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Type.bodyS.on(Paints.muted),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
