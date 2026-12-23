import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:qodwaa/app/app.dart';
import 'package:qodwaa/app/dependencies.dart';
import 'package:qodwaa/core/loading/cubit/loading_cubit.dart';
import 'package:qodwaa/core/shared_preferences/prefs.dart';
import 'package:qodwaa/core/theme/cubit/theme_cubit.dart';
import 'package:qodwaa/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:qodwaa/features/persons/presentation/cubit/persons_cubit.dart';
import 'package:qodwaa/core/network/supabase_service.dart';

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
    await Prefs.init();
    await SupabaseService.initialize();
  } catch (e) {
    if (kDebugMode) {
      debugPrint('🚨 Initialization failed: $e');
    }
  } finally {
    if (kDebugMode) {
      debugPrint('👋 Removing splash screen...');
    }
    FlutterNativeSplash.remove();
  }

  final dependencies = AppDependencies();

  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      <String>['Vibes'],
      await rootBundle.loadString('assets/fonts/OFL.txt'),
    );
  });

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
        BlocProvider<LoadingCubit>(create: (_) => LoadingCubit()),
        BlocProvider<FavoritesCubit>(
          create: (_) => dependencies.createFavoritesCubit()..loadFavorites(),
        ),
        BlocProvider<Sa7abaCubit>(create: (_) => dependencies.createSa7abaCubit()),
        BlocProvider<Sa7abiatCubit>(create: (_) => dependencies.createSa7abiatCubit()),
        BlocProvider<Tab3eenCubit>(create: (_) => dependencies.createTab3eenCubit()),
        BlocProvider<Tabe3atCubit>(create: (_) => dependencies.createTabe3atCubit()),
      ],
      child: const App(),
    ),
  );
}
