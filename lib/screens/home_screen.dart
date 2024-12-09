import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/home_screen_card.dart';
import 'package:qodwa/components/theme_switch.dart';
import 'package:qodwa/screens/about_us_screen.dart';
import 'package:qodwa/values/screen_dimensions.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final _drawerController = AdvancedDrawerController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AdvancedDrawer(
        backdrop: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blueGrey, Colors.blueGrey.withOpacity(0.2)])),
        ),
        controller: _drawerController,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(
          milliseconds: 350,
        ),
        animateChildDecoration: true,
        rtlOpening: true,
        disabledGestures: false,
        childDecoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 1.0,
          ),
        ], borderRadius: BorderRadius.all(Radius.circular(15))),
        drawer: SafeArea(
          child: ListTileTheme(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  margin: const EdgeInsets.only(
                    top: 20,
                    bottom: 60,
                  ),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: const FlutterLogo(),
                ),
               ThemeSwitch(),
                ListTile(
                  onTap: () {},
                  leading: Icon(Icons.settings),
                  title: CustomText(text:'الاعدادات'),
                ),
                ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            const AboutUsScreen(),
                        transitionDuration: Duration(milliseconds: 350),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                      ),
                    );
                  },
                  leading: Icon(Icons.question_mark_rounded),
                  title: CustomText(text:'حول تطبيق قدوات'),
                ),
                Spacer(),
                DefaultTextStyle(
                  style: TextStyle(
                    fontSize: 14,
                  ),
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    child: CustomText(text:'Privacy Policy'),
                  ),
                ),
              ],
            ),
          ),
        ),
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: _handleMenuButton,
              icon: ValueListenableBuilder<AdvancedDrawerValue>(
                valueListenable: _drawerController,
                builder: (_, value, __) {
                  return AnimatedSwitcher(
                    duration: Duration(
                      milliseconds: 300,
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
            child: Column(
              children: [
                SizedBox(
                  height: screenHeight(context) * .05,
                ),
                CustomText(
                  text: 'قدوات',
                  fontSize: screenWidth(context) * .15,
                ),
                SizedBox(
                  height: screenHeight(context) * .15,
                ),
                Row(
                  children: [
                    HomeScreenCard(
                      text: 'صحابه',
                      width: screenWidth(context) * .4,
                    ),
                    HomeScreenCard(
                      text: 'تابعين',
                      width: screenWidth(context) * .4,
                    ),
                  ],
                ),
                SizedBox(
                  height: screenHeight(context) * .02,
                ),
                HomeScreenCard(
                  text: 'شخصيات مؤثرة',
                  width: screenWidth(context) * .5,
                ),
              ],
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
