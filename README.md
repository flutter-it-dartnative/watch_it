# watch_it (DartNative)

Simple, reactive state management powered by `get_it` for **DartNative** - drop-in compatible with Flutter's [`watch_it`](https://pub.dev/packages/watch_it).

> **Requirement:** **DartNative 1.13.0 or later** (`dn upgrade`), which provides `dnBuildingElement` and `Element.addUnmountCallback`.

## Installation

```bash
dn pub add watch_it
```

Or in `pubspec.yaml`:

```yaml
dependencies:
  watch_it: ^2.6.0
```

## Usage

Import `package:watch_it/watch_it.dart` just as in Flutter:

```dart
import 'package:dartnative/dartnative.dart';
import 'package:watch_it/watch_it.dart';

class CounterModel extends ChangeNotifier {
  int count = 0;
  void increment() {
    count++;
    notifyListeners();
  }
}

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final count = watchPropertyValue((CounterModel m) => m.count);
    return Text('$count');
  }
}
```

### DartNative notes

- **Works in any widget:** Because DartNative exposes `dnBuildingElement`, every `watch*` / `register*Handler` / lifecycle function works inside any `StatelessWidget`, `StatefulWidget`, or `Builder` without needing `WatchingWidget` or `WatchItMixin`. `WatchingWidget`, `WatchingStatefulWidget`, `WatchItMixin`, and `WatchItStatefulWidgetMixin` are still exported as source-compatible passthroughs so Flutter code ports unchanged.
- **Stateful unmount order:** On `StatefulWidget`, `watch_it` cleanup (`onDispose`, `pushScope`, `createOnce` disposal) runs via `addUnmountCallback` right after `State.dispose()`.
- **Subtree tracing across routes:** In DartNative, pushed routes and modal sheets are separate element trees, so `WatchItSubTreeTraceControl` applies within the same element tree.

For full documentation, see [flutter-it.dev](https://flutter-it.dev/documentation/watch_it/getting_started).
