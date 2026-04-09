import 'package:flutter/material.dart';
import 'package:news/views/news_list_vew_bilder.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          NewsListVewBilder(
            category: category,
          ),
        ],
      ),
    );
  }
}
