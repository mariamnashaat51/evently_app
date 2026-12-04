import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_styles.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingMessage,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBgColor,
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircularProgressIndicator(color: AppColors.mainDarkColor),
            Text(loadingMessage, style: AppStyles.semi14MainDarkColor),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String title = '',
    String? posActionName,
    VoidCallback? onPosAction,
    String? negActionName,
    VoidCallback? onNegAction,
  }) {
    List<Widget> actions = [];
    if (posActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            // if (onPosAction != null) {
            //   onPosAction.call();
            // }
            onPosAction?.call();
          },
          child: Text(posActionName, style: AppStyles.semi14MainDarkColor),
        ),
      );
    }
    if (negActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            // if (onNegAction != null) {
            //   onNegAction.call();
            // }
            onNegAction?.call();
          },
          child: Text(negActionName, style: AppStyles.semi14MainLightColor),
        ),
      );
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBgColor,
        title: Text(title, style: AppStyles.semi14MainDarkColor),
        content: Text(message, style: AppStyles.semi14MainDarkColor),
        actions: actions,
      ),
    );
  }
}
