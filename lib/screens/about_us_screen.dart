import 'package:flutter/material.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});
  static String id = "About Us Screen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: CustomText(
            text: 'About us',
          ),
        ),
      ),
      body: ThemeModeBackground(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView(
            children: [
              ExpansionTile(
                title: CustomText(
                  text: 'Who is Qodwa',
                ),
                children: [
                  ListTile(
                    title: CustomText(
                      text:
                          'Qodwa is an application that focuses on people who had infeluance on humanity from muslims so each muslim can do like they did and make them a idol for himself.',
                      fontSize: 20,
                      fontWeight: FontWeight.normal,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
