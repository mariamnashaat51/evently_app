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
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var formKey = GlobalKey<FormState>();
  var nameController = TextEditingController(text: 'Mariam');
  var emailController = TextEditingController(text: 'nmariam194@gmail.com');
  var passwordController = TextEditingController(text: '123456');
  var confirmPasswordController = TextEditingController(text: '123456');
  bool showPassword = true;
  bool showConfirmPassword = true;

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
                    AppLocalizations.of(context)!.sign_up,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.name,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.person_outline,
                      color: AppColors.lightGreyColor,
                      size: 24,
                    ),
                    keyboardType: TextInputType.text,
                    controller: nameController,
                    validator: (nameText) {
                      // TODO: validation
                      if (nameText == null || nameText.trim().isEmpty) {
                        return 'Please enter your Name.'; // Invalid
                      }
                      return null; // Valid
                    },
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
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.re_password,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_sharp,
                      color: AppColors.lightGreyColor,
                      size: 24,
                    ),

                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          showConfirmPassword = !showConfirmPassword;
                        });
                      },
                      icon: Icon(
                        showConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.lightGreyColor,
                        size: 24,
                      ),
                    ),

                    obscureText: showConfirmPassword,
                    keyboardType: TextInputType.visiblePassword,
                    controller: confirmPasswordController,

                    validator: (confirmPassword) {
                      if (confirmPassword == null ||
                          confirmPassword.trim().isEmpty) {
                        return 'Please enter Confirm Password.'; // Invalid
                      }
                      if (confirmPassword != passwordController.text) {
                        return "Confirm Password doesn't match Password.";
                      }
                      return null; // Valid
                    },
                  ),
                  SizedBox(height: height * 0.012),
                  // sign up
                  CustomElevatedButton(
                    onPressed: () {
                      register();
                    },
                    radius: 16,
                    verticalPadding: height * 0.01,
                    child: Text(
                      AppLocalizations.of(context)!.sign_up,
                      style: AppStyles.medium20White,
                    ),
                  ),
                  SizedBox(height: height * 0.012),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.already_have_account,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          //todo: navigate to login screen
                          Navigator.of(context)
                              .pushNamed(AppRoutes.loginRouteName);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.login,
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
                          AppLocalizations.of(context)!.sign_up_with_google,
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

  void register() async {
    if (formKey.currentState?.validate() == true) {
      // TODO: register
      try {
        // TODO: show loading
        DialogUtils.showLoading(context: context, loadingMessage: 'Waiting...');
        // TODO: create user in firebase Auth
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
        // TODO: save user in firestore
        MyUser myUser = MyUser(
          id: credential.user?.uid ?? '',
          name: nameController.text,
          email: emailController.text,
        );
        // TODO: save user in provider
        UserProvider userProvider = Provider.of<UserProvider>(
          context,
          listen: false,
        );
        userProvider.updateUser(myUser);
        await FirebaseUtils.addUserInFireStore(myUser);
        // TODO: hide loading
        DialogUtils.hideLoading(context: context);
        // TODO: show message
        DialogUtils.showMessage(
          context: context,
          message: 'Register Successfully.',
          title: 'Success',
          posActionName: 'OK',
          onPosAction: () {
            Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
          },
        );
        print('id: ${credential.user?.uid}');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          // TODO: hide loading
          DialogUtils.hideLoading(context: context);
          // TODO: show message
          DialogUtils.showMessage(
            context: context,
            message: 'The password provided is too weak.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'email-already-in-use') {
          // TODO: hide loading
          DialogUtils.hideLoading(context: context);
          // TODO: show message
          DialogUtils.showMessage(
            context: context,
            message: 'The account already exists for that email.',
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
}
