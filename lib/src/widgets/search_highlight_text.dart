import 'package:flutter/material.dart';

/// A widget that highlights specific text (query) within a larger string (text)
class SearchHighlightText extends StatelessWidget {
  /// The full text (e.g., item name or description)
  final String text;

  /// The specific word/query to highlight
  final String query;

  /// Style for the normal, unhighlighted text
  final TextStyle? textStyle;

  /// Style for the matched/highlighted text
  final TextStyle? highlightStyle;

  const SearchHighlightText({
    super.key,
    required this.text,
    required this.query,
    this.textStyle,
    this.highlightStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return Text(text, style: textStyle);
    }

    final String lowerText = text.toLowerCase();
    final String lowerQuery = query.toLowerCase();

    if (!lowerText.contains(lowerQuery)) {
      return Text(text, style: textStyle);
    }

    List<TextSpan> spans = [];
    int start = 0;
    int indexOfMatch;

    while ((indexOfMatch = lowerText.indexOf(lowerQuery, start)) != -1) {
      // Add the unhighlighted part before the match
      if (indexOfMatch > start) {
        spans.add(TextSpan(
          text: text.substring(start, indexOfMatch),
          style: textStyle,
        ));
      }

      // Add the highlighted match (preserving original case from [text])
      spans.add(TextSpan(
        text: text.substring(indexOfMatch, indexOfMatch + lowerQuery.length),
        style: highlightStyle ??
            const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
      ));

      start = indexOfMatch + lowerQuery.length;
    }

    // Add any remaining unhighlighted text at the end
    if (start < text.length) {
      spans.add(TextSpan(
        text: text.substring(start),
        style: textStyle,
      ));
    }

    return RichText(
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: spans,
      ),
    );
  }
}
