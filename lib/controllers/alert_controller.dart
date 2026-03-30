import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/alert_event.dart';
import '../services/local_db_service.dart';
import '../services/notification_service.dart';

class AlertController extends ChangeNotifier {
  final LocalDbService _localDb = LocalDbService();
  final Uuid _uuid = const Uuid();

  List<AlertEvent> alerts = [];

  Future<void> loadAlerts(String userId) async {
    final data = await _localDb.getAll('alerts', userId);
    alerts = data.map(AlertEvent.fromJson).toList();
    notifyListeners();
  }

  Future<void> createAlert({
    required String userId,
    required String type,
    required String message,
  }) async {
    final alert = AlertEvent(
      id: _uuid.v4(),
      userId: userId,
      type: type,
      triggeredAt: DateTime.now(),
      message: message,
    );
    await _localDb.upsert('alerts', alert.id, alert.toJson());
    alerts.insert(0, alert);
    await NotificationService.showInstant(
      id: alerts.length,
      title: 'Health Alert',
      body: message,
    );
    notifyListeners();
  }
}
