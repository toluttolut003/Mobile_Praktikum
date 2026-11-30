import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

class ApiService {
  static const _apiKey = '6f7f3d1f590a4909813e225d863944b3';
  static const _baseUrl = 'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=$_apiKey';

  Future<List<Article>>fetchArticles()async{
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200){
        final Map<String, dynamic> json = jsonDecode(response.body);
        final List<dynamic> articlesJson = json['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('failed to load articles');
      }
    } catch (e) {
      throw Exception('failed to connect to the server:$e');
    }
  }
}