import '../generated/protocol.dart';

/// One moment in a task of the demo crew.
sealed class Beat {
  const Beat();
}

/// Somebody talks to you.
class Says extends Beat {
  const Says(this.text, {this.role = 'lead'});
  final String text;
  final String role;
}

/// Somebody does something, like "Reading main.dart".
class Does extends Beat {
  const Does(this.what, {this.role = 'lead'});
  final String what;
  final String role;
}

/// The crew stops until you allow a command. `ifNo` is what the Lead says when you don't.
class Asks extends Beat {
  const Asks(this.command, {required this.ifNo});
  final String command;
  final String ifNo;
}

/// One crew member writes to another.
class Writes extends Beat {
  const Writes(this.from, this.to, this.text, {this.answer = false});
  final String from;
  final String to;
  final String text;
  final bool answer;
}

class DemoTask {
  const DemoTask({
    required this.looks,
    required this.title,
    required this.steps,
    required this.build,
  });

  /// Before the plan. The crew can only read here.
  final List<Beat> looks;
  final String title;
  final List<(String, String)> steps;
  final List<Beat> build;

  List<PlanStep> get plan => [
    for (final (text, role) in steps) PlanStep(text: text, role: role),
  ];
}

DemoTask taskFor(String message) {
  final said = message.toLowerCase();
  if (said.contains('test')) return _failingTest;
  if (said.contains('review') || said.contains('commit')) return _review;
  if (said.contains('password') || said.contains('page')) return _resetPage;
  return _anything(message);
}

const _resetPage = DemoTask(
  looks: [
    Says('Let me see how sign-in works today, then I’ll send you a plan.'),
    Does('Reading pubspec.yaml'),
    Does('Reading main.dart'),
    Does('Reading sign_in_page.dart'),
    Says('Nothing changes until you say yes.'),
  ],
  title: 'Forgot password page',
  steps: [
    ('Add a reset link to the sign-in page', 'lead'),
    ('Email a link that works once, for 30 minutes', 'lead'),
    ('Write tests for old and used links', 'lead'),
    ('Check every change', 'reviewer'),
  ],
  build: [
    Says(
      'On it. I’m working on a new branch, `crew/forgot-password`, so your main code stays as it is.',
    ),
    Does('Editing sign_in_page.dart'),
    Does('Writing reset_token.dart'),
    Does('Writing reset_page.dart'),
    Asks(
      'dart pub add mailer',
      ifNo:
          'Okay, I didn’t add the package. Without it the app can’t send the email, so I stopped here. The branch is still on your PC.',
    ),
    Does('Running dart pub add mailer'),
    Does('Writing reset_page_test.dart'),
    Asks(
      'flutter test',
      ifNo:
          'Okay, I didn’t run the tests, so I can’t say if it works. The changes are on `crew/forgot-password`.',
    ),
    Does('Running flutter test'),
    Says(
      'The page works and 14 tests pass. Before I call it done, I’m asking Reviewer to check it.',
    ),
    Writes(
      'lead',
      'reviewer',
      'Check the reset link code. Can an old link still be used?',
    ),
    Does('Reading reset_page.dart', role: 'reviewer'),
    Does('Reading reset_token.dart', role: 'reviewer'),
    Writes(
      'reviewer',
      'lead',
      'One problem. After a password change, older links still work until they run out.',
      answer: true,
    ),
    Does('Editing reset_token.dart'),
    Writes('lead', 'reviewer', 'Fixed. Can you look once more?'),
    Does('Reading reset_token.dart', role: 'reviewer'),
    Writes(
      'reviewer',
      'lead',
      'Good now. A new password ends every older link.',
      answer: true,
    ),
    Says(
      'Fixed, and Reviewer has checked it again. The page is on `crew/forgot-password`. I haven’t merged it, so have a look on your PC first.',
    ),
  ],
);

const _failingTest = DemoTask(
  looks: [
    Says('I’ll look for the test that fails and why.'),
    Does('Looking through files'),
    Does('Reading cart_test.dart'),
    Does('Reading cart.dart'),
    Says(
      'The cart test expects 10% off from 50 euros. The code only gives it above 50.',
    ),
  ],
  title: 'Fix the cart discount',
  steps: [
    ('Give the discount from exactly 50 euros', 'lead'),
    ('Add tests for 49.99, 50 and 50.01', 'lead'),
    ('Check the prices again', 'reviewer'),
  ],
  build: [
    Says('On it, on the branch `crew/cart-discount`.'),
    Does('Editing cart.dart'),
    Does('Editing cart_test.dart'),
    Asks(
      'dart test test/cart_test.dart',
      ifNo:
          'Okay, I didn’t run the tests. The fix is on `crew/cart-discount`, but nobody has tried it yet.',
    ),
    Does('Running dart test test/cart_test.dart'),
    Writes('lead', 'reviewer', 'Are there other places with this limit?'),
    Does('Searching for freeShipping', role: 'reviewer'),
    Does('Reading checkout.dart', role: 'reviewer'),
    Writes(
      'reviewer',
      'lead',
      'No other place has it. The checkout uses the same function.',
      answer: true,
    ),
    Says(
      'The test passes now, and Reviewer found no other place with this mistake. The fix is on `crew/cart-discount`.',
    ),
  ],
);

const _review = DemoTask(
  looks: [
    Says('I’ll read your last commit.'),
    Does('Running git show --stat'),
    Does('Reading profile_page.dart'),
    Does('Reading upload.dart'),
    Says('It works, but a big photo freezes the page while it uploads.'),
  ],
  title: 'Smooth photo upload',
  steps: [
    ('Shrink the photo before it is sent', 'lead'),
    ('Show progress while it uploads', 'lead'),
    ('Check the whole commit again', 'reviewer'),
  ],
  build: [
    Says('On it, on the branch `crew/photo-upload`.'),
    Does('Editing upload.dart'),
    Does('Editing profile_page.dart'),
    Asks(
      'flutter analyze',
      ifNo:
          'Okay, I didn’t check it with the analyzer. The changes are on `crew/photo-upload`.',
    ),
    Does('Running flutter analyze'),
    Writes('lead', 'reviewer', 'Read the commit with my changes in it.'),
    Does('Reading upload.dart', role: 'reviewer'),
    Writes(
      'reviewer',
      'lead',
      'All good. A failed upload also shows a message now.',
      answer: true,
    ),
    Says(
      'Photos are made smaller first and the page shows progress. Reviewer is happy with it. It’s on `crew/photo-upload`.',
    ),
  ],
);

DemoTask _anything(String message) {
  final idea = message.trim().split('\n').first;
  return DemoTask(
    looks: const [
      Says(
        'I’m the demo crew, so I can’t really build this. I’ll show you how it would go.',
      ),
      Does('Reading README.md'),
      Does('Looking through files'),
    ],
    title: idea.length > 60 ? '${idea.substring(0, 59)}…' : idea,
    steps: const [
      ('Build it on a new branch', 'lead'),
      ('Write tests for it', 'lead'),
      ('Check every change', 'reviewer'),
    ],
    build: const [
      Says('On it. Your main code stays as it is.'),
      Does('Writing idea.dart'),
      Does('Writing idea_test.dart'),
      Asks(
        'dart test',
        ifNo: 'Okay, I didn’t run the tests, so I stopped here.',
      ),
      Does('Running dart test'),
      Writes('lead', 'reviewer', 'Please check my changes.'),
      Does('Reading idea.dart', role: 'reviewer'),
      Writes('reviewer', 'lead', 'Looks good to me.', answer: true),
      Says(
        'That’s how a task goes. Connect your own PC and the crew does it for real.',
      ),
    ],
  );
}
