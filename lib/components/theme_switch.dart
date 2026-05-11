import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/providers/theme_provider.dart';
import 'package:qodwa/values/constants.dart';

class ThemeSwitch extends ConsumerWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return ListTile(
      leading: FaIcon(
        themeMode == ThemeMode.dark
            ? FontAwesomeIcons.solidMoon
            : FontAwesomeIcons.solidSun,
        color: themeMode == ThemeMode.dark ? Colors.white : Colors.yellow,
      ),
      title: HeadersCustomText(text: 'الوضع الليلي', fontSize: 20),
      trailing: Switch(
        thumbColor: WidgetStateColor.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return kLightSecondaryColor;
            }
            return kLightPrimaryColor;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return kLightPrimaryColor;
            }
            return Colors.white;
          },
        ),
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
