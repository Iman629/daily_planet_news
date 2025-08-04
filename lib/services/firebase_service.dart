import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/article_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveArticle(Article article) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('bookmarks')
        .add({
      'title': article.title,
      'url': article.url,
      'imageUrl': article.imageUrl,
      'description': article.description,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteArticle(String docId) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('bookmarks')
        .doc(docId)
        .delete();
  }

  Stream<QuerySnapshot> getSavedArticles() {
    final user = _auth.currentUser;
    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('bookmarks')
        .orderBy('savedAt', descending: true)
        .snapshots();
  }

  login(String text, String text2) {}

  register(String text, String text2) {}
}
