import 'package:flutter/material.dart';

class CaloriesCard extends StatelessWidget {
  final int caloriesconsumed;
  final int caloriestarget;
  final bool showConsumed;
  final VoidCallback onTap;
  final bool reachedTarget;

  const CaloriesCard({
    super.key,
    required this.caloriesconsumed,
    required this.caloriestarget,
    required this.showConsumed,
    required this.onTap,
    required this.reachedTarget,
  });

  int get caloriesleft => caloriestarget - caloriesconsumed;

  @override
  Widget build(BuildContext context) {
    final bool reachedTarget = caloriesconsumed >= caloriestarget;
    final double progress = (caloriesconsumed / caloriestarget).clamp(0.0, 1.0);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 201, 180, 180),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // LEFT TEXT
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.2),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    showConsumed
                        ? '$caloriesconsumed / $caloriestarget'
                        : caloriesleft.toString(),
                    key: ValueKey<bool>(showConsumed),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    showConsumed ? 'Calories eaten' : 'Calories left',
                    key: ValueKey<bool>(showConsumed),
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),

            // RIGHT CIRCLE
            SizedBox(
              width: 100,
              height: 100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 12,
                    constraints: BoxConstraints(minWidth: 100, minHeight: 100),
                    backgroundColor: const Color(0xFFEAEAEA),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      reachedTarget ? Colors.green : Colors.orange,
                    ),
                  ),
                  const Icon(
                    Icons.local_fire_department,
                    color: Colors.orange,
                    size: 40,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
