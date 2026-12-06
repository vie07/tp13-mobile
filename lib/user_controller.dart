import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  // Mengambil semua data users secara real-time (Stream)
  Stream<QuerySnapshot> StreamUsers() {
    return _usersCollection.orderBy('createdAt', descending: true).snapshots();
  }

  // Menambahkan data users ke dalam database
  Future<void> createUsers(String name, String description) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}