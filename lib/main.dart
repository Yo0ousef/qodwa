import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/app/app.dart';
import 'package:qodwa/services/supabase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProviderScope(
        child: App(),
      ),
    ),
  );
}
