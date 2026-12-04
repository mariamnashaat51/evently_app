import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  // TODO: data - function
  String appLanguage = 'en';

  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    }
    appLanguage = newLanguage;
    notifyListeners();
  }
}
