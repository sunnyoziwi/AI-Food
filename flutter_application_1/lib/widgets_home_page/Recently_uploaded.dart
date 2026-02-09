import 'package:flutter/material.dart';

class RecentlyUploaded extends StatelessWidget {
  const RecentlyUploaded({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recently uploaded",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F4FA),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: const [
              CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.restaurant),
              ),
              SizedBox(width: 12),
              Text("Tap + to add your first meal of the day"),
            ],
          ),
        ),
      ],
    );
  }
}
