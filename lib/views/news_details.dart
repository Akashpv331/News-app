import 'package:flutter/material.dart';
import 'package:news_app/model/news_model.dart';

class NewsDetail extends StatelessWidget {
  final NewsModel article;
  const NewsDetail({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(article.author ?? "News"))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (article.urlToImage != null)
            Image.network(article.urlToImage!, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Text(article.title ?? "",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(article.description ?? ""),
          const SizedBox(height: 10),
          Text(article.content ?? "No content available"),
        ],
      ),
    );
  }
}
