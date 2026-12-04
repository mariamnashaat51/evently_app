import 'package:evently/core/app_assets.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/ui/common/widget/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: EdgeInsetsDirectional.only(
            start: width * 0.04,
            top: height * 0.01,
            bottom: height * 0.01,
          ),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).highlightColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              side: BorderSide(color: Theme.of(context).dividerColor, width: 2),
            ),
            icon: Icon(
              Icons.arrow_back_ios_outlined,
              size: 24,
              color: themeProvider.isDark
                  ? AppColors.whiteColor
                  : AppColors.mainLightColor,
            ),
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.forget_password,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Column(
            spacing: height * 0.04,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                themeProvider.isDark
                    ? AppAssets.darkForgetPassword
                    : AppAssets.lightForgetPassword,
              ),
              CustomElevatedButton(
                onPressed: () {},
                radius: 16,
                verticalPadding: height * 0.01,
                child: Text(
                  AppLocalizations.of(context)!.reset_password,
                  style: AppStyles.medium20White,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
