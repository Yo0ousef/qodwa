import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/helpers/parse_content.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class StoryCard extends ConsumerWidget {
  const StoryCard({super.key, required this.content, required this.title});
  final String title;
  final String content;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionTile(
          collapsedIconColor: kLightPrimaryColor,
          iconColor: Colors.white,
          backgroundColor: Colors.black12,
          title: CustomText(text: title),
          children: <Widget>[
            ListTile(
              // title: CustomText(text:details,fontSize: 20,),
              title: RichText(
                text: TextSpan(
                  children: parseContent(content, themeMode: themeMode),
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
