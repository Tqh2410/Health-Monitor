import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> collection(String path) {
    return _db.collection(path);
  }

  Future<void> setDocument(
    String path,
    Map<String, dynamic> data, {
    SetOptions? options,
  }) {
    return _db.doc(path).set(data, options);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument(String path) {
    return _db.doc(path).get();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> listenCollection(String path) {
    return _db.collection(path).snapshots();
  }

  Future<void> deleteDocument(String path) {
    return _db.doc(path).delete();
  }
}
