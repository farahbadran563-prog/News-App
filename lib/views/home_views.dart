import 'package:flutter/material.dart';
import 'package:news/views/news_list_vew_bilder.dart';
import 'package:news/widget/category_list_view.dart';

class HomeViews extends StatelessWidget {
  const HomeViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'News',
              style: TextStyle(color: Colors.black),
            ),
            Text(
              'Cloud',
              style: TextStyle(color: Colors.orange),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: const [
            // قائمة الأقسام
            SliverToBoxAdapter(
              child: CategoriesListView(),
            ),
            // مسافة بسيطة بين الأقسام والأخبار
            SliverToBoxAdapter(
              child: SizedBox(height: 32),
            ),
            // الأخبار (Sliver جاهز – بدون SliverToBoxAdapter)
            NewsListVewBilder(
              category: 'general',
            ),
          ],
        ),
      ),
    );
  }
}

        //child: Column(
        //  children: [
        //  SizedBox(
        //  height: 16,
        //),
        //    CategoriesListView(),
        //   SizedBox(
        //      height: 32,
        //    ),
        //    Expanded(child: NewsListViews())
        //  ],
        //),
     // ),
    //);
  //}
//}
