import 'package:flutter/material.dart';
import 'package:news/models/article_model.dart';
import 'package:news/widget/news_tile.dart';

class NewsListViews extends StatelessWidget {
  final List<ArticleModel> articles;

  const NewsListViews({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 26),
            child: NewsTile(
              articleModel: articles[index],
            ),
          );
        },
        childCount: articles.length,
      ),
    );
  }
}
