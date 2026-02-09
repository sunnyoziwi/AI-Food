import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'api_client.dart';


final dio = Dio(
  BaseOptions(
    baseUrl: "http://10.0.2.2:8000", // Android emulator
    // iOS simulator: http://localhost:8000
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
    headers: {
      "Content-Type": "application/json",
    },
  ),
);
