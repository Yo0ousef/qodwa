import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qodwaa/core/error/show_toast_snack_bar.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

class ResourceCard extends StatelessWidget {
  final String title;
  final String link;

  const ResourceCard({
    super.key,
    required this.title,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        title: CustomText(
          text: title,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
        trailing: const Icon(Icons.open_in_new, size: 20),
        onLongPress: () {
          Clipboard.setData(ClipboardData(text: link));
          showToastSnackBar(
            context, message: "تم نسخ الرابط بنجاح"
          );
        },
        onTap: () {
          if (link.isNotEmpty) {
            url_launcher.launchUrl(Uri.parse(link));
          }
        },
      ),
    );
  }
}
