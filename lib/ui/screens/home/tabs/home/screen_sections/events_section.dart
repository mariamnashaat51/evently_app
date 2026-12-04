import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/model/category_data.dart';
import 'package:evently/providers/home_tab_provider.dart';
import 'package:evently/ui/screens/home/tabs/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventsSection extends StatelessWidget {
  EventsSection({super.key});

  final List<CategoryData> categoriesList = CategoryData.getAllCategories();

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    HomeTabProvider homeTabProvider = Provider.of<HomeTabProvider>(context);

    return DefaultTabController(
      length: categoriesList.length,
      child: TabBar(
        onTap: homeTabProvider.changeTabIndex,
        isScrollable: true,
        labelPadding: EdgeInsets.symmetric(
          horizontal: width * 0.01,
          vertical: height * 0.01,
        ),
        tabAlignment: TabAlignment.start,
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        tabs: categoriesList.map((category) {
          return CategoryItem(
            isSelected:
                homeTabProvider.tabIndex == categoriesList.indexOf(category),
            categoryData: category,
          );
        }).toList(),
      ),
    );
  }
}
