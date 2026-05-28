import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  final Function(String) onCategorySelected;
  
  const CategoryList({required this.onCategorySelected, super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'title': 'All', 'icon': Icons.dashboard, 'color': Colors.purple},
      {'title': 'Women', 'icon': Icons.female, 'color': Colors.pink},
      {'title': 'Men', 'icon': Icons.male, 'color': Colors.blue},
      {'title': 'Accessories', 'icon': Icons.watch, 'color': Colors.orange},
      {'title': 'Footwear', 'icon': Icons.shopping_bag, 'color': Colors.green},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () => onCategorySelected(category['title'] as String),
            child: Container(
              width: 80,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: (category['color'] as Color).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(category['icon'] as IconData, size: 28, color: category['color'] as Color),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category['title'] as String,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}