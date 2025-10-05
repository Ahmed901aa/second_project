import 'package:second_project/sources/data/models/news_respones/source.dart';

import 'package:second_project/sources/data/data_source/sources_data_source.dart';

class SourcesRepositort {
  final SourcesDataSource dataSource;

  SourcesRepositort(this.dataSource);

 Future<List<Source>> getSources(String categoryID)async{
    return dataSource.getSources(categoryID);

 }
}