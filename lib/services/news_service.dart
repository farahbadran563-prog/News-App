import 'package:dio/dio.dart';
import 'package:news/models/article_model.dart';

class  NewsService {
  final Dio dio;
  NewsService({required this.dio});

Future<List<ArticleModel>> getTopHeadlines({required String category}) async { 


return await Future.delayed(const Duration(seconds: 3),()async
    { 
      try {    //// اي ريكويست فيه عملية انتظار لازم احطو بين تراي و كاس 
       var response = await dio.get( 
        'https://newsapi.org/v2/top-headlines?apikey=d97d541f98f345c4ad97986932ed681e&country=us&category=$category');
        
      Map<String, dynamic> jsonData = response.data;
       
      List<dynamic> articles = jsonData['articles'];
       
      List<ArticleModel> articlesList = [];   
       
      for (var article in articles) {
        ArticleModel articleModel = 
        ArticleModel(
         
          image:article['urlToImage']  , 
          title: article['title'],
           subTitle: article['description'],
           );     
        articlesList.add(articleModel);
      }
      //print(articlesList);
      return articlesList;
     } 
     catch (e) {
      return [];
      
     } 
     
    });
   
  }


}