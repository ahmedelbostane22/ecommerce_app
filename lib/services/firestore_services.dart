import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  FirestoreServices._();

  static final instance = FirestoreServices._();

  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  Future<void> setData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    final ref = firestore.doc(path);
    await ref.set(data);
  }

  Future<void> deleteData({required String path}) async {
    final ref = firestore.doc(path);
    await ref.delete();
  }

  Stream<List<T>> collectionStream<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
    Query<T> Function(Query<T> query)? queryBuilder,
    int Function(T lhs, T rhs)? sort,
  }) {
    Query<T> query = firestore
        .collection(path)
        .withConverter<T>(
          fromFirestore: (snapshot, _) =>
              builder(snapshot.data()!, snapshot.id),
          toFirestore: (value, _) => {},
        );
    if (queryBuilder != null) {
      query = queryBuilder(query);
    }
    final snapshots = query.snapshots();
    return snapshots.map((snapshot) {
      final result = snapshot.docs
          .map((doc) => builder(doc.data() as Map<String, dynamic>, doc.id))
          .where((doc) => doc != null)
          .toList();
      if (sort != null) {
        result.sort(sort);
      }
      return result;
    });
  }

  Future<List<T>> getCollection<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
    Query<Map<String, dynamic>> Function(Query<Map<String, dynamic>> query)?
    queryBuilder,
    int Function(T lhs, T rhs)? sort,
  }) async {
    Query<Map<String, dynamic>> query = firestore.collection(path);

    if (queryBuilder != null) {
      query = queryBuilder(query);
    }

    final snapshot = await query.get();

    final result = snapshot.docs.map((doc) {
      final data = doc.data();
      return builder(data, doc.id);
    }).toList();

    if (sort != null) {
      result.sort(sort);
    }

    return result;
  }

  Future<T?> getDocument<T>({
    required String path,
    required T Function(Map<String, dynamic> data, String documentId) builder,
  }) async {
    final doc =  firestore.doc(path);
    final snapshot =await doc.get();
    return builder(snapshot.data()!, snapshot.id);
  }
}
