import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets_group_page/FoodCard.dart';
import 'package:flutter_application_1/widgets_group_page/Button.dart';

class GroupPage extends StatelessWidget {
  const GroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: 6,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (_, index) {
                  return FoodCard(
                    name: [
                      'William Davis',
                      'Joseph Martinez',
                      'James Rodriguez',
                      'Emily Brown',
                      'Anna Lee',
                      'Michael Chen',
                    ][index],
                    calories: [291, 180, 252, 190, 210, 165][index],
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Weight gain is easier together 🤝',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Join a group and see what your friends are eating.',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            PrimaryButton(text: 'Create New Group'),
            const SizedBox(height: 12),
            SecondaryButton(text: 'Join Existing Group'),
          ],
        ),
      ),
    );
  }
}
