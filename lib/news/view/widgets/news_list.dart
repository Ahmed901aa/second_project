import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
    return ChangeNotifierProvider(
      create: (_) => viewModel..getNews(widget.sourceId),
      child: Consumer<NewsViewModel>(
        builder: (_, viewModel, __) {
          if (viewModel.isloding) {
            return const LodingIndicator();
          } else if (viewModel.errorMassage != null) {
            return ErrorIndicator(viewModel.errorMassage!);
          }
          return ListView.builder(
            itemBuilder: (_, index) => NewsItem(viewModel.newsList[index]),
            itemCount: viewModel.newsList.length,
          );
        },
      ),
    );
  }
}