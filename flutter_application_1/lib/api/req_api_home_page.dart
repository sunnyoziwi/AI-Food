import 'package:flutter_application_1/api/api_client.dart';
import 'package:dio/dio.dart';

class HomeData {
  final int caloriesConsumed;
  final int caloriesTarget;
  final bool reachedTarget;

  HomeData({
    required this.caloriesConsumed,
    required this.caloriesTarget,
    required this.reachedTarget,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) {
    return HomeData(
      caloriesConsumed: json['consumed_calories'],
      caloriesTarget: json['target_calories'],
      reachedTarget: json['reached_target'],
    );
  }
}

class ApiHomePage {
  Future<HomeData> fetchHomeData({
    required int userId,
  }) async {
    final Response response = await dio.post(
      "/user/home",
      data: {
        "user_id": userId,
      },
    );

    return HomeData.fromJson(response.data);
  }
}
