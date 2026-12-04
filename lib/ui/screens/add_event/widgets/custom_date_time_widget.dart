import 'package:evently/core/app_utils.dart';
import 'package:flutter/material.dart';

class CustomDateTimeWidget extends StatelessWidget {
  const CustomDateTimeWidget({
    super.key,
    required this.icon,
    required this.eventDateOrTime,
    required this.chooseDateOrTime,
    required this.onPressed,
  });

  final IconData icon;
  final String eventDateOrTime;
  final String chooseDateOrTime;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    return Row(
      spacing: width * 0.02,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor, size: 24),
        Text(
          eventDateOrTime,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Spacer(),
        TextButton(
          onPressed: onPressed,
          child: Text(
            chooseDateOrTime,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              decoration: TextDecoration.underline,
              decorationThickness: 2,
              decorationColor: Theme.of(context).primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
