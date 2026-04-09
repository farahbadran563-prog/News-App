import 'package:flutter/material.dart';
//import 'package:news/services/news_service.dart';
import 'package:news/views/home_views.dart';
//import 'package:dio/dio.dart';


void main() {
  //NewsService(dio: Dio()).getNews();
  runApp(const NewsApp());
}



class NewsApp extends StatelessWidget { 
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeViews(),
    );
  }
}
