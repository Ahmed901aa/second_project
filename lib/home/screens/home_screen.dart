import 'package:flutter/material.dart';
import 'package:second_project/shared/app_theme.dart';
import 'package:second_project/category/view/widgets/category_details.dart';
import 'package:second_project/category/view/widgets/category_grid.dart';
import 'package:second_project/category/data/models/category_model.dart';
import 'package:second_project/home/view/widgets/home_drawer.dart';
import 'package:second_project/settings/view/widgets/settings_tab.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  static const String routeName = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DrawerItem selectedDrawerItem = DrawerItem.categories;
  CategoryModel? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        image: DecorationImage(
          image: AssetImage('assets/images/pattern.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        drawer: HomeDrawer(onItemSelect: onDrawerItemslected),
        appBar: AppBar(title: Text('News App')),
        body: selectedCategory != null
            ? CategoryDetails(categoryId: selectedCategory!.id)
            : (selectedDrawerItem == DrawerItem.categories
                  ? CategoryGrid(onCategorySelected: onCategorySelected)
                  : SettingsTab()),
      ),
    );
  }

  void onDrawerItemslected(drawerSlected) {
    selectedDrawerItem = drawerSlected;
    selectedCategory = null;
    setState(() {});
    Navigator.of(context).pop();
  }

  void onCategorySelected(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }
}
