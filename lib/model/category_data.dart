import 'package:evently/core/app_assets.dart';
import 'package:flutter/material.dart';

class CategoryData {
  int id;
  String nameEn;
  String nameAr;
  String imageDark;
  String imageLight;
  IconData icon;

  CategoryData({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.imageDark,
    required this.imageLight,
    required this.icon,
  });

  /// ALL - Sport - Birthday - Meeting - BookClub - Exhibition
  static List<CategoryData> getAllCategories() {
    return [
      CategoryData(
        id: 0,
        nameEn: 'All',
        nameAr: 'الكل',
        imageDark: '',
        imageLight: '',
        icon: Icons.grid_view_outlined,
      ),
      CategoryData(
        id: 1,
        nameEn: 'Birthday',
        nameAr: 'عيد ميلاد',
        imageDark: AppAssets.darkBirthDay,
        imageLight: AppAssets.lightBirthDay,
        icon: Icons.cake_outlined,
      ),
      CategoryData(
        id: 2,
        nameEn: 'Sport',
        nameAr: 'رياضة',
        imageDark: AppAssets.darkSport,
        imageLight: AppAssets.lightSport,
        icon: Icons.directions_bike_outlined,
      ),
      CategoryData(
        id: 3,
        nameEn: 'Book Club',
        nameAr: 'نادي الكتاب',
        imageDark: AppAssets.darkBookClub,
        imageLight: AppAssets.lightBookClub,
        icon: Icons.menu_book_outlined,
      ),
      CategoryData(
        id: 4,
        nameEn: 'Meeting',
        nameAr: 'اجتماع',
        imageDark: AppAssets.darkMeeting,
        imageLight: AppAssets.lightMeeting,
        icon: Icons.laptop_mac_outlined,
      ),
      CategoryData(
        id: 5,
        nameEn: 'Exhibition',
        nameAr: 'المعارض',
        imageDark: AppAssets.darkExhibitions,
        imageLight: AppAssets.lightExhibitions,
        icon: Icons.book_outlined,
      ),
    ];
  }

  /// Sport - Birthday - Meeting - BookClub - Exhibition
  static List<CategoryData> getCategories() => getAllCategories().sublist(1);

  String getCategoryName(String languageCode) =>
      languageCode == 'ar' ? nameAr : nameEn;

  String getCategoryImage(bool isDark) => isDark ? imageDark : imageLight;
}
