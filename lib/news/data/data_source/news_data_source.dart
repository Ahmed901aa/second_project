import 'package:second_project/sources/data/models/news_respones/article.dart';

abstract class NewsDataSource {
  Future<List<Article>> getNews(String sourceId);
}