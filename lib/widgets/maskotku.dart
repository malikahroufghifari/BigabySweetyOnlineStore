import 'package:flutter/material.dart';

class MascotSection extends StatelessWidget {
  final VoidCallback onMenuPressed;
  const MascotSection({super.key, required this.onMenuPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          // placeholder mascot
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Icon(Icons.emoji_food_beverage, size: 56, color: Colors.white)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Halo dari Bigaby!', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                const Text('Kami punya kue kering lezat. Klik Menu untuk mulai belanja!'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: onMenuPressed,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade800),
                  child: const Text('Menu'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
