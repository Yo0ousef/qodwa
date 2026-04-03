// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_switch.dart';
import '../screens/about_us_screen.dart';
import 'custom_text.dart';

class DrawerContent extends StatelessWidget {
  const DrawerContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
              child: Image.asset('assets/images/logo.png'),
            ),
            ThemeSwitch(),
            ListTile(
              onTap: () {},
              leading: Icon(
                Icons.settings,
              ),
              title: HeadersCustomText(
                text: 'الاعدادات',
                fontSize: 20,
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const AboutUsScreen(),
                    transitionDuration: Duration(
                      milliseconds: 350,
                    ),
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
              leading: Icon(
                Icons.question_mark_rounded,
              ),
              title: HeadersCustomText(
                text: 'حول تطبيق قدوات',
                fontSize: 20,
              ),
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
                child: CustomText(
                  text: 'Privacy Policy',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
