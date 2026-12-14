part of 'watch_it.dart';

/// Source-compatibility mixin for Flutter code ported to DartNative.
///
/// On DartNative, watch_it functions work inside any `StatelessWidget`,
/// `StatefulWidget`, or `Builder` without needing this mixin.
mixin WatchItMixin on StatelessWidget {}

/// Source-compatibility mixin for Flutter `StatefulWidget` code ported to DartNative.
///
/// On DartNative, watch_it functions work inside any `StatelessWidget`,
/// `StatefulWidget`, or `Builder` without needing this mixin.
mixin WatchItStatefulWidgetMixin on StatefulWidget {}
