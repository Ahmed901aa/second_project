import 'package:flutter/material.dart';
import 'package:second_project/shared/app_theme.dart';

class TabItem extends StatelessWidget {
  const TabItem({super.key, required this.isSelected, required this.source});
  final bool isSelected;
  final String source;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 2, color: AppTheme.primary),
      ),
      child: Text(
        source,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: isSelected ? AppTheme.white : AppTheme.primary,
        ),
      ),
    );
  }
}
