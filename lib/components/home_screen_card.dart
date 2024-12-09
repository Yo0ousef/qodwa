import 'package:flutter/material.dart';
import 'package:qodwa/screens/browsing_screen.dart';
import 'package:qodwa/values/screen_dimensions.dart';

class HomeScreenCard extends StatelessWidget {
  final String text;
  final double width;

  const HomeScreenCard({
    super.key,
    required this.text,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BrowsingScreen(),
          ),
        );
      },
      child: Container(
        height: screenHeight(context) * .15,
        width: width,
        margin: EdgeInsets.symmetric(
            horizontal: screenWidth(context) * .04, vertical: screenHeight(context) * .01),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(
              15,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 2,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: screenWidth(context) * .075,
            ),
          ),
        ),
      ),
    );
  }
}
