class NewsModel {
  final String? title;
  final String? description;
  final String? urlToImage;
  final String? author;
  final String? content;

  NewsModel({
    this.title,
    this.description,
    this.urlToImage,
    this.author,
    this.content,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json["title"],
      description: json["description"],
      urlToImage: json["urlToImage"],
      author: json["author"],
      content: json["content"],
    );
  }
}
