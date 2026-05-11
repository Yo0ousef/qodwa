import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

class ResourceCard extends StatelessWidget {
  final String title;
  final String link;

  const ResourceCard({
    Key? key,
    required this.title,
    required this.link,
  }) : super(key: key);

  // Future<void> _openLink(BuildContext context) async {
  //   final uri = Uri.tryParse(link);
  //   if (uri == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('رابط غير صالح')),
  //     );
  //     return;
  //   }
  //   if (!await launchUrl(uri)) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('لا يمكن فتح الرابط')),
  //     );
  //   }
  // }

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
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم نسخ الرابط')),
          );
        },
        onTap: () {
          if (link.isNotEmpty) {
            UrlLauncher.launchUrl(Uri.parse(link));
          }
        },
      ),
    );
  }
}
