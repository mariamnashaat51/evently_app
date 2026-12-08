import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_theme.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/ui/screens/add_event/add_event_screen.dart';
import 'package:evently/ui/screens/auth/login/login_screen.dart';
import 'package:evently/ui/screens/auth/register/register_screen.dart';
import 'package:evently/ui/screens/edit_event/edit_event_screen.dart';
import 'package:evently/ui/screens/event_details/event_details_screen.dart';
import 'package:evently/ui/screens/home/home_screen.dart';
import 'package:evently/ui/screens/onboarding/let_start_screen.dart';
import 'package:evently/ui/screens/onboarding/onboarding_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/app_localizations.dart';
import 'ui/screens/auth/forget_password/forget_password_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await GoogleSignIn.instance.initialize(
    serverClientId: '542790364937-kfjetjgki82mdnbuuv0je0qs7g4j1r9n.apps.googleusercontent.com',
  );

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool showOnBoarding = prefs.getBool('onBoarding') ?? true;

  final themeProvider = AppThemeProvider();
  await themeProvider.getTheme();

  final languageProvider = AppLanguageProvider();
  await languageProvider.getLanguage();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: languageProvider),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: MyApp(showOnBoarding: showOnBoarding),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.showOnBoarding});
  final bool showOnBoarding;
  @override
  Widget build(BuildContext context) {
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: showOnBoarding
          ? AppRoutes.letStartRouteName
          : AppRoutes.loginRouteName,
      routes: {
        AppRoutes.letStartRouteName: (context) => LetStartScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnboardingScreen(),
        AppRoutes.loginRouteName: (context) => LoginScreen(),
        AppRoutes.registerRouteName: (context) => RegisterScreen(),
        AppRoutes.forgetPasswordRouteName: (context) => ForgetPasswordScreen(),
        AppRoutes.addEventRouteName: (context) => AddEventScreen(),
        AppRoutes.eventDetailsRouteName: (context) => EventDetailsScreen(),
        AppRoutes.editEventRouteName: (context) {
          final event = ModalRoute.of(context)!.settings.arguments as Events;

          return EditEventScreen(event: event);
        },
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
