import 'package:flutter/material.dart';

class ReusableWidget extends StatelessWidget {
  const ReusableWidget({super.key, required this.data, required this.icon});

  final String data;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).highlightColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor, width: 2),
      ),
      child: ListTile(
        title: Text(data, style: Theme.of(context).textTheme.headlineMedium),
        trailing: icon,
      ),
    );
  }
}
