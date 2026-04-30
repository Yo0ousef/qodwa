import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/home_screen_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
// import 'package:qodwa/screens/details_screen.dart';
import 'package:qodwa/screens/videos_screen.dart';
import 'package:qodwa/values/screen_dimensions.dart';

class OptionsScreen extends StatelessWidget {
  const OptionsScreen({super.key, required this.person});

  final Person person;
  static String id = "Options Screen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: ThemeModeBackground(
          child: Column(
            children: [
              SizedBox(
                height: screenHeight(context) * .1,
              ),
              HeadersCustomText(
                text: person.nickname,
                fontSize: screenWidth(context) * .1,
              ),
              SizedBox(
                height: screenHeight(context) * .25,
              ),
              Row(
                children: [
                  HomeScreenCard(
                    text: 'نصوص',
                    width: screenWidth(context) * .4,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text(
                            'قريباً...',
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 30),
                          ),
                          content: const Text(
                            'سيتم تفعيل الميزة قريباً.',
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 20),
                          ),
                          actions: [
                            Center(
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  'حسنا',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.teal,
                                      fontSize: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => DetailsScreen(
                      //       person: person,
                      //       // personProvider
                      //       //     .personsList[index],
                      //     ),
                      //   ),
                      // );
                    },
                  ),
                  HomeScreenCard(
                    text: 'فيديوهات',
                    width: screenWidth(context) * .4,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideosScreen(
                            person: person,
                            // personProvider
                            //     .personsList[index],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(
                height: screenHeight(context) * .02,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
