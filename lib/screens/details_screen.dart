import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/story_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/details_card.dart';
import 'package:qodwa/values/screen_dimensions.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.person});

  final Person person;
  static String id = "Details Screen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ThemeModeBackground(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: EdgeInsets.only(
              // bottom: screenWidth(context) * 0.035,
              top: screenHeight(context) * .005,
              right: screenHeight(context) * .01,
              left: screenHeight(context) * .01,
            ),
            child: ListView(
              children: <Widget>[
                DetailsCard(title: 'الإسم', details: person.name),
                if (person.lineage != '')
                  DetailsCard(title: 'النسب', details: person.lineage),
                if (person.description != '')
                  DetailsCard(title: 'الصفة', details: person.description),
                if (person.children != '')
                  DetailsCard(title: 'الأبناء', details: person.children),
                if (person.death != '')
                  DetailsCard(title: 'ذكر الوفاة', details: person.death),
                SizedBox(height: screenHeight(context) * 0.04),
                HeadersCustomText(
                  text: "قصص و عبر:",
                  fontSize: 30,
                ),
                SizedBox(height: screenHeight(context) * 0.02),
                ...person.stories.map(
                  (story) => StoryCard(content: story.content, title: story.title),
                  // DetailsCard(title: story.title, details: story.content),
                ),
                SizedBox(height: screenHeight(context) * 0.02),
                CustomText(
                  text: "المصادر :",
                  fontSize: 30,
                ),
                DetailsCard(title: 'المصادر', details: person.resources),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        title: Center(
          child: HeadersCustomText(text: person.nickname,
          ),
        ),
      ),
    );
  }
}
