



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:qodwaa/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:qodwaa/features/videos/presentation/widgets/card_action_button.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoDetailsSection extends StatelessWidget {
  final String title;
  final String link;
  final bool isFavorite;
  final bool isDark;

  const VideoDetailsSection({
    required this.title,
    required this.link,
    required this.isFavorite,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [Colors.transparent, Colors.black.withValues(alpha: 0.1)]
              : [Colors.transparent, Colors.grey.withValues(alpha: 0.05)],
        ),
      ),
      child: Column(
        children: [
          CustomText(
            text: title,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CardActionButton(
                icon: isFavorite
                    ? FontAwesomeIcons.solidBookmark
                    : FontAwesomeIcons.bookmark,
                iconColor: isFavorite
                    ? Colors.amber
                    : (isDark ? Colors.white38 : Colors.black38),
                label: isFavorite ? "في المفضلة" : "إضافة إلى المفضلة",
                textColor: isFavorite
                    ? Colors.amber
                    : (isDark ? Colors.white38 : Colors.black38),
                onTap: () {
                  context.read<FavoritesCubit>().toggle(title, link);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite
                            ? 'تم الحذف من المفضلة'
                            : 'تمت الإضافة إلى المفضلة',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              CardActionButton(
                icon: FontAwesomeIcons.share,
                iconColor: Colors.green,
                label: "مشاركة الفيديو",
                textColor: isDark ? Colors.white38 : Colors.black38,
                onTap: () {
                  // ignore: deprecated_member_use
                  Share.share(
                      ' $link : $title , تمت المشاركة من تطبيق قدوة');
                },
              ),
              CardActionButton(
                icon: FontAwesomeIcons.youtube,
                iconColor: Colors.red,
                label: "افتح في يوتيوب",
                textColor: isDark ? Colors.white38 : Colors.black38,
                onTap: () {
                  launchUrl(Uri.parse(link));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
