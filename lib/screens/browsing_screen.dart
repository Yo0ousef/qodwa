import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/filter_card.dart';
import 'package:qodwa/screens/details_screen.dart';
import 'package:qodwa/values/screen_dimensions.dart';
import 'package:qodwa/providers/person_provider.dart';

class BrowsingScreen extends StatelessWidget {
  const BrowsingScreen({ required this.title, required this.requestFunction});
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
            child: CustomText(
              text: title,
              fontSize: 35,
            ),
          ),
        ),
        body: Consumer<PersonProvider>(
          builder: (context, personProvider, child) {
            return personProvider.isLoading
                ? Center(
                    child: CircularProgressIndicator(),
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
                          FilterCard(),
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                                childCount: personProvider.personsList.length,
                                (context, index) {
                              return Card(
                                child: ListTile(
                                  title: Center(
                                    child: Text(
                                      personProvider.personsList[index].name,
                                    ),
                                  ),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailsScreen(
                                          person:
                                              personProvider.personsList[index],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
