import 'package:flutter/material.dart';
import 'package:news_app/controllers/news_provider.dart';
import 'package:news_app/views/news_details.dart';
import 'package:provider/provider.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: ctrl,
          decoration: const InputDecoration(hintText: "Search news..."),
          onSubmitted: (v) => context.read<NewsProvider>().searchNews(v),
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.articles.length,
              itemBuilder: (_, i) {
                final a = provider.articles[i];   
                return Card(elevation: 1,
               
                  child: ListTile(
                    title: Text(a.title ?? ""),
                    subtitle: Text(a.description ?? ""),
                     leading:
                             Image.network(a.urlToImage!, width: 80, fit: BoxFit.cover) ,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => NewsDetail(article: a)),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
