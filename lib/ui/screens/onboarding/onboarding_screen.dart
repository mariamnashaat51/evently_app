import 'package:evently/core/app_assets.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/ui/common/widget/custom_elevated_button.dart';
import 'package:evently/ui/screens/onboarding/let_start_screen.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final GlobalKey<IntroductionScreenState> introKey =
      GlobalKey<IntroductionScreenState>();

  int currentIndex = 0;

  void finishOnBoarding() {
    Navigator.pushReplacementNamed(context, AppRoutes.loginRouteName);
  }

  @override
  Widget build(BuildContext context) {
    double height = context.height;
    double width = context.width;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    bool isDark = themeProvider.isDark;

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Header
      globalHeader: SafeArea(
        bottom: false,
        child: SizedBox(
          height: height * 0.07,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Logo
              Image.asset(
                isDark ? AppAssets.darkLogo : AppAssets.lightLogo,
                height: 35,
              ),

              // Back Button
              if (currentIndex > 0)
                Positioned(
                  left: width * 0.04,
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Material(
                      color: Theme.of(context).highlightColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Theme.of(context).dividerColor),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          introKey.currentState?.previous();
                        },
                        child: Center(
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // Skip Button
              if (currentIndex < 2)
                Positioned(
                  right: width * 0.04,
                  child: SizedBox(
                    height: 32,
                    child: OutlinedButton(
                      onPressed: finishOnBoarding,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Theme.of(context).highlightColor,
                        foregroundColor: Theme.of(context).primaryColor,
                        side: BorderSide(color: Theme.of(context).dividerColor),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Skip',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),

      // Page Change
      onChange: (index) {
        setState(() {
          currentIndex = index;
        });
      },

      // Pages
      pages: [
        _buildPage(
          image: isDark
              ? AppAssets.onboardingDark2
              : AppAssets.onboardingLight2,
          title: 'Find Events That Inspire You',
          description: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
          isDark: isDark,
        ),

        _buildPage(
          image: isDark
              ? AppAssets.onboardingDark3
              : AppAssets.onboardingLight3,
          title: 'Effortless Event Planning',
          description: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
          isDark: isDark,
        ),

        _buildPage(
          image: isDark
              ? AppAssets.onboardingDark4
              : AppAssets.onboardingLight4,
          title: 'Connect with Friends & Share Moments',
          description: "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
          isDark: isDark,
        ),
      ],

      // Dots
      dotsDecorator: DotsDecorator(
        size: const Size(8, 8),
        color: isDark ? AppColors.whiteColor : AppColors.lightGreyColor,
        activeSize: const Size(20, 8),
        activeColor: Theme.of(context).primaryColor,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(36),
        ),
      ),

      // Footer Button
      globalFooter: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.014,
        ),
        child: SizedBox(
          width: double.infinity,
          child: CustomElevatedButton(
            onPressed: () {
              if (currentIndex < 2) {
                introKey.currentState?.next();
              } else {
                LetStartScreen.saveOnBoardingState();
                Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.loginRouteName,
                );
              }
            },
            verticalPadding: height * 0.01,
            child: Text(
              currentIndex == 2 ? 'Get started' : 'Next',
              style: AppStyles.medium20White,
            ),
          ),
        ),
      ),

      // Hide Default Buttons
      showNextButton: false,
      showDoneButton: false,
      showBackButton: false,
      showSkipButton: false,
    );
  }

  // Build Page
  PageViewModel _buildPage({
    required String image,
    required String title,
    required String description,
    required bool isDark,
  }) {
    return PageViewModel(
      title: '',
      bodyWidget: Column(
        spacing: context.height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: context.height * 0.48,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
          ),

          Text(
            title,
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.headlineLarge,
          ),

          Text(
            description,
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

}
