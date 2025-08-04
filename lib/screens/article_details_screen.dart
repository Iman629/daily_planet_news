import 'package:flutter/material.dart';
import '../models/article_model.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.title)),
      body: WebViewWidget(
          controller: WebViewController()..loadRequest(Uri.parse(article.url))),
    );
  }

  WebViewWidget({required WebViewController controller}) {}
}

class WebViewController {
  loadRequest(Uri parse) {}
}
