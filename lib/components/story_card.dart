import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/providers/theme_provider.dart';

class StoryCard extends ConsumerWidget {
  const StoryCard({super.key,required this.content , required this.title});
final String title;
final String content;
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    List<TextSpan> parseContent(String text) {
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
            style:  themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
          ));
        }

        // Check if the match is for parentheses or curly braces.
        if (match.group(1) != null) {
          // For text inside parentheses, color the inner text blue.
          spans.add( TextSpan(
            text: '(',
            style:  themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
          ));
          spans.add(TextSpan(
            text: match.group(1),
            style: const TextStyle(color: Colors.blue),
          ));
          spans.add( TextSpan(
            text: ')',
            style:  themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
          ));
        } else if (match.group(2) != null) {
          // For text inside curly braces, color the inner text red.
          spans.add(TextSpan(
            text: '{',
            style: themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
            // style: TextStyle(color: Colors.black),
          ));
          spans.add(TextSpan(
            text: match.group(2),
            style: const TextStyle(color: Colors.red),
          ));
          spans.add( TextSpan(
            text: '}',
            style:  themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
          ));
        }

        start = match.end;
      }

      // Add any text after the last match.
      if (start < text.length) {
        spans.add(TextSpan(
          text: text.substring(start),
          style:  themeMode == ThemeMode.dark? TextStyle(color: Colors.white):TextStyle(color: Colors.black),
        ));
      }

      return spans;
    }
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionTile(
          backgroundColor: Colors.black12,
          title: CustomText(text: title),
          children: <Widget>[
            ListTile(
              // title: CustomText(text:details,fontSize: 20,),
              title: RichText(
                text: TextSpan(
                  children: parseContent(content),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///TODO:the code that only colors the text inside parentheses
// List<TextSpan> parseContent(String text) {
//   // RegExp to capture text within parentheses (excluding the parentheses from the group)
//   final regex = RegExp(r'\((.*?)\)');
//   List<TextSpan> spans = [];
//   int start = 0;
//
//   for (final match in regex.allMatches(text)) {
//     // Add text before the match as normal text
//     if (match.start > start) {
//       spans.add(TextSpan(
//         text: text.substring(start, match.start),
//         style: const TextStyle(color: Colors.black),
//       ));
//     }
//
//     // Add the opening parenthesis with default color
//     spans.add(const TextSpan(
//       text: '(',
//       style: TextStyle(color: Colors.black),
//     ));
//
//     // Add the inner text with blue color
//     spans.add(TextSpan(
//       text: match.group(1),
//       style: const TextStyle(color: Colors.blue),
//     ));
//
//     // Add the closing parenthesis with default color
//     spans.add(const TextSpan(
//       text: ')',
//       style: TextStyle(color: Colors.black),
//     ));
//
//     start = match.end;
//   }
//
//   // Add any remaining text after the last match
//   if (start < text.length) {
//     spans.add(TextSpan(
//       text: text.substring(start),
//       style: const TextStyle(color: Colors.black),
//     ));
//   }
//
//   return spans;
// }
///TODO:the code that color both the text and the parentheses
  // List<TextSpan> parseContent(String text) {
  //   // RegExp to capture text within parentheses (including the parentheses)
  //   final regex = RegExp(r'\((.*?)\)');
  //   List<TextSpan> spans = [];
  //   int start = 0;
  //
  //   // Iterate over all matches
  //   for (final match in regex.allMatches(text)) {
  //     // Add text before the match as normal text
  //     if (match.start > start) {
  //       spans.add(TextSpan(
  //         text: text.substring(start, match.start),
  //         style: TextStyle(color: Colors.black),
  //       ));
  //     }
  //     // Add the matched text (parentheses and the inner text) with blue color
  //     spans.add(TextSpan(
  //       text: text.substring(match.start, match.end),
  //       style: TextStyle(color: Colors.blue),
  //     ));
  //     start = match.end;
  //   }
  //   // Add any remaining text after the last match
  //   if (start < text.length) {
  //     spans.add(TextSpan(
  //       text: text.substring(start),
  //       style: TextStyle(color: Colors.black),
  //     ));
  //   }
  //   return spans;
  // }


