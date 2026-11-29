import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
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
          context.read<ThemeCubit>().toggleTheme(value);
        },
      ),
    );
  }
}
