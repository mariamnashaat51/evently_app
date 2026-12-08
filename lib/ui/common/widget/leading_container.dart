import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LeadingContainer extends StatelessWidget {
  const LeadingContainer({super.key});

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;

    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    return Container(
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
    );
  }
}
