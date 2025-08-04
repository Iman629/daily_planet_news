import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class SavedArticlesScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  SavedArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Saved Articles")),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firebaseService.getSavedArticles(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return const Center(child: Text("No saved articles yet."));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return ListTile(
                leading: data['imageUrl'] != null
                    ? Image.network(data['imageUrl'],
                        width: 100, fit: BoxFit.cover)
                    : const Icon(Icons.article),
                title: Text(data['title'] ?? 'No Title'),
                subtitle: Text(data['description'] ?? 'No Description'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await _firebaseService.deleteArticle(doc.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Bookmark removed")),
                    );
                  },
                ),
                onTap: () {
                  final url = data['url'] ?? '';
                  if (url.isNotEmpty) {
                    Navigator.pushNamed(context, '/webview', arguments: url);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
