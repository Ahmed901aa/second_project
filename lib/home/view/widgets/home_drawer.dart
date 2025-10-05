import 'package:flutter/material.dart';
import 'package:second_project/shared/app_theme.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.onItemSelect});

  final void Function(DrawerItem) onItemSelect;

  @override
  Widget build(BuildContext context) {
    final screensize = MediaQuery.of(context).size;
    final TextTitleLarge = Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontSize: 24);
    return SizedBox(
      width: screensize.width * 0.6,
      child: Column(
        children: [
          Container(
            height: screensize.height * 0.2,
            width: double.infinity,
            alignment: Alignment.center,
            color: AppTheme.primary,
            child: Text('News App', style: TextTitleLarge),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsetsDirectional.only(start: 12, top: 12),
              color: AppTheme.white,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      onItemSelect(DrawerItem.categories);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.menu),
                        SizedBox(width: 12),
                        Text(
                          'Category',
                          style: TextTitleLarge?.copyWith(
                            color: AppTheme.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      onItemSelect(DrawerItem.settings);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.settings),
                        SizedBox(width: 12),
                        Text(
                          'Settings',
                          style: TextTitleLarge?.copyWith(
                            color: AppTheme.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum DrawerItem { categories, settings }
