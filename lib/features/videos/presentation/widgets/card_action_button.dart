import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';

class CardActionButton extends StatelessWidget {
  final dynamic icon;
  final Color iconColor;
  final String label;
  final Color textColor;
  final VoidCallback onTap;

  const CardActionButton({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, size: 15, color: iconColor),
          const SizedBox(width: 8),
          CustomText(
            text: label,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ],
      ),
    );
  }
}
