import 'package:flutter/material.dart';
import 'package:qodwa/components/custom_text.dart';

class DetailsCard extends StatelessWidget {
  final String title;
  final String details;
  const DetailsCard({super.key, required this.title, required this.details});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        backgroundColor: Colors.black26,
        title: CustomText(text: title),
        children:  <Widget>[
          ListTile(
            title: CustomText(text:details),
          ),
        ],
      ),
    );
  }
}
