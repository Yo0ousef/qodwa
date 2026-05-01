import 'package:flutter/material.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/details_custom_text.dart';

class DetailsCard extends StatelessWidget {
  final String title;
  final String details;
  const DetailsCard({super.key, required this.title, required this.details});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionTile(
          backgroundColor: Colors.black12,
          title: CustomText(text: title),
          children: <Widget>[
            ListTile(
              title: DetailsCustomText(
                text: details,
                fontSize: 24,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
