import 'package:second_project/sources/data/models/news_respones/article.dart';

abstract class NewsState {}

class NewsInitial extends NewsState {}

class GetNewsLoading extends NewsState {}

class GetNewsSuccess extends NewsState {
  final List<Article> news;
  GetNewsSuccess(this.news);
}

class GetNewsError extends NewsState {
  final String massage;
  GetNewsError(this.massage);
}