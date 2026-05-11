import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/helpers/parse_content.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class DetailsCard extends ConsumerWidget {
  final String title;
  final String details;
  const DetailsCard({super.key, required this.title, required this.details});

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
              title: RichText(
                text: TextSpan(
                  children: parseContent(details, themeMode: themeMode),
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
