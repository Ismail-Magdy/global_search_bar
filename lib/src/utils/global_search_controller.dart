import 'package:flutter/material.dart';

/// Controller to programmatically interact with the [GlobalSearchBar]
/// Allows clearing text, managing focus, and retrieving the current query
class GlobalSearchController {
  late final TextEditingController textController;
  late final FocusNode focusNode;

  /// Creates a [GlobalSearchController]
  /// You can optionally pass your own [TextEditingController] or [FocusNode] if needed
  GlobalSearchController({
    TextEditingController? textController,
    FocusNode? focusNode,
  }) {
    this.textController = textController ?? TextEditingController();
    this.focusNode = focusNode ?? FocusNode();
  }

  /// Clears the current search query
  void clear() {
    textController.clear();
  }

  /// Requests focus for the search bar (opens the keyboard and overlay)
  void focus() {
    focusNode.requestFocus();
  }

  /// Removes focus from the search bar (closes the keyboard and overlay)
  void unfocus() {
    focusNode.unfocus();
  }

  /// Returns the current text in the search bar
  String get query => textController.text;

  /// Disposes the underlying controllers.
  /// Make sure to call this in your State's dispose() method.
  void dispose() {
    textController.dispose();
    focusNode.dispose();
  }
}
