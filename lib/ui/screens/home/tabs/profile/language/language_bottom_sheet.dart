import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    double height = context.height;
    double width = context.width;
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: height * 0.04,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () async {
              await languageProvider.changeLanguage('en');
            },
            child: languageProvider.appLanguage == 'en'
                ? _builtSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.english,
                  )
                : _builtUnSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.english,
                  ),
          ),
          /* GestureDetector(
            onTap: () {
              languageProvider.changeLanguage('en');
            },
            child: languageProvider.appLanguage == 'en'
                ? _builtSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.english,
                  )
                : _builtUnSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.english,
                  ),
          ),*/

          // GestureDetector(
          //   onTap: () {
          //     languageProvider.changeLanguage('ar');
          //   },
          //   child: languageProvider.appLanguage == 'ar'
          //       ? _builtSelectedLanguageItem(
          //           language: AppLocalizations.of(context)!.arabic,
          //         )
          //       : _builtUnSelectedLanguageItem(
          //           language: AppLocalizations.of(context)!.arabic,
          //         ),
          // ),
          GestureDetector(
            onTap: () async {
              await languageProvider.changeLanguage('ar');
            },
            child: languageProvider.appLanguage == 'ar'
                ? _builtSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.arabic,
                  )
                : _builtUnSelectedLanguageItem(
                    language: AppLocalizations.of(context)!.arabic,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _builtSelectedLanguageItem({required String language}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language, style: AppStyles.semi14MainLightColor),
        Icon(Icons.check, size: 30, color: AppColors.mainLightColor),
      ],
    );
  }

  Widget _builtUnSelectedLanguageItem({required String language}) {
    return Text(language, style: AppStyles.semi14MainLightColor);
  }
}
