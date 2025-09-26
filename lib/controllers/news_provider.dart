import 'package:flutter/material.dart';
import 'package:news_app/model/news_model.dart';
import 'api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<NewsModel> articles = [];
  bool isLoading = false;

  Future<void> getTopNews() async {
    isLoading = true;
    notifyListeners();
    try {
      articles = await _apiService.fetchTopHeadlines();
    } catch (e) {
      debugPrint("Error: $e");
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> getCategoryNews(String category) async {
    isLoading = true;
    notifyListeners();
    try {
      articles = await _apiService.fetchByCategory(category);
    } catch (e) {
      debugPrint("Error: $e");
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> searchNews(String query) async {
    isLoading = true;
    notifyListeners();
    try {
      articles = await _apiService.searchNews(query);
    } catch (e) {
      debugPrint("Error: $e");
    }
    isLoading = false;
    notifyListeners();
  }
}
