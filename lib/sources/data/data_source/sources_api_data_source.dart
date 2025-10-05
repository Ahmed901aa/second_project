import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:second_project/shared/api_constans.dart';
import 'package:second_project/sources/data/models/sources_response.dart';
import 'package:second_project/sources/data/data_source/sources_data_source.dart';
import 'package:second_project/sources/data/models/news_respones/source.dart';

class SourcesApiDataSource extends SourcesDataSource  {
   @override
     Future <List<Source>> getSources(String categoryId) async{
    final uri = Uri.https(
       ApiConstants.baseUrl,
    ApiConstants.sourceEndPoint,
    {
      'category': categoryId,
      'apiKey': ApiConstants.apiKey,
    }
    );
    final response = await http.get(uri);
    final json = jsonDecode(response.body);
    final sourcesResponse = SourcesResponse.fromJson(json);
    if(sourcesResponse.status == 'ok' && sourcesResponse.sources != null){
      return sourcesResponse.sources!;
    }else{
      throw Exception('Failed to get sources');
    }
}
}