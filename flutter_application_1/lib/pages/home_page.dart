import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets_home_page/Header.dart';
import 'package:flutter_application_1/widgets_home_page/CalendarRow.dart';
import 'package:flutter_application_1/widgets_home_page/CaloriesCard.dart';
import 'package:flutter_application_1/widgets_home_page/MacroCard.dart';
import 'package:flutter_application_1/widgets_home_page/Recently_uploaded.dart';
import 'package:flutter_application_1/api/req_api_home_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late DateTime today;
  bool showConsumed = false;

  late ConfettiController _confettiController;
  bool _hasPlayedConfetti = false; // 🔑 chặn bắn lại

  late Future<HomeData> homeDataFuture;

  @override
  void initState() {
    super.initState();
    today = DateTime.now();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );

    homeDataFuture = ApiHomePage().fetchHomeData(userId: 1).then((data) {
      if (data.reachedTarget && !_hasPlayedConfetti) {
        _confettiController.play();
        _hasPlayedConfetti = true;
      }
      if (!data.reachedTarget) {
        _hasPlayedConfetti = false;
      }

      return data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<HomeData>(
      future: homeDataFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final homeData = snapshot.data!;
        final int caloriesConsumed = homeData.caloriesConsumed;
        final int caloriesTarget = homeData.caloriesTarget;
        final bool reachedTarget = homeData.reachedTarget;

        return SafeArea(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListView(
                  children: [
                    const Header(),
                    const SizedBox(height: 16),
                    CalendarRow(
                      today: today,
                      onWeekChanged: (_) {},
                      caloriesConsumed: caloriesConsumed,
                      caloriesTarget: caloriesTarget,
                      reachedTarget: reachedTarget,
                    ),
                    const SizedBox(height: 16),
                    CaloriesCard(
                      caloriesconsumed: caloriesConsumed,
                      caloriestarget: caloriesTarget,
                      showConsumed: showConsumed,
                      reachedTarget: reachedTarget,
                      onTap: () {
                        setState(() {
                          showConsumed = !showConsumed;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const MacroCard(),
                    const SizedBox(height: 16),
                    const RecentlyUploaded(),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
              ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                emissionFrequency: 0.05,
                numberOfParticles: 30,
                gravity: 0.3,
              ),
            ],
          ),
        );
      },
    );
  }
}
