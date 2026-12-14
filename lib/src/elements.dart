part of 'watch_it.dart';

final _watchItStates = Expando<_WatchItState>('watch_it');

/// Returns the [_WatchItState] bound to the currently building DartNative [Element].
///
/// Uses `dnBuildingElement`, `addUnmountCallback`, and `addSubscription` from
/// `package:dartnative/plugin.dart` (DartNative 1.13.0+) so watch_it works
/// inside any `StatelessWidget`, `StatefulWidget`, or `Builder` without
/// overriding `createElement()`.
_WatchItState _currentWatchItState(String caller) {
  final element = dnBuildingElement;
  assert(
    element != null,
    '$caller can only be called inside a widget\'s build function',
  );
  final el = element!;
  var state = _watchItStates[el];
  if (state == null) {
    final created = state = _WatchItState()..init(el);
    _watchItStates[el] = created;
    el.addUnmountCallback(() {
      _watchItStates[el] = null;
      created.dispose();
    });
  }
  if (state._newBuild) {
    state._newBuild = false;
    final s = state;
    el.addSubscription(() => s._newBuild = true);
    state.resetCurrentWatch();
  }
  return state;
}
