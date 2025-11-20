import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _notes => _db.collection('notes');

  Stream<List<Note>> streamNotes(String uid) {
    return _notes
        .where('uid', isEqualTo: uid)
        // .orderBy('updatedAt', descending: true) // Commented: requires composite index
        .snapshots()
        .map((snap) => snap.docs.map((d) => Note.fromDoc(d)).toList());
  }

  Future<void> addNote({required String uid, required String title, required String content}) async {
    final now = DateTime.now();
    await _notes.add({
      'uid': uid,
      'title': title,
      'content': content,
      'createdAt': Timestamp.fromDate(now),
      'updatedAt': Timestamp.fromDate(now),
    });
  }

  Future<void> updateNote({required String id, required String title, required String content}) async {
    final now = DateTime.now();
    await _notes.doc(id).update({
      'title': title,
      'content': content,
      'updatedAt': Timestamp.fromDate(now),
    });
  }

  Future<void> deleteNote(String id) async => _notes.doc(id).delete();
}