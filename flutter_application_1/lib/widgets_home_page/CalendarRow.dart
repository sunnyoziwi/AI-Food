import 'package:flutter/material.dart';

class CalendarRow extends StatefulWidget {
  final DateTime today;
  final Function(DateTime startDate) onWeekChanged;
  final caloriesConsumed;
  final caloriesTarget;
  final reachedTarget;

  const CalendarRow({
    super.key,
    required this.today,
    required this.onWeekChanged,
    required this.caloriesConsumed,
    required this.caloriesTarget,
    required this.reachedTarget,
  });

  @override
  State<CalendarRow> createState() => CalendarRowState();
}

class CalendarRowState extends State<CalendarRow> {
  late final PageController pageController;
  late final DateTime currentWeekStart;
  late final int streak;
  late final DateTime maxFutureWeekStart = currentWeekStart.add(
    Duration(days: 7),
  );
  static const int initialPage = 1000;

  @override
  void initState() {
    super.initState();
    currentWeekStart = startOfWeek(widget.today);
    pageController = PageController(initialPage: initialPage);
  }

  DateTime startOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday % 7));
  }

  DateTime weekForPage(int page) {
    final diff = page - initialPage;
    return currentWeekStart.add(Duration(days: diff * 7));
  }

  bool isFutureWeek(DateTime weekStart) {
    return weekStart.isAfter(currentWeekStart);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: PageView.builder(
        controller: pageController,
        onPageChanged: (page) {
          final weekStart = weekForPage(page);

          if (isFutureWeek(weekStart)) {
            pageController.animateToPage(
              page - 1,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
            return;
          }

          widget.onWeekChanged(weekStart);
        },
        itemBuilder: (context, page) {
          final weekStart = weekForPage(page);

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (i) {
              final date = weekStart.add(Duration(days: i));
              final isToday = sameDay(date, widget.today);

              return Column(
                children: [
                  Text(
                    [
                      "Sun",
                      "Mon",
                      "Tue",
                      "Wed",
                      "Thu",
                      "Fri",
                      "Sat",
                    ][date.weekday % 7],
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isToday
                          ? const Color.fromARGB(0, 147, 170, 83)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isToday
                            ? (widget.reachedTarget ? Colors.green : Colors.red)
                            : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      "${date.day}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isToday ? Colors.black : Colors.grey,
                      ),
                    ),
                  ),
                ],
              );
            }),
          );
        },
      ),
    );
  }

  bool sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
