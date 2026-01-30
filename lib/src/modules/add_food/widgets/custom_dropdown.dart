import 'package:flutter/material.dart';

// --- DATA MODEL ---
class FoodCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  FoodCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FoodCategory && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// --- THE REUSABLE COMPONENT ---
class CustomDropdown extends StatelessWidget {
  final List<FoodCategory> items;
  final FoodCategory? value;
  final ValueChanged<FoodCategory?> onChanged;
  final String hintText;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    this.hintText = "Select Cuisine",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<FoodCategory>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.orange),
          borderRadius: BorderRadius.circular(16),
          dropdownColor: Colors.white,
          
          // Hint widget
          hint: Row(
            children: [
              const Icon(Icons.restaurant_menu, color: Colors.grey),
              const SizedBox(width: 10),
              Text(hintText, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          
          // Dropdown Items
          items: items.map((FoodCategory food) {
            return DropdownMenuItem<FoodCategory>(
              value: food,
              child: _buildItemRow(food),
            );
          }).toList(),
          
          onChanged: onChanged,
        ),
      ),
    );
  }

  // Helper method to build the row inside the dropdown
  Widget _buildItemRow(FoodCategory food) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: food.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(food.icon, color: food.color, size: 22),
        ),
        const SizedBox(width: 15),
        Text(
          food.name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}