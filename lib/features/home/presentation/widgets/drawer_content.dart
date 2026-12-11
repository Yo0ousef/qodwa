import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwaa/app/custom_route.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
// import 'package:qodwaa/core/widgets/soon_dialog.dart';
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
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Image.asset('assets/images/logo.png'),
            ),
            ThemeSwitch(),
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
              title: HeadersCustomText(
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
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('لا يمكن فتح الواتساب')),
                    );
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
            // ListTile(
            //   onTap: () {
            //     showDialog(
            //       context: context,
            //       builder: (context) {
            //         return Directionality(
            //           textDirection: TextDirection.rtl,
            //           child: AlertDialog(
            //             title: const CustomText(
            //               text: 'دعم التطبيق',
            //               fontSize: 20,
            //             ),
            //             content: Column(
            //               mainAxisSize: MainAxisSize.min,
            //               children: [
            //                 const CustomText(
            //                   text: 'يمكنك دعم التطبيق من خلال',
            //                   fontSize: 18,
            //                 ),
            //                 const SizedBox(height: 16),
            //                 ListTile(
            //                   contentPadding: EdgeInsets.zero,
            //                   leading: const FaIcon(
            //                       FontAwesomeIcons.mobileRetro,
            //                       color: Colors.red),
            //                   title: const Text('فودافون كاش',
            //                       style:
            //                           TextStyle(fontWeight: FontWeight.bold)),
            //                   subtitle:
            //                       const Text('اضغط لفتح الرابط في فودافون كاش'),
            //                   onTap: () async {
            //                     SoonDialog(context);
            //                     // final Uri vfCashUrl = Uri.parse(
            //                     //     'http://vf.eg/vfcash?id=mt&qrId=3JPMjH');
            //                     // if (await canLaunchUrl(vfCashUrl)) {
            //                     //   await launchUrl(vfCashUrl,
            //                     //       mode: LaunchMode.externalApplication);
            //                     // } else {
            //                     //   if (context.mounted) {
            //                     //     ScaffoldMessenger.of(context).showSnackBar(
            //                     //       const SnackBar(
            //                     //           content: Text('لا يمكن فتح الرابط')),
            //                     //     );
            //                     //   }
            //                     // }
            //                   },
            //                 ),
            //                 ListTile(
            //                   contentPadding: EdgeInsets.zero,
            //                   leading: const FaIcon(FontAwesomeIcons.landmark,
            //                       color: Colors.deepPurple),
            //                   title: const Text('إنستاباي (InstaPay)',
            //                       style:
            //                           TextStyle(fontWeight: FontWeight.bold)),
            //                   subtitle:
            //                       const Text('اضغط لفتح الرابط في إنستاباي'),
            //                   onTap: () async {
            //                     SoonDialog(context);
            //                     // final Uri instapayUrl = Uri.parse(
            //                     //     'https://ipn.eg/S/yousef.eldeen/instapay/7zVkAF');
            //                     // if (await canLaunchUrl(instapayUrl)) {
            //                     //   await launchUrl(instapayUrl,
            //                     //       mode: LaunchMode.externalApplication);
            //                     // } else {
            //                     //   if (context.mounted) {
            //                     //     ScaffoldMessenger.of(context).showSnackBar(
            //                     //       const SnackBar(
            //                     //           content: Text('لا يمكن فتح الرابط')),
            //                     //     );
            //                     //   }
            //                     // }
            //                   },
            //                 ),
            //               ],
            //             ),
            //             actions: [
            //               TextButton(
            //                 onPressed: () => Navigator.pop(context),
            //                 child: Text(
            //                   style: TextStyle(fontSize: 20, color: Colors.red),
            //                   'إغلاق',
            //                 ),
            //               ),
            //             ],
            //           ),
            //         );
            //       },
            //     );
            //   },
            //   leading:
            //       const FaIcon(FontAwesomeIcons.solidHeart, color: Colors.red),
            //   title: const HeadersCustomText(
            //     text: 'دعم التطبيق',
            //     fontSize: 20,
            //   ),
            // ),
            Spacer(),
            GestureDetector(
              onTap: () async {
                final Uri privacyUrl = Uri.parse(
                    'https://yo0ousef.github.io/qodwa-privacy-policy/');
                if (await canLaunchUrl(privacyUrl)) {
                  await launchUrl(privacyUrl,
                      mode: LaunchMode.externalApplication);
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('لا يمكن فتح سياسة الخصوصية')),
                    );
                  }
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: CustomText(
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
