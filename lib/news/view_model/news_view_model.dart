
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/news/data/repository/news_repository.dart';
import 'package:second_project/news/view_model/news_state.dart';
import 'package:second_project/sources/service_locator.dart';



class NewsViewModel extends Cubit<NewsState> {
 late final NewsRepository newsRepository;
  NewsViewModel()
  : super(NewsInitial()){
    newsRepository = NewsRepository(newsDataSource: ServiceLocator.newsDataSource);
  }
  Future<void> getNews(String sourceId)async{
    emit(GetNewsLoading());
    try{
      final news = await newsRepository.getNews(sourceId);
      emit(GetNewsSuccess(news));
    }catch(error){
      emit(GetNewsError(error.toString()));
    }
  }
  }



