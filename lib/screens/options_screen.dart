import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/app/custom_route.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/screens/details_screen.dart';
import 'package:qodwa/screens/videos_screen.dart';
import 'package:qodwa/screens/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qodwa/values/constants.dart';

class OptionsScreen extends StatelessWidget {
  const OptionsScreen({super.key, required this.person});

  final Person person;
  static String id = "Options Screen";

  String get firstWord {
    final nameToUse = person.name_ui.isNotEmpty ? person.name_ui : person.name;
    final words = nameToUse.trim().split(' ');
    if (words.isNotEmpty) {
      return words.first;
    }
    return nameToUse;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios,
                color: isDark ? Colors.white : kLightTextPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.home,
                  color: isDark ? Colors.white : kLightTextPrimary),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (route) => false);
              },
            )
          ],
        ),
        body: ThemeModeBackground(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top Section
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 70,
                              backgroundColor: isDark
                                  ? kDarkSurface
                                  : kLightPrimaryColor.withValues(alpha: 0.1),
                              child: Text(
                                firstWord,
                                style: GoogleFonts.vibes(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? kDarkPrimaryColor
                                      : kLightPrimaryColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14.0, horizontal: 60.0),
                              child: Text(
                                textAlign: TextAlign.center,
                                person.name,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? kDarkTextPrimary
                                      : kLightTextPrimary,
                                ),
                              ),
                            ),
                            if (person.death.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14.0, horizontal: 16.0),
                                child: Text(
                                  maxLines: 6,
                                  overflow: TextOverflow.fade,
                                  person.death,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? kDarkTextSecondary
                                        : kLightTextSecondary,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 20),
                        // Bottom Section
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? Theme.of(context).cardColor
                                  : Colors.white,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                              boxShadow: isDark
                                  ? []
                                  : [
                                      BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.06),
                                        blurRadius: 20,
                                        offset: const Offset(0, -4),
                                      ),
                                    ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'اختر نوع المحتوى',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? kDarkTextPrimary
                                          : kLightTextPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  _buildOptionCard(
                                    context,
                                    title: 'نصوص',
                                    subtitle: 'اقرأ النصوص والتفاصيل',
                                    icon: Icons.description_outlined,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailsScreen(person: person),
                                        ),
                                      );
                                    },
                                    isDark: isDark,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildOptionCard(
                                    context,
                                    title: 'مقاطع',
                                    subtitle: 'شاهد المقاطع والفيديوهات',
                                    icon: Icons.play_circle_outline,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        FadePageRoute(
                                          page: VideosScreen(person: person),
                                        ),
                                      );
                                    },
                                    isDark: isDark,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required VoidCallback onTap,
      required bool isDark}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark
              ? kDarkBackgroundStart
              : kLightPrimaryColor.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white12
                : kLightPrimaryColor.withValues(alpha: 0.15),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark
                    ? kDarkSurface
                    : kLightPrimaryColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon,
                  color: isDark ? kDarkPrimaryColor : kLightPrimaryColor,
                  size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? kDarkTextPrimary : kLightTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? kDarkTextSecondary : kLightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
