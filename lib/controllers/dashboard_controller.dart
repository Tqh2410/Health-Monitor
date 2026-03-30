import 'package:flutter/material.dart';

import '../models/activity_model.dart';
import '../models/food_model.dart';
import '../models/sleep_model.dart';
import '../services/local_db_service.dart';

class DashboardController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();

  int stepsToday = 0;
  double caloriesIn = 0;
  double caloriesOut = 0;
  double sleepHours = 0;

  Future<void> loadSummary(String userId) async {
    final activities = await _localDb.getAll('activities', userId);
    final foods = await _localDb.getAll('foods', userId);
    final sleeps = await _localDb.getAll('sleeps', userId);

    stepsToday = activities
        .map(ActivityModel.fromJson)
        .fold<int>(0, (sum, item) => sum + item.steps);
    caloriesOut = activities
        .map(ActivityModel.fromJson)
        .fold<double>(0, (sum, item) => sum + item.caloriesBurned);
    caloriesIn = foods
        .map(FoodModel.fromJson)
        .fold<double>(0, (sum, item) => sum + item.calories);
    sleepHours = sleeps
        .map(SleepModel.fromJson)
        .fold<double>(0, (sum, item) {
      final duration = item.sleepEnd.difference(item.sleepStart).inMinutes / 60.0;
      return sum + duration;
    });

    notifyListeners();
  }
}
