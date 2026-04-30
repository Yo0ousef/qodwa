import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/screens/home_screen.dart';
import 'package:qodwa/themes/themes.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context , WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: HomeScreen(),
    );
  }

}
