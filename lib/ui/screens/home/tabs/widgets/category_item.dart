import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/model/category_data.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.isSelected,
    required this.categoryData,
  });

  final bool isSelected;
  final CategoryData categoryData;

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppLanguageProvider languageProvider = Provider.of<AppLanguageProvider>(
      context,
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          width: 2,
          color: isSelected
              ? AppColors.transparentColor
              : Theme.of(context).dividerColor,
        ),
        color: isSelected
            ? Theme.of(context).primaryColor
            : Theme.of(context).highlightColor,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      child: Row(
        spacing: width * 0.02,
        children: [
          Icon(
            categoryData.icon,
            color: isSelected
                ? AppColors.whiteColor
                : Theme.of(context).primaryColor,
          ),
          Text(
            categoryData.getCategoryName(languageProvider.appLanguage),
            style: isSelected
                ? AppStyles.medium16White
                : Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}
