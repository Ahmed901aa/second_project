import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/news/view_model/news_state.dart';
import 'package:second_project/news/view_model/news_view_model.dart';
import 'package:second_project/news/view/widgets/news_item.dart';
import 'package:second_project/shared/widgets/error_indicator.dart';
import 'package:second_project/shared/widgets/loding_indicator.dart';

class NewsList extends StatefulWidget {
  const NewsList(
    this.sourceId,
    {super.key});

  final String sourceId;

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  final viewModel = NewsViewModel();

  
  @override
  Widget build(BuildContext context) {
    viewModel.getNews(widget.sourceId);

    return BlocProvider(
      create: (_) => viewModel..getNews(widget.sourceId),
      child: BlocBuilder<NewsViewModel, NewsState>(
        builder: (context, state) {
          if (state is GetNewsLoading) {
            return const LodingIndicator();
          } else if (state is GetNewsError) {
            return ErrorIndicator(state.massage);
          } else if (state is GetNewsSuccess) {
            return ListView.builder(
              itemBuilder: (_, index) => NewsItem(state.news[index]),
              itemCount: state.news.length,
            );
          }else{
            return const SizedBox();
          }
        },
      ),
    );
  }
}