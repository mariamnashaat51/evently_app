import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_utils.dart' show ScreenUtils;
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/ui/screens/home/tabs/favorite/favorite_tab.dart';
import 'package:evently/ui/screens/home/tabs/home/home_tab.dart';
import 'package:evently/ui/screens/home/tabs/profile/profile_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabsList = [HomeTab(), FavoriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          _builtBottomNavigationBarItem(
            selectedIcon: Icon(Icons.home_rounded),
            unSelectedIcon: Icon(Icons.home_outlined),
            label: AppLocalizations.of(context)!.home,
            isSelected: selectedIndex == 0,
          ),
          _builtBottomNavigationBarItem(
            selectedIcon: Icon(Icons.favorite_outlined),
            unSelectedIcon: Icon(Icons.favorite_border_rounded),
            label: AppLocalizations.of(context)!.favorite,
            isSelected: selectedIndex == 1,
          ),
          _builtBottomNavigationBarItem(
            selectedIcon: Icon(Icons.person),
            unSelectedIcon: Icon(Icons.person_outline),
            label: AppLocalizations.of(context)!.profile,
            isSelected: selectedIndex == 2,
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: tabsList[selectedIndex],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: navigator to add event screen
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        shape: StadiumBorder(),
        child: Icon(Icons.add, color: AppColors.whiteColor, size: 26),
      ),
    );
  }

  BottomNavigationBarItem _builtBottomNavigationBarItem({
    required Widget selectedIcon,
    required Widget unSelectedIcon,
    required String label,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: isSelected ? selectedIcon : unSelectedIcon,
      label: label,
    );
  }
}
