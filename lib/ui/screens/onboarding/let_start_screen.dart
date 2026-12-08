import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/app_assets.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/ui/common/widget/custom_elevated_button.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LetStartScreen extends StatelessWidget {
  const LetStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = context.height;
    double width = context.width;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );

    bool isEnglish = languageProvider.appLanguage == 'en';

    return Directionality(
      textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.014,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: height * 0.022,
                children: [
                  // 1. Logo
                  themeProvider.isDark
                      ? Image.asset(AppAssets.darkLogo)
                      : Image.asset(AppAssets.lightLogo),

                  // 2. Image
                  Center(
                    child: themeProvider.isDark
                        ? Image.asset(AppAssets.onboardingDark1)
                        : Image.asset(AppAssets.onboardingLight1),
                  ),

                  // 3. Title Text
                  Text(
                    AppLocalizations.of(context)!.personalize_your_experience,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  // 4. Description Text
                  Text(
                    AppLocalizations.of(context)!.choose,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),

                  // 5. Language Selection Row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.language,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),

                      // Arabic or English
                      AnimatedToggleSwitch<String>.rolling(
                        current: languageProvider.appLanguage,
                        values: const ['en', 'ar'],
                        onChanged: (value) async {
                          await languageProvider.changeLanguage(value);
                        },
                        iconBuilder: (value, foreground) {
                          return Text(
                            value == 'en'
                                ? AppLocalizations.of(context)!.en
                                : AppLocalizations.of(context)!.ar,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontSize: 20),
                          );
                        },
                        style: ToggleStyle(
                          indicatorColor: Theme.of(context).highlightColor,
                          backgroundColor: Theme.of(context).dividerColor,
                          borderColor: AppColors.transparentColor,
                        ),
                      ),
                    ],
                  ),

                  // 6. Theme Selection Row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.theme,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),

                      // Light or Dark
                      AnimatedToggleSwitch<bool>.dual(
                        current: themeProvider.isDark,
                        first: false,
                        second: true,
                        onChanged: (value) {
                          themeProvider.changeTheme(
                            value ? ThemeMode.dark : ThemeMode.light,
                          );
                        },
                        iconBuilder: (value) {
                          return Icon(
                            value ? Icons.dark_mode : Icons.light_mode,
                            color: Theme.of(context).primaryColor,
                          );
                        },
                        textBuilder: (value) {
                          return Center(
                            child: Text(
                              value
                                  ? AppLocalizations.of(context)!.dark
                                  : AppLocalizations.of(context)!.light,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontSize: 20),
                            ),
                          );
                        },
                        style: ToggleStyle(
                          indicatorColor: Theme.of(context).highlightColor,
                          backgroundColor: Theme.of(context).dividerColor,
                          borderColor: AppColors.transparentColor,
                        ),
                      ),
                    ],
                  ),

                  // 7. Let's Start Button
                  CustomElevatedButton(
                    onPressed: () {
                      saveOnBoardingState();
                      Navigator.of(context)
                          .pushReplacementNamed(AppRoutes.onBoardingRouteName);
                    },
                    verticalPadding: height * 0.014,
                    radius: 16,
                    child: Text(
                      AppLocalizations.of(context)!.start,
                      style: AppStyles.medium20White,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Future<void> saveOnBoardingState() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('onBoarding', false);
  }
}
