import 'package:flutter/material.dart';
import 'package:second_project/news/data/repository/news_repository.dart';
import 'package:second_project/sources/service_locator.dart';
import 'package:second_project/sources/data/models/news_respones/article.dart';

class NewsViewModel with ChangeNotifier{
   final NewsRepository  newsRepository;

   NewsViewModel()
   : newsRepository = NewsRepository(newsDataSource: ServiceLocator.newsDataSource);
  
  List<Article> newsList =[];
  bool isloding = false;
  String? errorMassage;

  Future<void> getNews(String sourceId)async{
    isloding = true;
    notifyListeners();
    try{
     newsList = await newsRepository.getNews(sourceId);
     
    }
    catch(error){
      errorMassage = error.toString();
    }
    isloding = false;
    notifyListeners();
  }
} 