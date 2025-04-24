import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/browsing_screen_body.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/filter_card.dart';
import 'package:qodwa/values/screen_dimensions.dart';
import 'package:qodwa/providers/person_provider.dart';

class BrowsingScreen extends StatelessWidget {
  const BrowsingScreen(
      {super.key, required this.title, required this.requestFunction});

  static String id = "Browsing Screen";
  final String title;
  final PersonProvider requestFunction;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => requestFunction,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: HeadersCustomText(
              text: title,
              fontSize: 35,
            ),
          ),
        ),
        body: Consumer<PersonProvider>(
          builder: (context, personProvider, child) {
            // List<Person> fullList = personProvider.personsList;
            List<Person> malesList = personProvider.personsList
                .where((user) => user.gender == 'm')
                .toList();
            List<Person> femalesList = personProvider.personsList
                .where((user) => user.gender == 'f')
                .toList();
            return ThemeModeBackground(
              child: personProvider.isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    )  : personProvider.personsList.isEmpty
                  ? Center(
                child: CustomText(
                 text:  'لا يوجد اتصال بالإنترنت',
                  color: Colors.white,

                ),
              )
                  : Directionality(
                      textDirection: TextDirection.rtl,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth(context) * 0.05,
                          vertical: screenHeight(context) * .01,
                        ),
                        child: CustomScrollView(
                          slivers: [
                            FilterCard(
                              isMaleSelected: personProvider.isMaleSelected,
                              screenContent: title,
                              selectMalesFunction: () {
                                personProvider.isMaleSelected = true;
                              },
                              selectFemalesFunction: () {
                                personProvider.isMaleSelected = false;
                              },
                            ),
                            personProvider.isMaleSelected == true
                                ? BrowsingScreenBody(list: malesList)
                                : BrowsingScreenBody(list: femalesList),
                          ],
                        ),
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}
