import 'package:second_project/sources/data/models/news_respones/source.dart';

abstract class SourceState {}

class SourceInitial extends SourceState {}

class GetSourcesLoading extends SourceState {}

class GetSourcesSuccess extends SourceState {
  final List<Source> sources;
  GetSourcesSuccess(this.sources);
}

class GetSourcesError extends SourceState {
  final String massage;
  GetSourcesError(this.massage);
}