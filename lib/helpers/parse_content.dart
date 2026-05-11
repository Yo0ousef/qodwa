import 'package:flutter/material.dart';

List<TextSpan> parseContent(String text, {required ThemeMode themeMode}) {
  // This regex matches text inside parentheses or curly braces.
  // Group 1 is for parentheses, and Group 2 is for curly braces.
  final regex = RegExp(r'\((.*?)\)|\{(.*?)\}');
  List<TextSpan> spans = [];
  int start = 0;

  for (final match in regex.allMatches(text)) {
    // Add the text before the current match.
    if (match.start > start) {
      spans.add(TextSpan(
        text: text.substring(start, match.start),
        style: themeMode == ThemeMode.dark
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
      ));
    }

    // Check if the match is for parentheses or curly braces.
    if (match.group(1) != null) {
      // For text inside parentheses, color the inner text blue.
      spans.add(TextSpan(
        text: '(',
        style: themeMode == ThemeMode.dark
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
      ));
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(color: Colors.blue),
      ));
      spans.add(TextSpan(
        text: ')',
        style: themeMode == ThemeMode.dark
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
      ));
    } else if (match.group(2) != null) {
      // For text inside curly braces, color the inner text red.
      spans.add(TextSpan(
        text: '{',
        style: themeMode == ThemeMode.dark
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
        // style: TextStyle(color: Colors.black),
      ));
      spans.add(TextSpan(
        text: match.group(2),
        style: const TextStyle(color: Colors.red),
      ));
      spans.add(TextSpan(
        text: '}',
        style: themeMode == ThemeMode.dark
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
      ));
    }

    start = match.end;
  }

  // Add any text after the last match.
  if (start < text.length) {
    spans.add(TextSpan(
      text: text.substring(start),
      style: themeMode == ThemeMode.dark
          ? TextStyle(color: Colors.white)
          : TextStyle(color: Colors.black),
    ));
  }

  return spans;
}
