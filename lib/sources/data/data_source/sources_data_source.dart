import 'package:second_project/news/data/models/sources_response.dart';
import 'package:second_project/sources/data/models/news_respones/source.dart';

abstract class SourcesDataSource {
Future<List<Source>>  getSources(String categoryID);
}