import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/sleep_model.dart';
import '../services/local_db_service.dart';

class SleepController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();
  final Uuid _uuid = const Uuid();

  List<SleepModel> sleeps = [];

  Future<void> loadSleeps(String userId) async {
    final data = await _localDb.getAll('sleeps', userId);
    sleeps = data.map(SleepModel.fromJson).toList();
    notifyListeners();
  }

  Future<void> logSleep({
    required String userId,
    required DateTime start,
    required DateTime end,
    required int quality,
  }) async {
    final item = SleepModel(
      id: _uuid.v4(),
      userId: userId,
      sleepStart: start,
      sleepEnd: end,
      qualityScore: quality,
    );
    await _localDb.upsert('sleeps', item.id, item.toJson());
    sleeps.insert(0, item);
    notifyListeners();
  }
}
