import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'core/injection/injection_container.dart';
import 'core/bloc/app_bloc_observer.dart';
import 'core/localization/app_localizations.dart';
import 'package:asset_module/asset_module.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize EasyLocalization
  await EasyLocalization.ensureInitialized();

  // Set up dependency injection
  await configureDependencies();

  // Set up BLoC observer for debugging
  Bloc.observer = AppBlocObserver();

  runApp(EasyLocalization(supportedLocales: AppLocalizations.supportedLocales, path: AppLocalizations.translationsPath, fallbackLocale: AppLocalizations.fallbackLocale, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppLocalizations.appTitle,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), textTheme: AppFonts.getTextTheme(), useMaterial3: true),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
