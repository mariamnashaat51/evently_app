import 'package:evently/core/app_colors.dart';
import 'package:flutter/material.dart';

typedef OnChanged = void Function(String)?;
typedef OnValidator = String? Function(String?)?;

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.radius = 16,
    this.borderColor,
    this.filled,
    this.fillColor,
    this.hintText,
    this.labelText,
    this.hintStyle,
    this.labelStyle,
    this.style,
    this.controller,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType,
    this.obscuringCharacter,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
  });

  final double radius;
  final Color? borderColor;
  final bool? filled;
  final Color? fillColor;
  final String? hintText;
  final String? labelText;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final TextEditingController? controller;
  final OnChanged onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? obscuringCharacter;
  final OnValidator validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: style,
      enabled: true,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        enabledBorder: _builtInputDecoration(
          borderSideColor: Theme.of(context).dividerColor,
        ),
        focusedBorder: _builtInputDecoration(
          borderSideColor: Theme.of(context).dividerColor,
        ),
        errorBorder: _builtInputDecoration(borderSideColor: AppColors.redColor),
        focusedErrorBorder: _builtInputDecoration(
          borderSideColor: AppColors.redColor,
        ),
        filled: filled,
        fillColor: fillColor,
        hintText: hintText,
        hintStyle: hintStyle,
        labelText: labelText,
        labelStyle: labelStyle,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType ?? TextInputType.text,
      obscuringCharacter: obscuringCharacter ?? '.',
      validator: validator,
    );
  }

  OutlineInputBorder _builtInputDecoration({required Color borderSideColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(width: 2, color: borderColor ?? borderSideColor),
    );
  }
}
