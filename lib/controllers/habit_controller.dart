import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/habit_model.dart';
import '../services/local_db_service.dart';

class HabitController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();
  final Uuid _uuid = const Uuid();

  List<HabitModel> habits = [];

  Future<void> loadHabits(String userId) async {
    final data = await _localDb.getAll('habits', userId);
    habits = data.map(HabitModel.fromJson).toList();
    notifyListeners();
  }

  Future<void> createHabit({
    required String userId,
    required String title,
    required int targetPerDay,
  }) async {
    final habit = HabitModel(
      id: _uuid.v4(),
      userId: userId,
      title: title,
      targetPerDay: targetPerDay,
      currentStreak: 0,
      updatedAt: DateTime.now(),
    );
    await _localDb.upsert('habits', habit.id, habit.toJson());
    habits.insert(0, habit);
    notifyListeners();
  }

  Future<void> incrementStreak(HabitModel habit) async {
    final updated = HabitModel(
      id: habit.id,
      userId: habit.userId,
      title: habit.title,
      targetPerDay: habit.targetPerDay,
      currentStreak: habit.currentStreak + 1,
      updatedAt: DateTime.now(),
    );
    await _localDb.upsert('habits', updated.id, updated.toJson());
    habits = habits.map((h) => h.id == updated.id ? updated : h).toList();
    notifyListeners();
  }
}
