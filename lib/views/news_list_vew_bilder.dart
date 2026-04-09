
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/models/article_model.dart';
import 'package:news/services/news_service.dart';
import 'package:news/widget/news_list_view.dart';

class NewsListVewBilder extends StatefulWidget {
  const NewsListVewBilder({super.key, required this.category});

  final String category;

  @override
  State<NewsListVewBilder> createState() => _NewsListVewBilderState();
}

class _NewsListVewBilderState extends State<NewsListVewBilder> {
  late Future<List<ArticleModel>> future;

  @override
  void initState() {
    super.initState();
    future = NewsService(dio: Dio()).getTopHeadlines(
      category: widget.category,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // حالة التحميل
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: CiscularProgress(),
            ),
          );
        } else if (snapshot.hasError) {
          // حالة وجود خطأ
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: ErrorMessage(),
            ),
          );
        } else if (snapshot.hasData) {
          // حالة البيانات جاهزة
          return NewsListViews(
            articles: snapshot.data!,
          );
        } else {
          // حالة عدم وجود بيانات ولا خطأ (نادرًا)
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text('No data'),
            ),
          );
        }
      },
    );
  }
}

class CiscularProgress extends StatelessWidget {
  const CiscularProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator();
  }
}

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key});

  final String message = 'Oops, there was an error, try later';

  @override
  Widget build(BuildContext context) {
    return Text(message);
  }
}




















  //bool isLoading = true;
  //@override
  //void initState() {
   // super.initState();
   //  getGenralNews();

  //}
//Future<void> getGenralNews() async {
 //   articles =await NewsService (dio: Dio()).getNews();
  //  isLoading = false;
   // setState(() {
    //});
 // }

//isLoading?Center(child: CircularProgressIndicator()):
  //  articles.isNotEmpty?NewsListViews(
    //  articles: articles,
    //) :SliverToBoxAdapter(
     // child: Center(
       // child: Text(' oops there was an error ')
        //)
        //);