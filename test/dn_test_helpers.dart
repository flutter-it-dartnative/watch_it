import 'dart:async';

import 'package:dartnative/dartnative.dart';
import 'package:dartnative/testing.dart';
import 'package:test/test.dart';

export 'package:dartnative/testing.dart';
export 'package:test/test.dart';

void testWidgets(
  String description,
  FutureOr<void> Function(WidgetTester tester) callback,
) {
  test(description, () async {
    await WidgetTester.run(callback);
    // Allow any async cleanup triggered during unmount (e.g. GetIt.dropScope)
    // to finish before tearDown runs di.reset().
    await pumpEventQueue();
  });
}

class _FinderCountMatcher extends Matcher {
  const _FinderCountMatcher(this.expected);

  final int expected;

  @override
  bool matches(Object? item, Map<dynamic, dynamic> matchState) {
    if (item is! Finder) return false;
    final count = item.evaluate().length;
    matchState['count'] = count;
    return count == expected;
  }

  @override
  Description describe(Description description) =>
      description.add('finds $expected widget(s)');

  @override
  Description describeMismatch(
    Object? item,
    Description mismatchDescription,
    Map<dynamic, dynamic> matchState,
    bool verbose,
  ) {
    final count = matchState['count'];
    return mismatchDescription.add('found $count widget(s)');
  }
}

const Matcher findsOneWidget = _FinderCountMatcher(1);
const Matcher findsNothing = _FinderCountMatcher(0);
Matcher findsNWidgets(int n) => _FinderCountMatcher(n);

final Matcher throwsAssertionError = throwsA(isA<AssertionError>());

/// Thin test wrapper for Flutter's `Placeholder`.
class Placeholder extends StatelessWidget {
  const Placeholder({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox();
}

typedef StateSetter = void Function(VoidCallback fn);

/// Thin test wrapper for Flutter's `StatefulBuilder`.
class StatefulBuilder extends StatefulWidget {
  const StatefulBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, StateSetter setState) builder;

  @override
  State<StatefulBuilder> createState() => _StatefulBuilderState();
}

class _StatefulBuilderState extends State<StatefulBuilder> {
  @override
  Widget build(BuildContext context) => widget.builder(context, setState);
}
