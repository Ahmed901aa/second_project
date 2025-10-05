import 'package:second_project/sources/data/models/news_respones/article.dart';
import 'package:second_project/news/data/data_source/news_data_source.dart';

class NewsRepository {
  final NewsDataSource newsDataSource;
  NewsRepository({required this.newsDataSource});

  Future<List<Article>> getNews(String sourceId) async {
    return newsDataSource.getNews(sourceId);
  }
}