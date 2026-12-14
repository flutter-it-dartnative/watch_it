import 'dart:async';

import 'package:dartnative/dartnative.dart';
import 'package:dartnative/testing.dart';
import 'package:test/test.dart';
import 'package:watch_it/watch_it.dart';

class _CounterModel extends ChangeNotifier {
  int count = 0;
  final ValueNotifier<String> label = ValueNotifier<String>('init');

  void increment() {
    count++;
    notifyListeners();
  }
}

class _PlainStatelessWatcher extends StatelessWidget {
  const _PlainStatelessWatcher();

  @override
  Widget build(BuildContext context) {
    final count = watchPropertyValue((_CounterModel m) => m.count);
    final label = watchValue((_CounterModel m) => m.label);
    return Text('$label:$count');
  }
}

class _WatchingWidgetWatcher extends WatchingWidget {
  const _WatchingWidgetWatcher({required this.onDisposed});

  final VoidCallback onDisposed;

  @override
  Widget build(BuildContext context) {
    onDispose(onDisposed);
    final created = createOnce(() => ValueNotifier<int>(10));
    final value = watch(created).value;
    return Text('created:$value');
  }
}

class _StreamAndFutureWatcher extends WatchingWidget {
  const _StreamAndFutureWatcher({required this.stream, required this.future});

  final Stream<String> stream;
  final Future<int> future;

  @override
  Widget build(BuildContext context) {
    final s = watchStream<Stream<String>, String>(
      null,
      target: stream,
      initialValue: 's0',
    );
    final f = watchFuture<Future<int>, int>(
      null,
      target: future,
      initialValue: 0,
    );
    return Text('${s.data}:${f.data}');
  }
}

void main() {
  tearDown(() async {
    await di.reset();
  });

  test('watchPropertyValue and watchValue work in a plain StatelessWidget', () {
    return WidgetTester.run((tester) async {
      final model = _CounterModel();
      di.registerSingleton<_CounterModel>(model);

      await tester.pumpWidget(const App(home: _PlainStatelessWatcher()));
      expect(find.text('init:0').evaluate(), hasLength(1));

      model.increment();
      await tester.pump();
      expect(find.text('init:1').evaluate(), hasLength(1));

      model.label.value = 'next';
      await tester.pump();
      expect(find.text('next:1').evaluate(), hasLength(1));
    });
  });

  test(
    'WatchingWidget, createOnce, watch, and onDispose clean up on unmount',
    () {
      return WidgetTester.run((tester) async {
        var disposed = false;

        await tester.pumpWidget(
          App(home: _WatchingWidgetWatcher(onDisposed: () => disposed = true)),
        );
        expect(find.text('created:10').evaluate(), hasLength(1));
        expect(disposed, isFalse);

        await tester.pumpWidget(const App(home: SizedBox()));
        expect(disposed, isTrue);
      });
    },
  );

  test('watchStream and watchFuture update UI on events and completion', () {
    return WidgetTester.run((tester) async {
      final controller = StreamController<String>.broadcast();
      final completer = Completer<int>();
      addTearDown(controller.close);

      await tester.pumpWidget(
        App(
          home: _StreamAndFutureWatcher(
            stream: controller.stream,
            future: completer.future,
          ),
        ),
      );
      expect(find.text('s0:0').evaluate(), hasLength(1));

      controller.add('s1');
      await tester.pump();
      expect(find.text('s1:0').evaluate(), hasLength(1));

      completer.complete(42);
      await tester.pump();
      expect(find.text('s1:42').evaluate(), hasLength(1));
    });
  });
}
