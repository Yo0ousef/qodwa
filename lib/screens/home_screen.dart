import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/home_screen_card.dart';
import 'package:qodwa/providers/sa7aba_provider.dart';
import 'package:qodwa/providers/sa7abiat_provider.dart';
import 'package:qodwa/providers/tab3een_provider.dart';
import 'package:qodwa/providers/tabe3at_provider.dart';
import 'package:qodwa/app/custom_route.dart';
import 'package:qodwa/screens/browsing_screen.dart';
import 'package:qodwa/values/screen_dimensions.dart';

import '../components/drawer_content.dart';
// import '../providers/theme_provider.dart';

class HomeScreen extends ConsumerWidget {
  HomeScreen({super.key});

  static String id = "Home Screen";
  final _drawerController = AdvancedDrawerController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final themeMode = ref.watch(themeModeProvider);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AdvancedDrawer(
        backdrop: ThemeModeBackground(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        controller: _drawerController,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(
          milliseconds: 350,
        ),
        animateChildDecoration: true,
        rtlOpening: true,
        disabledGestures: false,
        childDecoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 1.0,
            ),
          ],
          borderRadius: BorderRadius.all(
            Radius.circular(
              15,
            ),
          ),
        ),
        drawer: DrawerContent(),
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: _handleMenuButton,
              icon: ValueListenableBuilder<AdvancedDrawerValue>(
                valueListenable: _drawerController,
                builder: (_, value, __) {
                  return AnimatedSwitcher(
                    duration: Duration(
                      milliseconds: 100,
                    ),
                    child: Icon(
                      value.visible ? Icons.clear : Icons.menu,
                      key: ValueKey<bool>(value.visible),
                    ),
                  );
                },
              ),
            ),
          ),
          body: Center(
            child: ThemeModeBackground(
              child: Column(
                children: [
                  SizedBox(
                    height: screenHeight(context) * .05,
                  ),
                  HeadersCustomText(
                    text: 'قدوة',
                    fontSize: screenWidth(context) * .15,
                  ),
                  SizedBox(
                    height: screenHeight(context) * .25,
                  ),
                  Row(
                    children: [
                      HomeScreenCard(
                        text: 'صحابة',
                        width: screenWidth(context) * .4,
                        onTap: () {
                          Navigator.push(
                            context,
                            FadePageRoute(
                              page: BrowsingScreen(
                                title: "من الصحابة",
                                malesProvider: Sa7abaProvider(),
                                femalesProvider: Sa7abiatProvider(),
                              ),
                            ),
                          );
                        },
                      ),
                      HomeScreenCard(
                        text: 'تابعين',
                        width: screenWidth(context) * .4,
                        onTap: () {
                          Navigator.push(
                            context,
                            FadePageRoute(
                              page: BrowsingScreen(
                                title: "من التابعين",
                                malesProvider: Tab3eenProvider(),
                                femalesProvider: Tabe3atProvider(),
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
                  // HomeScreenCard(
                  //   text: 'شخصيات مؤثرة',
                  //   width: screenWidth(context) * .5,
                  //   onTap: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) => BrowsingScreen(
                  //           title: "شخصيات مؤثرة",
                  //           requestFunction: PersonProvider()
                  //             ..getAllInfluencers(),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleMenuButton() {
    _drawerController.showDrawer();
  }
}
