import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/browsing_screen_body.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/filter_card.dart';
import 'package:qodwa/values/constants.dart';
import 'package:qodwa/values/screen_dimensions.dart';
import 'package:qodwa/providers/person_provider.dart';


class BrowsingScreen extends StatefulWidget {
  const BrowsingScreen({
    super.key,
    required this.title,
    required this.requestFunction,
  });

  static String id = "Browsing Screen";
  final String title;
  final PersonProvider requestFunction;

  @override
  State<BrowsingScreen> createState() => _BrowsingScreenState();
}

class _BrowsingScreenState extends State<BrowsingScreen> {
  TextEditingController _searchController = TextEditingController();
  String searchQuery = '';
  bool isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => widget.requestFunction,
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: HeadersCustomText(
              text: widget.title,
              fontSize: 35,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60),
            child: Padding(
              padding:  EdgeInsets.symmetric(vertical: 8.0,
                horizontal: screenWidth(context) * 0.06,
              ),
              child: isSearching
                  ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.trim().toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: '... ابحث هنا',
                  fillColor: Colors.white10,
                  filled: true,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kLightPrimaryColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.search,color: kLightPrimaryColor,),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.close,color: kLightPrimaryColor,),
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        searchQuery = '';
                        isSearching = false;
                      });
                    },
                  ),
                ),
              )
                  : InkWell(
                onTap: () {
                  setState(() {
                    isSearching = true;
                  });
                },
                child: Container(
                  width: 150,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.centerRight,
                  child: Row(
                    children: [
                      Icon(Icons.search, color: kLightPrimaryColor),
                      SizedBox(width: 10),
                      Text(
                        '... ابحث هنا',
                        style: TextStyle(color: kLightPrimaryColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Consumer<PersonProvider>(
          builder: (context, personProvider, child) {
            List<Person> malesList = personProvider.personsList
                .where((user) =>
            user.gender == 'm' &&
                user.nickname.contains(searchQuery))
                .toList();

            List<Person> femalesList = personProvider.personsList
                .where((user) =>
            user.gender == 'f' &&
                user.name.contains(searchQuery))
                .toList();

            return ThemeModeBackground(
              child: personProvider.isLoading
                  ? Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
                  : personProvider.personsList.isEmpty
                  ? Center(
                child: CustomText(
                  text: 'تأكد من اتصال الإنترنت',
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
                        isMaleSelected:
                        personProvider.isMaleSelected,
                        screenContent: widget.title,
                        selectMalesFunction: () {
                          personProvider.isMaleSelected = true;
                        },
                        selectFemalesFunction: () {
                          personProvider.isMaleSelected = false;
                        },
                      ),
                      personProvider.isMaleSelected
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

// class BrowsingScreen extends StatelessWidget {
//   const BrowsingScreen(
//       {super.key, required this.title, required this.requestFunction});
//
//   static String id = "Browsing Screen";
//   final String title;
//   final PersonProvider requestFunction;
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => requestFunction,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Center(
//             child: HeadersCustomText(
//               text: title,
//               fontSize: 35,
//             ),
//           ),
//         ),
//         body: Consumer<PersonProvider>(
//           builder: (context, personProvider, child) {
//             // List<Person> fullList = personProvider.personsList;
//             List<Person> malesList = personProvider.personsList
//                 .where((user) => user.gender == 'm')
//                 .toList();
//             List<Person> femalesList = personProvider.personsList
//                 .where((user) => user.gender == 'f')
//                 .toList();
//             return ThemeModeBackground(
//               child: personProvider.isLoading
//                   ? Center(
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                       ),
//                     )  : personProvider.personsList.isEmpty
//                   ? Center(
//                 child: CustomText(
//                  text:  'تأكد من اتصال الإنترنت',
//                   color: Colors.white,
//
//                 ),
//               )
//                   : Directionality(
//                       textDirection: TextDirection.rtl,
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: screenWidth(context) * 0.05,
//                           vertical: screenHeight(context) * .01,
//                         ),
//                         child: CustomScrollView(
//                           slivers: [
//                             FilterCard(
//                               isMaleSelected: personProvider.isMaleSelected,
//                               screenContent: title,
//                               selectMalesFunction: () {
//                                 personProvider.isMaleSelected = true;
//                               },
//                               selectFemalesFunction: () {
//                                 personProvider.isMaleSelected = false;
//                               },
//                             ),
//                             personProvider.isMaleSelected == true
//                                 ? BrowsingScreenBody(list: malesList)
//                                 : BrowsingScreenBody(list: femalesList),
//                           ],
//                         ),
//                       ),
//                     ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
