import 'package:evently/core/app_assets.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/ui/screens/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import 'widget/reusable_widget.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    double height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    UserProvider userProvider = Provider.of<UserProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.08),
      child: Column(
        spacing: height * 0.02,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(AppAssets.routeImage),
          ),
          Text(
            userProvider.currentUser!.name,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          Text(
            userProvider.currentUser!.email,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: height * 0.04),
          ReusableWidget(
            data: AppLocalizations.of(context)!.dark_mode,
            icon: Switch(
              value: themeProvider.isDark,
              onChanged: (value) {
                themeProvider.changeTheme(
                  value ? ThemeMode.dark : ThemeMode.light,
                );
              },
              activeTrackColor: Theme.of(context).primaryColor,
              activeThumbColor: AppColors.whiteColor,
            ),
          ),
          ReusableWidget(
            data: AppLocalizations.of(context)!.language,
            icon: IconButton(
              onPressed: () {
                showLanguageBottomSheet();
              },
              icon: Icon(Icons.arrow_forward_ios),
              iconSize: 26,
              color: Theme.of(context).primaryColor,
            ),
          ),
          ReusableWidget(
            data: AppLocalizations.of(context)!.logout,
            icon: IconButton(
              onPressed: () async {
                // TODO: logout
                GoogleSignIn googleSignIn = GoogleSignIn.instance;
                googleSignIn.disconnect();

                await FirebaseAuth.instance.signOut();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.loginRouteName,
                  (route) => false,
                );
              },
              icon: Icon(Icons.logout_rounded),
              iconSize: 26,
              color: AppColors.redColor,
            ),
          ),
        ],
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }
}
