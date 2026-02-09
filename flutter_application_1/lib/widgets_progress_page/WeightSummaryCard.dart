import 'package:flutter/material.dart'; 

class WeightSummaryCard extends StatelessWidget {
  const WeightSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Current Weight",
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 4),
              Text(
                "67 kg",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            "Goal: 80 kg",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
