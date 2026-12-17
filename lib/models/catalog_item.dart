import 'package:flutter/material.dart';

/// One entry in the catalog.
class CatalogItem {
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;
  final String category;

  const CatalogItem({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
    required this.category,
  });
}

const List<CatalogItem> sampleItems = <CatalogItem>[
  CatalogItem(
    title: 'Espresso',
    subtitle: 'Strong and small',
    price: 8.0,
    icon: Icons.coffee,
    category: 'Hot Drinks',
  ),
  CatalogItem(
    title: 'Latte',
    subtitle: 'Milky coffee',
    price: 12.0,
    icon: Icons.local_cafe,
    category: 'Hot Drinks',
  ),
  CatalogItem(
    title: 'Karak Tea',
    subtitle: 'Spiced milk tea',
    price: 5.0,
    icon: Icons.emoji_food_beverage,
    category: 'Hot Drinks',
  ),
  CatalogItem(
    title: 'Chicken Sandwich',
    subtitle: 'Grilled, with salad',
    price: 18.0,
    icon: Icons.lunch_dining,
    category: 'Meals',
  ),
  CatalogItem(
    title: 'Croissant',
    subtitle: 'Fresh and buttery',
    price: 9.0,
    icon: Icons.bakery_dining,
    category: 'Bakery',
  ),
  CatalogItem(
    title: 'Chocolate Cake',
    subtitle: 'One slice',
    price: 14.0,
    icon: Icons.cake,
    category: 'Desserts',
  ),
  CatalogItem(
    title: 'Ice Cream',
    subtitle: 'Two scoops',
    price: 10.0,
    icon: Icons.icecream,
    category: 'Desserts',
  ),
  CatalogItem(
    title: 'Noodle Bowl',
    subtitle: 'Hot and spicy',
    price: 22.0,
    icon: Icons.ramen_dining,
    category: 'Meals',
  ),
  CatalogItem(
    title: 'Pizza Slice',
    subtitle: 'Margherita',
    price: 11.0,
    icon: Icons.local_pizza,
    category: 'Meals',
  ),
  CatalogItem(
    title: 'Fish Plate',
    subtitle: 'With rice',
    price: 28.0,
    icon: Icons.set_meal,
    category: 'Meals',
  ),
  CatalogItem(
    title: 'Iced Matcha',
    subtitle: 'Chilled green tea latte',
    price: 16.0,
    icon: Icons.local_drink,
    category: 'Cold Drinks',
  ),
  CatalogItem(
    title: 'Fresh Juice',
    subtitle: 'Cold-pressed orange',
    price: 13.0,
    icon: Icons.local_bar,
    category: 'Cold Drinks',
  ),
];