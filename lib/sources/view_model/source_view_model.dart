import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/sources/data/data_source/sources_api_data_source.dart';
import 'package:second_project/sources/data/models/news_respones/source.dart';
import 'package:second_project/sources/data/repository/sources_repositort.dart';
import 'package:second_project/sources/service_locator.dart';
import 'package:second_project/sources/view_model/source_state.dart';


class SourceViewModel extends Cubit<SourceState> {
   late final SourcesRepositort repositort;
  
  SourceViewModel() : super(SourceInitial()){
    repositort = SourcesRepositort(ServiceLocator.sourcesDataSource);
  }
  Future <void> getSources(String categoryId)async{
    emit(GetSourcesLoading());
    try{
      final sources = await repositort.getSources(categoryId);
      emit(GetSourcesSuccess(sources));
    }catch(error){
      emit(GetSourcesError(error.toString()));
    }
  }
}

/*class SourceViewModel with ChangeNotifier {
  
  final SourcesRepositort repositort;
  SourceViewModel() 
  : repositort = SourcesRepositort(ServiceLocator.sourcesDataSource);

  List<Source> source = [];
  bool isloding = false;
  String? errorMassage ;

  Future<void>getSource(String categoryId)async{
    isloding = true;
   // errorMassage = null; // Clear previous errors
    notifyListeners();
    try{
      source = await  repositort.getSources(categoryId);
      // Clear error on success
      
    }
    catch(error){
      errorMassage = 'Network error: ${error.toString()}';
    }
    isloding = false;
    notifyListeners();
  }
}*/