import 'package:flutter/material.dart';

class MacroCard extends StatelessWidget {
  const MacroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            "Macronutrients",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE7B3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("👑 Premium"),
          ),
        ],
      ),
    );
  }
}
