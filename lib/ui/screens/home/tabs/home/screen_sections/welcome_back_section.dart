import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WelcomeBackSection extends StatelessWidget {
  const WelcomeBackSection({super.key});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );
    UserProvider userProvider = Provider.of<UserProvider>(context);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppLocalizations.of(context)!.welcome_back} ⚙️',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                userProvider.currentUser!.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            themeProvider.changeTheme(
              themeProvider.isDark ? ThemeMode.light : ThemeMode.dark,
            );
          },
          icon: Icon(
            themeProvider.isDark
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined,
            size: 24,
            color: Theme.of(context).primaryColor,
          ),
        ),
        InkWell(
          onTap: () async {
            final newLanguage = languageProvider.appLanguage == 'en'
                ? 'ar'
                : 'en';

            await languageProvider.changeLanguage(newLanguage);
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.008,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).primaryColor,
            ),
            child: Text(
              languageProvider.appLanguage == 'en'
                  ? AppLocalizations.of(context)!.en
                  : AppLocalizations.of(context)!.ar,
              style: AppStyles.semi14White,
            ),
          ),
        ),
      ],
    );
  }
}
