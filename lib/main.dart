import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_theme.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/ui/screens/add_event/add_event_screen.dart';
import 'package:evently/ui/screens/auth/login/login_screen.dart';
import 'package:evently/ui/screens/auth/register/register_screen.dart';
import 'package:evently/ui/screens/home/home_screen.dart';
import 'package:evently/ui/screens/onboarding/let_start_screen.dart';
import 'package:evently/ui/screens/onboarding/onboarding_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';
import 'ui/screens/auth/forget_password/forget_password_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final themeProvider = AppThemeProvider();
  await themeProvider.getTheme();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.letStartRouteName,
      routes: {
        AppRoutes.letStartRouteName: (context) => LetStartScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnboardingScreen(),
        AppRoutes.loginRouteName: (context) => LoginScreen(),
        AppRoutes.registerRouteName: (context) => RegisterScreen(),
        AppRoutes.forgetPasswordRouteName: (context) => ForgetPasswordScreen(),
        AppRoutes.addEventRouteName: (context) => AddEventScreen(),
      },

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,

      // Language
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
