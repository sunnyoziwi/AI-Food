import 'package:flutter/material.dart';

class TimeFilter extends StatelessWidget {
  const TimeFilter();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        FilterChip("90D", true),
        FilterChip("6M", false),
        FilterChip("1Y", false),
        FilterChip("ALL", false),
      ],
    );
  }
}

class FilterChip extends StatelessWidget {
  final String label;
  final bool selected;

  const FilterChip(this.label, this.selected);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.black : const Color(0xFFF1F3F8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
