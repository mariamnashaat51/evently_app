import 'package:shared_preferences/shared_preferences.dart';

// TODO: key
class SharedPrefsKeys {
  static const String key = 'theme_mode';
}

// TODO: save data - write data
void saveTheme(bool themeMode) async {
  var prefs = await SharedPreferences.getInstance();

  prefs.setBool(SharedPrefsKeys.key, themeMode);
}

// TODO: get data - read data
Future<bool> getTheme() async {
  var prefs = await SharedPreferences.getInstance();

  return prefs.getBool(SharedPrefsKeys.key) ?? false;
}
