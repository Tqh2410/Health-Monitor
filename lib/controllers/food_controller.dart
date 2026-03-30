import 'dart:io';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/food_model.dart';
import '../services/ai_service.dart';
import '../services/camera_service.dart';
import '../services/local_db_service.dart';
import '../services/speech_service.dart';

class FoodController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();
  final CameraService _cameraService = CameraService();
  final SpeechService _speechService = SpeechService();
  final Uuid _uuid = const Uuid();

  AiService? _aiService;
  List<FoodModel> foods = [];
  bool isBusy = false;

  void configureAi(String apiKey) {
    _aiService = AiService(apiKey: apiKey);
  }

  Future<void> loadFoods(String userId) async {
    final data = await _localDb.getAll('foods', userId);
    foods = data.map(FoodModel.fromJson).toList();
    notifyListeners();
  }

  Future<FoodModel> addFood({
    required String userId,
    required String name,
    required double calories,
    String? photoUrl,
  }) async {
    final food = FoodModel(
      id: _uuid.v4(),
      userId: userId,
      name: name,
      calories: calories,
      loggedAt: DateTime.now(),
      photoUrl: photoUrl,
      notes: null,
    );
    await _localDb.upsert('foods', food.id, food.toJson());
    foods.insert(0, food);
    notifyListeners();
    return food;
  }

  Future<Map<String, dynamic>> captureAndRecognize() async {
    if (_aiService == null) {
      throw StateError('AI service not configured');
    }
    isBusy = true;
    notifyListeners();

    try {
      await _cameraService.initialize();
      final photo = await _cameraService.takePicture();
      final result = await _aiService!.recognizeFood(File(photo.path));
      return result;
    } finally {
      isBusy = false;
      _cameraService.dispose();
      notifyListeners();
    }
  }

  Future<String> captureVoiceNotes() async {
    return _speechService.listenOnce();
  }
}
