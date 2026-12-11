import 'package:flutter/material.dart';

double screenHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double screenWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

double responsiveFontSize(BuildContext context, double baseFontSize) {
  final width = MediaQuery.of(context).size.width;
  final double scaleFactor = (width / 390.0).clamp(0.82, 1.25);
  return baseFontSize * scaleFactor;
}
