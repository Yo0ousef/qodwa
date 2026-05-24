import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/resource_card.dart';
import 'package:qodwa/components/story_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/screens/home_screen.dart';
import 'package:qodwa/components/details_card.dart';
import 'package:qodwa/values/screen_dimensions.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.person});

  final Person person;
  static String id = "Details Screen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false);
          },
        ),
        centerTitle: true,
        title: HeadersCustomText(
          text: person.name_ui,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: ThemeModeBackground(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: EdgeInsets.only(
              top: screenHeight(context) * .005,
              right: screenHeight(context) * .01,
              left: screenHeight(context) * .01,
            ),
            child: ListView(
              children: <Widget>[
                DetailsCard(title: 'الاسم', details: person.name),
                if (person.lineage != '')
                  DetailsCard(title: 'النسب', details: person.lineage),
                if (person.looks != '')
                  DetailsCard(title: 'الصفة', details: person.looks),
                if (person.sons != '')
                  DetailsCard(title: 'الأبناء', details: person.sons),
                if (person.death != '')
                  DetailsCard(title: 'ذكر الوفاة', details: person.death),
                SizedBox(height: screenHeight(context) * 0.04),
                HeadersCustomText(
                  textAlign: TextAlign.right,
                  text: "قصص و عبر:",
                  fontSize: 30,
                ),
                SizedBox(height: screenHeight(context) * 0.02),
                ...person.stories.entries
                    .map(
                      (entry) => StoryCard(
                        content: entry.value['content']?.toString() ?? '',
                        title: entry.value['title']?.toString() ?? '',
                      ),
                    )
                    .toList(),
                SizedBox(height: screenHeight(context) * 0.02),
                CustomText(
                  text: "المصادر :",
                  fontSize: 30,
                ),
                SizedBox(height: screenHeight(context) * 0.02),
                ...person.resources.entries
                    .map(
                      (entry) => ResourceCard(
                        title: entry.value['title']?.toString() ?? '',
                        link: entry.value['content']?.toString() ?? '',
                      ),
                    )
                    .toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
