import 'package:flutter/material.dart';

class CategoryItem {
  final String name;
  final IconData icon;

  const CategoryItem({required this.name, required this.icon});
}

class CategoryInfo {
  static const List<CategoryItem> categories = [
    CategoryItem(name: 'طعام', icon: Icons.restaurant),
    CategoryItem(name: 'مواصلات', icon: Icons.directions_car),
    CategoryItem(name: 'تسوق', icon: Icons.shopping_cart),
    CategoryItem(name: 'فواتير', icon: Icons.receipt),
    CategoryItem(name: 'ترفيه', icon: Icons.movie),
    CategoryItem(name: 'عام', icon: Icons.category),
  ];

  static List<String> get allCategoryNames =>
      categories.map((c) => c.name).toList();

  static IconData getIcon(String categoryName) {
    final item = categories.firstWhere(
      (c) => c.name == categoryName,
      orElse: () => const CategoryItem(name: 'عام', icon: Icons.category),
    );
    return item.icon;
  }
}
