import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets_progress_page/Header.dart';
import 'package:flutter_application_1/widgets_progress_page/StatsRow.dart'; 
import 'package:flutter_application_1/widgets_progress_page/WeightChartCard.dart';
import 'package:flutter_application_1/widgets_progress_page/WeightSummaryCard.dart';


class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: const [
              SizedBox(height: 8),
              Header(),
              SizedBox(height: 16),
              StatsRow(),
              SizedBox(height: 16),
              WeightChartCard(),
              SizedBox(height: 16),
              WeightSummaryCard(),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
