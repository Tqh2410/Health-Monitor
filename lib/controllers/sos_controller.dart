import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/sos_event.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';
import '../services/sos_service.dart';

class SosController extends ChangeNotifier {
  final LocationService _locationService = LocationService();
  final SosService _sosService = SosService(firestore: FirestoreService());
  final Uuid _uuid = const Uuid();

  bool isSending = false;
  String? lastStatus;

  Future<void> sendSos({required String userId, String? message}) async {
    isSending = true;
    notifyListeners();

    try {
      final position = await _locationService.currentPosition();
      final event = SosEvent(
        id: _uuid.v4(),
        userId: userId,
        latitude: position.latitude,
        longitude: position.longitude,
        sentAt: DateTime.now(),
        message: message,
      );
      await _sosService.sendSos(event);
      lastStatus = 'SOS sent';
    } catch (err) {
      lastStatus = err.toString();
    } finally {
      isSending = false;
      notifyListeners();
    }
  }
}
