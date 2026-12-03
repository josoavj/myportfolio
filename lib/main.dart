import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/pages/portfolio_home_page.dart';
import 'package:myportfolio/services/github_service.dart';
import 'package:myportfolio/services/language_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser les services
  GitHubService.initializeServerlessUrl();

  // La langue est lue avant le premier rendu : pas de bascule visible.
  final preferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        languageStoreProvider
            .overrideWithValue(PrefsLanguageStore(preferences)),
      ],
      child: const PortfolioApp(),
    ),
  );
}

class PortfolioApp extends ConsumerWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    // Lexend sur tout le thème, y compris primaryTextTheme : sans cela,
    // certains textes réclament Roboto et le moteur le télécharge.
    final baseTheme = ThemeData(
      fontFamily: 'Lexend',
      primarySwatch: Colors.blue,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppConstants.primaryDark,
    );

    return MaterialApp(
      onGenerateTitle: (context) => strings.appTitle,
      debugShowCheckedModeBanner: false,
      locale: ref.watch(languageProvider).locale,
      supportedLocales:
          AppLanguage.values.map((language) => language.locale).toList(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
      ),
      theme: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const PortfolioHomePage(),
    );
  }
}
