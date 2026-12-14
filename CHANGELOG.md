## 2.6.0

* Initial DartNative release on `dartpub.dev` with full API parity with Flutter `watch_it` 2.6.0.
* Uses `dnBuildingElement`, `Element.addUnmountCallback`, `Element.addSubscription`, and `Element.markDirty` (requires **DartNative 1.13.0+**, run `dn upgrade`).
* Works in any `StatelessWidget`, `StatefulWidget`, or `Builder`, while keeping `WatchingWidget`, `WatchingStatefulWidget`, `WatchItMixin`, and `WatchItStatefulWidgetMixin` for 100% source compatibility.
* Zero runtime dependency on `listen_it`.
