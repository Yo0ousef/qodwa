import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/home_screen_card.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/app/custom_route.dart';
import 'package:qodwa/screens/details_screen.dart';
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
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(
                      height: screenHeight(context) * .1,
                    ),
                    HeadersCustomText(
                      text: person.nickname,
                      fontSize: 35,
                    ),
                    SizedBox(
                      height: screenHeight(context) * .25,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        HomeScreenCard(
                          text: 'نصوص',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsScreen(
                                  person: person,
                                ),
                              ),
                            );
                          },
                        ),
                        HomeScreenCard(
                          text: 'فيديوهات',
                          onTap: () {
                            Navigator.push(
                              context,
                              FadePageRoute(
                                page: VideosScreen(
                                  person: person,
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
