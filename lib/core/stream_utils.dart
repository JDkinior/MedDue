import 'dart:async';

/// Combines multiple `Stream<List<T>>` into a single `Stream<List<List<T>>>`
/// that is resilient to errors on individual streams: if one profile stream
/// fails, its slice keeps its last known value (or an empty list) instead of
/// stalling the entire combined feed.
Stream<List<List<T>>> combineLatestLists<T>(List<Stream<List<T>>> streams) {
  if (streams.isEmpty) {
    return Stream<List<List<T>>>.value(const []);
  }

  late StreamController<List<List<T>>> controller;
  final subscriptions = <StreamSubscription<List<T>>>[];
  final latestValues = List<List<T>>.generate(streams.length, (_) => <T>[]);
  final hasEmitted = List<bool>.filled(streams.length, false);
  var activeCount = streams.length;

  void emitCombined() {
    if (!controller.isClosed && hasEmitted.every((v) => v)) {
      controller.add(
        latestValues.map((list) => List<T>.unmodifiable(list)).toList(),
      );
    }
  }

  controller = StreamController<List<List<T>>>(
    onListen: () {
      for (var i = 0; i < streams.length; i++) {
        final index = i;
        final sub = streams[index].listen(
          (value) {
            latestValues[index] = value;
            hasEmitted[index] = true;
            emitCombined();
          },
          onError: (_) {
            // Keep last known slice (or empty list) so sibling profiles remain responsive.
            hasEmitted[index] = true;
            emitCombined();
          },
          onDone: () {
            if (!hasEmitted[index]) {
              hasEmitted[index] = true;
              emitCombined();
            }
            activeCount--;
            if (activeCount <= 0 && !controller.isClosed) {
              controller.close();
            }
          },
        );
        subscriptions.add(sub);
      }
    },
    onCancel: () async {
      for (final sub in subscriptions) {
        await sub.cancel();
      }
      subscriptions.clear();
    },
  );

  return controller.stream;
}
