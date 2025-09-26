import 'package:flutter/material.dart';
import 'package:news_app/controllers/news_provider.dart';
import 'package:news_app/views/news_details.dart';
import 'package:news_app/views/search_screen.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NewsProvider()..getTopNews(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "News App",
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  final categories = const ["business", "sports", "technology", "health", "entertainment"];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return DefaultTabController(
      length: categories.length + 1,
      child: Scaffold(
        appBar: AppBar(
          title:  Center(child: Center(child: Text("Daily News"))),
          actions: [
            IconButton(
              icon:  Icon(Icons.search),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>  SearchScreen()),
              ),
            )
          ],
          bottom: TabBar(
            isScrollable: true,
            tabs: [const Tab(text: "Top"), ...categories.map((c) => Tab(text: c))],
            onTap: (i) {
              if (i == 0) {
                context.read<NewsProvider>().getTopNews();
              } else {
                context.read<NewsProvider>().getCategoryNews(categories[i - 1]);
              }
            },
          ),
        ),
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: provider.articles.length,
                itemBuilder: (_, i) {
                  final a = provider.articles[i];
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Card(elevation: 2,
                      child: ListTile(
                        leading: a.urlToImage != null
                            ? Image.network(a.urlToImage!, width: 80, fit: BoxFit.cover)
                            : const Icon(Icons.image,size: 60,),
                        title: Text(a.title ?? "",style: TextStyle(fontWeight: FontWeight.bold),),
                        subtitle: Text(a.description ?? ""),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => NewsDetail(article: a)),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
