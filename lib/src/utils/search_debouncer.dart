import 'dart:async';
import 'dart:ui';

/// A utility class to prevent executing a function too frequently
/// Useful for network search to reduce API calls while the user is typing
class SearchDebouncer {
  final Duration delay;
  Timer? _timer;

  SearchDebouncer({this.delay = const Duration(milliseconds: 500)});

  /// Executes the action after the specified delay
  /// If called again before the delay ends, the previous call is canceled
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  /// Cancels any pending action
  void cancel() {
    _timer?.cancel();
  }
}
