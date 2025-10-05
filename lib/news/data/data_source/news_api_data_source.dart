import 'package:second_project/sources/data/models/news_respones/news_respones.dart';
import 'package:second_project/sources/data/models/news_respones/article.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:second_project/shared/api_constans.dart';
import 'package:second_project/news/data/data_source/news_data_source.dart';


class NewsApiDataSource implements NewsDataSource{
   Future<List<Article>> getNews(String sourceId)async{
   final uri = Uri.https(
      ApiConstants.baseUrl,
    ApiConstants.newsEndPoint,
      {
         'sources': sourceId,
         'apiKey': ApiConstants.apiKey,
      }
   );
   final respone = await http.get(uri);
  final json =  jsonDecode(respone.body);
  final newsRespones = NewsRespones.fromJson(json);
  if(newsRespones.status == 'ok' && newsRespones.articles != null){
    return newsRespones.articles!;
  }else{
    throw Exception('Failed to get news');
  }
}
}