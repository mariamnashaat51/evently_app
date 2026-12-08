import 'package:evently/core/app_assets.dart';
import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/my_user.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/ui/common/widget/custom_elevated_button.dart';
import 'package:evently/ui/common/widget/custom_text_field.dart';
import 'package:evently/ui/common/widget/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  bool showPassword = true;

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                spacing: height * 0.022,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    themeProvider.isDark
                        ? AppAssets.darkLogo
                        : AppAssets.lightLogo,
                  ),
                  Text(
                    AppLocalizations.of(context)!.login_to_your_account,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.email,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppColors.lightGreyColor,
                      size: 24,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    validator: (emailText) {
                      // TODO: validation
                      if (emailText == null || emailText.trim().isEmpty) {
                        return 'Please enter your email.'; // Invalid
                      }
                      final bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      ).hasMatch(emailText); // emailController.text
                      if (!emailValid) {
                        return 'Please enter valid email.';
                      }
                      return null; // Valid
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.password,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_sharp,
                      color: AppColors.lightGreyColor,
                      size: 24,
                    ),

                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          showPassword = !showPassword;
                        });
                      },
                      icon: Icon(
                        showPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.lightGreyColor,
                        size: 24,
                      ),
                    ),

                    obscureText: showPassword,
                    keyboardType: TextInputType.visiblePassword,
                    controller: passwordController,

                    validator: (passwordText) {
                      // TODO: validation
                      if (passwordText == null || passwordText.trim().isEmpty) {
                        return 'Please enter Password.'; // Invalid
                      }
                      if (passwordText.length < 6) {
                        return 'Password should be at least 6 chars.';
                      }
                      return null; // Valid
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          //todo: navigate to forget password screen
                          Navigator.of(context)
                              .pushNamed(AppRoutes.forgetPasswordRouteName);
                        },
                        child: Text(
                          '${AppLocalizations.of(context)!.forget_password} ?',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Theme.of(context).primaryColor,
                              ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.012),
                  // login
                  CustomElevatedButton(
                    onPressed: () {
                      login();
                    },
                    radius: 16,
                    verticalPadding: height * 0.01,
                    child: Text(
                      AppLocalizations.of(context)!.login,
                      style: AppStyles.medium20White,
                    ),
                  ),
                  SizedBox(height: height * 0.012),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.do_not_have_an_account,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          //todo: navigate to register screen
                          //todo: pushReplacementNamed
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.registerRouteName);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.sign_up,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Theme.of(context).primaryColor,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.02,
                          endIndent: width * 0.04,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.or,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.04,
                          endIndent: width * 0.02,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.012),
                  CustomElevatedButton(
                    onPressed: () {
                      // TODO: login with Google
                      signInWithGoogle();
                    },
                    radius: 16,
                    backgroundColor: Theme.of(context).highlightColor,
                    borderSideColor: Theme.of(context).dividerColor,
                    verticalPadding: height * 0.02,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: width * 0.04,
                      children: [
                        Image.asset(AppAssets.googleIcon),
                        Text(
                          AppLocalizations.of(context)!.login_with_google,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login() async {
    if (formKey.currentState?.validate() == true) {
      // TODO: login
      try {
        // TODO: show loading
        DialogUtils.showLoading(context: context, loadingMessage: 'Loading...');
        // TODO: sign in firebase Auth
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
        // TODO: read user from firestore
        var user = await FirebaseUtils.getUserFromFireStore(
          credential.user?.uid ?? '',
        );
        if (user == null) {
          return;
        }
        // TODO: save user in provider
        UserProvider userProvider = Provider.of<UserProvider>(
          context,
          listen: false,
        );
        userProvider.updateUser(user);
        // TODO: hide loading
        DialogUtils.hideLoading(context: context);
        // TODO: show message
        DialogUtils.showMessage(
          context: context,
          message: 'Login Successfully.',
          title: 'Success',
          posActionName: 'OK',
          onPosAction: () {
            Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
          },
        );
        print('id: ${credential.user?.uid}');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          // TODO: hide loading
          DialogUtils.hideLoading(context: context);
          // TODO: show message
          DialogUtils.showMessage(
            context: context,
            message: 'The email or password is incorrect.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'network-request-failed') {
          // TODO: hide loading
          DialogUtils.hideLoading(context: context);
          // TODO: show message
          DialogUtils.showMessage(
            context: context,
            message: 'No Internet connection.',
            title: 'Error',
            posActionName: 'OK',
          );
        }
      } catch (e) {
        // TODO: hide loading
        DialogUtils.hideLoading(context: context);
        // TODO: show message
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionName: 'OK',
        );
      }
    }
  }


  Future<void> signInWithGoogle() async {
    try {
      // 1. Google Sign In
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      // 2. Get Google Authentication
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // 3. Create Firebase Credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // 4. Sign in with Firebase
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final firebaseUser = userCredential.user;

      if (firebaseUser == null || !mounted) return;

      // 5. Check if user exists in Firestore
      MyUser? myUser = await FirebaseUtils.getUserFromFireStore(
        firebaseUser.uid,
      );

      // 6. If user doesn't exist, create a new document
      if (myUser == null) {
        myUser = MyUser(
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? 'User',
          email: firebaseUser.email ?? '',
        );

        await FirebaseUtils.addUserInFireStore(myUser);
      }

      if (!mounted) return;

      // 7. Update UserProvider
      final userProvider = Provider.of<UserProvider>(context, listen: false);

      userProvider.updateUser(myUser);

      // 8. Navigate to Home
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.homeRouteName, (route) => false);

    } catch (e) {
      debugPrint('Google Sign In Error: $e');

      if (!mounted) return;

      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Login Error',
        posActionName: 'OK',
      );
    }
  }
}
