import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/app/app.dart';
import 'package:qodwa/services/supabase_service.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Force the app to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Preserve the splash screen while initializing services
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  try {
    await SupabaseService.initialize();
  } catch (e) {
    debugPrint('🚨 Supabase initialization failed: $e');
  } finally {
    debugPrint('👋 Removing splash screen...');
    FlutterNativeSplash.remove();
  }
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
