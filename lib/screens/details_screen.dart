import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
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
            padding: EdgeInsets.symmetric(
                horizontal: screenWidth(context) * 0.05,
                vertical: screenHeight(context) * .01),
            child: ListView(
              children: <Widget>[
                DetailsCard(title: 'اسمه', details: person.name),
                if (person.lineage != '')
                  DetailsCard(title: 'نسبه', details: person.lineage),
                if (person.description != '')
                  DetailsCard(title: 'صفته', details: person.description),
                if (person.children != '')
                  DetailsCard(title: 'أبنائه', details: person.children),
                if (person.death != '')
                  DetailsCard(title: 'ذكر وفاته', details: person.death),
                SizedBox(height: screenHeight(context) * 0.04),
                CustomText(
                  text: "قصص عنه:",
                  fontSize: 30,
                ),
                SizedBox(height: screenHeight(context) * 0.02),
                ...person.stories
                    .map(
                      (story) =>
                          DetailsCard(title: story.title, details: story.content),
                    )
                    .toList(),
                SizedBox(height: screenHeight(context) * 0.02),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        title: Center(
          child: CustomText(text: person.name),
        ),
      ),
    );
  }
}
