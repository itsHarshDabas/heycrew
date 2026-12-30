import 'package:heycrew_client/heycrew_client.dart';

import '../crew/actions.dart';
import '../crew/feed.dart';
import '../crew/roles.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// One card for each role.
class CrewScreen extends StatelessWidget {
  const CrewScreen({required this.feed, required this.actions, super.key});

  final CrewFeed feed;
  final CrewActions actions;

  @override
  Widget build(BuildContext context) => Sheet(
    title: 'Your crew',
    about: feed.pc.crew.isEmpty
        ? 'The crew shows up here once your PC says hello.'
        : 'They take turns, one at a time. Tap one to change its model or what it may do.',
    children: [
      for (final member in feed.pc.crew)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _card(context, member),
        ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(
          feed.pc.demo
              ? 'On your own PC you can add more roles.'
              : 'You add new roles in HeyAgent’s config file on your PC.',
          style: Type.bodyS.on(Paints.muted),
        ),
      ),
    ],
  );

  Widget _card(BuildContext context, CrewMember member) {
    final role = Role.of(member.role);
    final awake = feed.pc.online && member.available;
    return Material(
      color: role.tint,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ListenableBuilder(
              listenable: feed,
              builder: (_, _) =>
                  MemberScreen(feed: feed, actions: actions, role: member.role),
            ),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 12,
              bottom: -26,
              child: CrewArt(
                member.role,
                mood: awake ? Mood.ready : Mood.asleep,
                size: 158,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 168, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(member.label, style: Type.displayL),
                  Text(role.job, style: Type.bodyS),
                  const SizedBox(height: 26),
                  _fact(
                    'brain',
                    [
                      member.brain,
                      if (member.modelName.isNotEmpty) member.modelName,
                    ].join(', '),
                  ),
                  const SizedBox(height: 6),
                  if (!member.available)
                    _fact(
                      'cross',
                      member.detail.isEmpty ? 'Not available' : member.detail,
                    )
                  else
                    _fact(
                      member.permission == 'ask' ? 'ask' : 'read',
                      member.permission != 'ask'
                          ? 'Read-only'
                          : member.role == 'lead'
                          ? 'Plans, then asks'
                          : 'Asks first',
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fact(String icon, String text) => Row(
    children: [
      Glyph(icon, size: 20),
      const SizedBox(width: 8),
      Expanded(child: Text(text, style: Type.bodySStrong)),
    ],
  );
}

/// The model of one crew member, and what it may do.
class MemberScreen extends StatelessWidget {
  const MemberScreen({
    required this.feed,
    required this.actions,
    required this.role,
    super.key,
  });

  final CrewFeed feed;
  final CrewActions actions;
  final String role;

  static const _permissions = {
    'read-only': ('Read-only', 'Looks at the code, changes nothing'),
    'ask': ('Ask first', 'Changes files, asks before commands'),
  };

  @override
  Widget build(BuildContext context) {
    final member = feed.pc.crew.where((m) => m.role == role).firstOrNull;
    if (member == null) {
      return const Sheet(title: 'Not in the crew any more', children: []);
    }
    final look = Role.of(role);
    final top = MediaQuery.paddingOf(context).top;
    // The PC takes new settings only between tasks.
    final free = feed.pc.online && !feed.busy;
    return Scaffold(
      backgroundColor: look.tint,
      body: Column(
        children: [
          SizedBox(
            height: top + 170,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: ClipRect(
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        top: top + 44,
                        child: Center(
                          child: CrewArt(
                            role,
                            mood: feed.pc.online && member.available
                                ? Mood.ready
                                : Mood.asleep,
                            size: 168,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        top: top + 6,
                        child: RoundButton(
                          'back',
                          label: 'Back',
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(
                color: Paints.sheet,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    children: [
                      Text(member.label, style: Type.displayL),
                      Text(look.job, style: Type.bodyM.on(Paints.muted)),
                      if (!member.available) ...[
                        const SizedBox(height: 12),
                        Text(
                          member.detail.isEmpty
                              ? '${member.brain} isn’t available on your PC.'
                              : member.detail,
                          style: Type.bodySStrong.on(Paints.bad),
                        ),
                      ],
                      if (!free) ...[
                        const SizedBox(height: 12),
                        Text(
                          feed.pc.online
                              ? 'You can change this when the crew is done.'
                              : 'You can change this when ${feed.pc.name} is back.',
                          style: Type.bodySStrong.on(Paints.muted),
                        ),
                      ],
                      const SizedBox(height: 20),
                      Text('Model', style: Type.displayS),
                      const SizedBox(height: 8),
                      if (member.models.isEmpty)
                        Text(
                          '${member.brain} uses the model you set on your PC.',
                          style: Type.bodyS.on(Paints.muted),
                        ),
                      for (final model in member.models)
                        Choice(
                          title: model.name,
                          about: _about(member, model),
                          picked: model.id == member.model,
                          onTap: free
                              ? () => attempt(
                                  context,
                                  () => actions.pickModel(role, model.id),
                                )
                              : null,
                        ),
                      const SizedBox(height: 20),
                      Text('What it may do', style: Type.displayS),
                      const SizedBox(height: 8),
                      for (final MapEntry(key: id, value: (name, about))
                          in _permissions.entries)
                        if (member.permissions.contains(id))
                          Choice(
                            title: name,
                            about: about,
                            picked: id == member.permission,
                            onTap: free
                                ? () => attempt(
                                    context,
                                    () => actions.pickPermission(role, id),
                                  )
                                : null,
                          ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _about(CrewMember member, ModelChoice model) {
    final lead = feed.pc.crew.where((m) => m.role == 'lead').firstOrNull;
    final same =
        member.role != 'lead' &&
        lead?.brain == member.brain &&
        lead?.model == model.id &&
        model.id.isNotEmpty;
    return [
      if (model.about.isNotEmpty) model.about,
      if (same) 'Lead uses this one',
    ].join('. ');
  }
}

class Choice extends StatelessWidget {
  const Choice({
    required this.title,
    required this.about,
    required this.picked,
    required this.onTap,
    super.key,
  });

  final String title;
  final String about;
  final bool picked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    inMutuallyExclusiveGroup: true,
    checked: picked,
    child: Material(
      color: picked ? Paints.quiet : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: picked
            ? const BorderSide(color: Paints.ink, width: 2)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: picked ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: picked ? Paints.ink : Paints.hint,
                    width: 2,
                  ),
                ),
                child: picked
                    ? Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Paints.ink,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Type.bodyMStrong),
                    if (about.isNotEmpty)
                      Text(about, style: Type.bodyS.on(Paints.muted)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
