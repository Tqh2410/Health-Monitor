import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/activity_model.dart';
import '../services/local_db_service.dart';
import '../services/location_service.dart';
import '../services/sensor_service.dart';

class ActivityController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();
  final SensorService _sensorService = SensorService();
  final LocationService _locationService = LocationService();
  final Uuid _uuid = const Uuid();

  List<ActivityModel> activities = [];
  int currentSteps = 0;
  double currentDistance = 0;

  StreamSubscription? _stepSub;

  void startStepTracking() {
    _stepSub?.cancel();
    _stepSub = _sensorService.stepCountStream().listen((event) {
      currentSteps = event.steps;
      notifyListeners();
    });
  }

  void stopStepTracking() {
    _stepSub?.cancel();
  }

  Future<void> logActivity({
    required String userId,
    required String type,
    required DateTime start,
    required DateTime end,
    int steps = 0,
    double distanceMeters = 0,
    double caloriesBurned = 0,
  }) async {
    final activity = ActivityModel(
      id: _uuid.v4(),
      userId: userId,
      type: type,
      startTime: start,
      endTime: end,
      steps: steps,
      distanceMeters: distanceMeters,
      caloriesBurned: caloriesBurned,
      notes: null,
    );
    await _localDb.upsert('activities', activity.id, activity.toJson());
    activities.insert(0, activity);
    notifyListeners();
  }

  Future<void> loadActivities(String userId) async {
    final data = await _localDb.getAll('activities', userId);
    activities = data.map(ActivityModel.fromJson).toList();
    notifyListeners();
  }

  Future<double> captureDistanceSample() async {
    final start = await _locationService.currentPosition();
    await Future.delayed(const Duration(seconds: 3));
    final end = await _locationService.currentPosition();
    currentDistance = _locationService.distanceMeters(start, end);
    notifyListeners();
    return currentDistance;
  }

  @override
  void dispose() {
    _stepSub?.cancel();
    super.dispose();
  }
}
