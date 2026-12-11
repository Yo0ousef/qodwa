import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/core/widgets/loading_overlay.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/features/home/presentation/screens/home_screen.dart';
import 'package:qodwaa/core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                builder: (context, child) {
                  final mediaQuery = MediaQuery.of(context);
                  return MediaQuery(
                    data: mediaQuery.copyWith(
                      textScaler: mediaQuery.textScaler.clamp(
                        minScaleFactor: 0.85,
                        maxScaleFactor: 1.25,
                      ),
                    ),
                    child: child!,
                  );
                },
                home: HomeScreen(),
              ),
              const LoadingOverlay(),
            ],
          ),
        );
      },
    );
  }
}
