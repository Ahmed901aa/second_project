class SourceModel {
  final int? id;
  final String? name;
  final String? title;
  final String? content;
  final String? author;
  final String? publishedAt;
  final String? category;
  final String? imageUrl;
  final String? source;
  final String? url;
  final String? description;

  SourceModel({
    this.id,
    this.name,
    this.title,
    this.content,
    this.author,
    this.publishedAt,
    this.category,
    this.imageUrl,
    this.source,
    this.url,
    this.description,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: json['id'],
      name: json['name'],
      title: json['title'],
      content: json['content'],
      author: json['author'],
      publishedAt: json['publishedAt'],
      category: json['category'],
      imageUrl: json['imageUrl'],
      source: json['source'],
      url: json['url'],
      description: json['description'],
    );
  }

  @override
  String toString() {
    return 'NewsModel(id: $id, title: $title, author: $author, category: $category)';
  }
}
