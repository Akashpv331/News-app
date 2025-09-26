import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/model/news_model.dart';

class ApiService {
  final String apiKey = "351b99d281b94177abcdd9425d8698e4"; 
  final String baseUrl = "https://newsapi.org/v2";
                                                        
  Future<List<NewsModel>> fetchTopHeadlines() async {
  final url = Uri.parse("$baseUrl/top-headlines?country=us&apiKey=$apiKey");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    print("API Response: $data"); 
    final List articles = data["articles"];
    return articles.map((e) => NewsModel.fromJson(e)).toList();
  } else {
    throw Exception("Failed to load news");
  }
}


  // Future<List<NewsModel>> fetchByCategory(String category) async {
  //   final url =
  //       Uri.parse("$baseUrl/top-headlines?country=in&category=$category&apiKey=$apiKey");
  //   final response = await http.get(url);

  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //      print("API Response: $data"); 
  //     final List articles = data["articles"];
  //     return articles.map((e) => NewsModel.fromJson(e)).toList();
  //   } else {
  //     throw Exception("Failed to load category news");
  //   }
  // }

Future<List<NewsModel>> fetchByCategory(String category) async {
  final url = Uri.parse(
    "$baseUrl/top-headlines?country=us&category=$category&apiKey=$apiKey"
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    print("API Response: $data");
    final List articles = data["articles"];
    return articles.map((e) => NewsModel.fromJson(e)).toList();
  } else {
    throw Exception("Failed to load category news");
  }
}


  Future<List<NewsModel>> searchNews(String query) async {
    final url = Uri.parse("$baseUrl/everything?q=$query&apiKey=$apiKey");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
       print("API Response: $data"); 
      final List articles = data["articles"];
      return articles.map((e) => NewsModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to search news");
    }
  }
}
