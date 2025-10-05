import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:second_project/shared/app_theme.dart';
import 'package:second_project/sources/data/models/news_respones/article.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  const NewsItem(
    this.news,
    {super.key});
 final Article news;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: CachedNetworkImage(
              imageUrl: news.urlToImage ?? '',
              fit: BoxFit.fill,
              height: MediaQuery.of(context).size.height * 0.25,
              width: double.infinity,
            ),
          ),
          SizedBox(height: 4),
          Text(
            news.source?.name ?? '',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppTheme.gray,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            news.title ?? '',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              timeago.format(DateTime.now()),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppTheme.gray,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
