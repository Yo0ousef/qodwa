import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/providers/theme_provider.dart';

class ThemeSwitch extends ConsumerWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return ListTile(
      leading: Icon(
          themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
      title: Text('الوضع الليلي'),
      trailing: Switch(
        value: themeMode == ThemeMode.dark,
        onChanged: (value) {
          ref
              .read(themeModeProvider.notifier)
              .update((state) => value ? ThemeMode.dark : ThemeMode.light);
        },
      ),
    );
  }
}
