import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        backgroundColor: selected ? Colors.green.shade300 : Colors.grey.shade200,
        label: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black87)),
      ),
    );
  }
}
