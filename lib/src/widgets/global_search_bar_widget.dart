import 'package:flutter/material.dart';
import '../utils/global_search_controller.dart';
import '../utils/search_debouncer.dart';

class GlobalSearchBar<T> extends StatefulWidget {
  /// Controller to programmatically control the search bar (clear text, request focus).
  final GlobalSearchController? controller;

  /// Function responsible for returning search results (supports Future for API).
  final Future<List<T>> Function(String query) searchCallback;

  /// Callback triggered when results are successfully fetched.
  final void Function(List<T> results)? onResults;

  /// Callback triggered to notify the parent about the loading state.
  final void Function(bool isLoading)? onLoading;

  /// Callback triggered if an error occurs during the searchCallback.
  final void Function(Object error)? onError;

  /// The delay duration before sending the request (Debounce) to reduce API consumption.
  final Duration debounceDuration;

  /// Custom input decoration for the TextField.
  final InputDecoration? inputDecoration;

  /// Custom text style for the TextField.
  final TextStyle? textStyle;

  /// Cursor color for the TextField.
  final Color? cursorColor;

  // --- Search History Functions ---
  /// Set to true to enable local search history.
  final bool enableHistory;

  /// Fetch the search history upon initialization.
  final Future<List<String>> Function()? fetchHistory;

  /// Save a new search query.
  final void Function(String query)? saveHistory;

  /// Custom builder for history UI. Renders directly below the search bar.
  final Widget Function(BuildContext context, List<String> history,
      void Function(String) onHistoryTap)? historyBuilder;

  const GlobalSearchBar({
    super.key,
    this.controller,
    required this.searchCallback,
    this.onResults,
    this.onLoading,
    this.onError,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.inputDecoration,
    this.textStyle,
    this.cursorColor,
    this.enableHistory = false,
    this.fetchHistory,
    this.saveHistory,
    this.historyBuilder,
  });

  @override
  State<GlobalSearchBar<T>> createState() => _GlobalSearchBarState<T>();
}

class _GlobalSearchBarState<T> extends State<GlobalSearchBar<T>> {
  late final GlobalSearchController _searchController;
  late final bool _isControllerProvided;
  late final SearchDebouncer _debouncer;

  List<String> _history = [];
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    _isControllerProvided = widget.controller != null;
    _searchController = widget.controller ?? GlobalSearchController();
    _debouncer = SearchDebouncer(delay: widget.debounceDuration);

    if (widget.enableHistory) _loadHistory();

    // Listen to focus changes to show/hide the history
    _searchController.focusNode.addListener(() {
      if (mounted) {
        setState(() {
          _isFocused = _searchController.focusNode.hasFocus;
        });
      }
    });

    // Listen in case the developer calls controller.clear() from outside
    _searchController.textController.addListener(_onControllerTextChanged);
  }

  void _onControllerTextChanged() {
    if (_searchController.query.trim().isEmpty) {
      _debouncer.cancel();
      widget.onResults?.call([]);
      widget.onLoading?.call(false);
    }
  }

  Future<void> _loadHistory() async {
    if (widget.fetchHistory != null) {
      final historyList = await widget.fetchHistory!();
      if (mounted) {
        setState(() => _history = historyList);
      }
    }
  }

  void _addToHistory(String query) {
    if (!widget.enableHistory || query.trim().isEmpty) return;

    setState(() {
      _history.remove(query);
      _history.insert(0, query);
      if (_history.length > 5) _history.removeLast(); // Keep top 5
    });

    widget.saveHistory?.call(query);
  }

  void _onTextChanged(String query) {
    if (query.trim().isEmpty) {
      _debouncer.cancel();
      widget.onResults?.call([]);
      widget.onLoading?.call(false);
      return;
    }

    _debouncer.run(() async {
      widget.onLoading?.call(true);

      try {
        final results = await widget.searchCallback(query);
        if (mounted) {
          widget.onResults?.call(results);
        }
      } catch (e) {
        if (mounted) {
          widget.onError?.call(e);
          widget.onResults?.call([]);
        }
      } finally {
        if (mounted) {
          widget.onLoading?.call(false);
        }
      }
    });
  }

  void _handleHistorySelection(String term) {
    _searchController.textController.text = term;
    _searchController.textController.selection =
        TextSelection.collapsed(offset: term.length);
    _searchController.unfocus();
    _onTextChanged(term);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _searchController.textController,
          focusNode: _searchController.focusNode,
          onChanged: _onTextChanged,
          onSubmitted:
              _addToHistory, // Save to history when user hits 'Search/Done'
          style: widget.textStyle,
          cursorColor: widget.cursorColor,
          decoration: widget.inputDecoration ??
              const InputDecoration(
                hintText: 'Search...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
        ),

        // Render History directly below the search bar if enabled, empty, and focused
        if (widget.enableHistory &&
            _searchController.query.trim().isEmpty &&
            _history.isNotEmpty &&
            _isFocused &&
            widget.historyBuilder != null)
          widget.historyBuilder!(context, _history, _handleHistorySelection),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.textController.removeListener(_onControllerTextChanged);
    _debouncer.cancel();
    if (!_isControllerProvided) {
      _searchController.dispose();
    }
    super.dispose();
  }
}
