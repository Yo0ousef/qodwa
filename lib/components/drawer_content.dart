import 'package:flutter/material.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_switch.dart';
import '../screens/about_us_screen.dart';
import 'custom_text.dart';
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
              leading: const Icon(
                Icons.chat_rounded,
              ),
              title: const HeadersCustomText(
                text: 'تواصل معنا عبر الواتساب',
                fontSize: 20,
              ),
            ),
            ListTile(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const HeadersCustomText(
                        text: 'دعم التطبيق',
                        fontSize: 20,
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CustomText(
                            text:
                                'يمكنك دعم التطبيق والمساهمة في تطويره من خلال:',
                          ),
                          const SizedBox(height: 16),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.phone_android),
                            title: const Text('فودافون كاش',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle:
                                const Text('اضغط لفتح الرابط في فودافون كاش'),
                            onTap: () async {
                              final Uri vfCashUrl = Uri.parse(
                                  'http://vf.eg/vfcash?id=mt&qrId=3JPMjH');
                              if (await canLaunchUrl(vfCashUrl)) {
                                await launchUrl(vfCashUrl,
                                    mode: LaunchMode.externalApplication);
                              } else {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('لا يمكن فتح الرابط')),
                                  );
                                }
                              }
                            },
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.account_balance),
                            title: const Text('إنستاباي (InstaPay)',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle:
                                const Text('اضغط لفتح الرابط في إنستاباي'),
                            onTap: () async {
                              final Uri instapayUrl = Uri.parse(
                                  'https://ipn.eg/S/yousef.eldeen/instapay/7zVkAF');
                              if (await canLaunchUrl(instapayUrl)) {
                                await launchUrl(instapayUrl,
                                    mode: LaunchMode.externalApplication);
                              } else {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('لا يمكن فتح الرابط')),
                                  );
                                }
                              }
                            },
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            style: TextStyle(fontSize: 20, color: Colors.red),
                            'إغلاق',
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              leading: const Icon(
                Icons.favorite_border_rounded,
              ),
              title: const HeadersCustomText(
                text: 'دعم التطبيق',
                fontSize: 20,
              ),
            ),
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
