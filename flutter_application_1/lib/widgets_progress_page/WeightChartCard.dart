import 'package:flutter/material.dart';
import 'TimeFilter.dart';

class WeightChartCard extends StatelessWidget {
  const WeightChartCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Weight Progress",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                "Chart Placeholder",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const TimeFilter(),
        ],
      ),
    );
  }
}
