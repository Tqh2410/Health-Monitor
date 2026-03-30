import 'package:cloud_firestore/cloud_firestore.dart';

import 'firestore_service.dart';
import 'local_db_service.dart';

class SyncService {
  SyncService({required this.firestore, required this.localDb});

  final FirestoreService firestore;
  final LocalDbService localDb;

  Future<void> pushCollection({
    required String userId,
    required String table,
    required String collectionPath,
  }) async {
    final records = await localDb.getAll(table, userId);
    for (final record in records) {
      final id = record['id'] as String;
      await firestore.setDocument(
        '$collectionPath/$id',
        record,
        options: SetOptions(merge: true),
      );
    }
  }

  Future<void> pullCollection({
    required String userId,
    required String table,
    required String collectionPath,
  }) async {
    final snapshot = await firestore.collection(collectionPath).get();
    for (final doc in snapshot.docs) {
      final data = doc.data();
      if (data['userId'] == userId) {
        await localDb.upsert(table, doc.id, data);
      }
    }
  }
}
