import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwaa/app/custom_route.dart';
import 'package:qodwaa/core/error/show_toast_snack_bar.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_switch.dart';
import 'package:qodwaa/features/about_us/presentation/screens/about_us_screen.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:url_launcher/url_launcher.dart';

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
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Image.asset('assets/images/logo.png'),
            ),
            const ThemeSwitch(),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  FadePageRoute(
                    page: const AboutUsScreen(),
                  ),
                );
              },
              leading: const FaIcon(
                FontAwesomeIcons.circleInfo,
                color: Colors.blue,
              ),
              title: const HeadersCustomText(
                text: 'حول تطبيق قدوة',
                fontSize: 20,
              ),
            ),
            ListTile(
              onTap: () async {
                final Uri whatsappUrl = Uri.parse('https://wa.me/201228866491');
                if (await canLaunchUrl(whatsappUrl)) {
                  await launchUrl(whatsappUrl,
                      mode: LaunchMode.externalApplication);
                } else {
                  if (context.mounted) {
                    showToastSnackBar(context, message: 'لا يمكن فتح الواتساب');
                  }
                }
              },
              leading: const FaIcon(
                FontAwesomeIcons.whatsapp,
                color: Colors.green,
              ),
              title: const HeadersCustomText(
                text: 'تواصل معنا عبر الواتساب',
                fontSize: 20,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () async {
                final Uri privacyUrl = Uri.parse(
                    'https://yo0ousef.github.io/qodwa-privacy-policy/');
                if (await canLaunchUrl(privacyUrl)) {
                  await launchUrl(privacyUrl,
                      mode: LaunchMode.externalApplication);
                } else {
                  if (context.mounted) {
                    showToastSnackBar(
                      context,
                      message: 'لا يمكن فتح سياسة الخصوصية',
                    );
                  }
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: const CustomText(
                  color: Colors.white,
                  fontSize: 18,
                  text: 'سياسة الخصوصية',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
