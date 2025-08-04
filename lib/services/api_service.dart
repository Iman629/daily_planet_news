import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  final String apiKey = 'YOUR_API_KEY_HERE'; // Replace with your key

  Future<List<Article>> fetchTopHeadlines() async {
    final url = Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List articles = data['articles'];

        return articles.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load articles");
      }
    } catch (e) {
      print("API Error: $e");
      return [];
    }
  }
}
