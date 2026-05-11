import 'package:flutter/material.dart';

Future<dynamic> SoonDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: const Text(
          'قريباً...',
          style: TextStyle(fontSize: 30),
        ),
        content: const Text(
          'سيتم تفعيل الميزة قريباً.',
          style: TextStyle(fontSize: 20),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'حسنا',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                  fontSize: 20),
            ),
          ),
        ],
      ),
    ),
  );
}
