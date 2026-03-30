import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/sos_event.dart';
import 'firestore_service.dart';

class SosService {
  SosService({required this.firestore});

  final FirestoreService firestore;

  Future<void> sendSos(SosEvent event) {
    return firestore.setDocument(
      'users/${event.userId}/sos/${event.id}',
      event.toJson(),
      options: SetOptions(merge: true),
    );
  }
}
