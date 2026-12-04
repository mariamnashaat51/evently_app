import 'package:evently/core/app_utils.dart';
import 'package:evently/providers/home_tab_provider.dart';
import 'package:evently/ui/screens/home/tabs/home/screen_sections/events_section.dart';
import 'package:evently/ui/screens/home/tabs/home/screen_sections/welcome_back_section.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screen_sections/list_view_section.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    return ChangeNotifierProvider(
      create: (context) => HomeTabProvider(),
      builder: (context, child) {
        return Column(
          spacing: height * 0.02,
          children: [WelcomeBackSection(), EventsSection(), ListViewSection()],
        );
      },
    );
  }
}
