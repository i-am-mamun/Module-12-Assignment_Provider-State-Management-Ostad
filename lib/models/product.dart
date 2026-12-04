import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final String category;
  final IconData icon;
  final Color color;

  static const List<Product> catalog = [
    Product(
      id: 'avocado',
      name: 'Avocado',
      description: 'Ripe & creamy',
      price: 180,
      category: 'Produce',
      icon: Icons.eco_rounded,
      color: Color(0xFFE7F2DE),
    ),
    Product(
      id: 'strawberry',
      name: 'Strawberries',
      description: 'Sweet, 250g',
      price: 320,
      category: 'Produce',
      icon: Icons.local_florist_rounded,
      color: Color(0xFFFFE9E5),
    ),
    Product(
      id: 'milk',
      name: 'Fresh Milk',
      description: 'Farm fresh, 1L',
      price: 95,
      category: 'Dairy',
      icon: Icons.water_drop_rounded,
      color: Color(0xFFE5F0FA),
    ),
    Product(
      id: 'cheese',
      name: 'Cheddar Cheese',
      description: 'Aged for flavour',
      price: 450,
      category: 'Dairy',
      icon: Icons.breakfast_dining_rounded,
      color: Color(0xFFFFF1D6),
    ),
    Product(
      id: 'bread',
      name: 'Sourdough Bread',
      description: 'Freshly baked',
      price: 220,
      category: 'Bakery',
      icon: Icons.bakery_dining_rounded,
      color: Color(0xFFF7E9D7),
    ),
    Product(
      id: 'croissant',
      name: 'Butter Croissant',
      description: 'Flaky & buttery',
      price: 130,
      category: 'Bakery',
      icon: Icons.bakery_dining_rounded,
      color: Color(0xFFFFEFD9),
    ),
    Product(
      id: 'coffee',
      name: 'Ground Coffee',
      description: 'Rich roast, 250g',
      price: 680,
      category: 'Pantry',
      icon: Icons.coffee_rounded,
      color: Color(0xFFEDE5DF),
    ),
    Product(
      id: 'honey',
      name: 'Wildflower Honey',
      description: 'Pure & golden, 500g',
      price: 520,
      category: 'Pantry',
      icon: Icons.emoji_food_beverage_rounded,
      color: Color(0xFFFFF1C9),
    ),
  ];
}
