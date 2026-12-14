part of 'watch_it.dart';

/// Source-compatibility base class for Flutter `WatchingWidget` code ported to DartNative.
///
/// On DartNative, watch_it functions work inside any `StatelessWidget`,
/// `StatefulWidget`, or `Builder` without needing this base class.
abstract class WatchingWidget extends StatelessWidget {
  const WatchingWidget({super.key});
}

/// Source-compatibility base class for Flutter `WatchingStatefulWidget` code ported to DartNative.
///
/// On DartNative, watch_it functions work inside any `StatelessWidget`,
/// `StatefulWidget`, or `Builder` without needing this base class.
abstract class WatchingStatefulWidget extends StatefulWidget {
  const WatchingStatefulWidget({super.key});
}
