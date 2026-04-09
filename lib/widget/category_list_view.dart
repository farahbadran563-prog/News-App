import 'package:flutter/material.dart';
import 'package:news/models/category_modle.dart';
import 'package:news/widget/category_card.dart';


class CategoriesListView extends StatelessWidget {
   const CategoriesListView({
    super.key,
  });
final List <CategoryModle>  categories=const [
   CategoryModle(image: 'images/business.avif', categoryName: 'Busniess'),
   CategoryModle(image: 'images/entertaiment.avif', categoryName: 'Entertaiment'),
   CategoryModle(image: 'images/health.avif', categoryName: 'Health'),
   CategoryModle(image: 'images/science.avif', categoryName: 'Science') ,
   CategoryModle(image: 'images/sports.avif', categoryName: 'Sports'),
   CategoryModle(image: 'images/technology.jpeg', categoryName: 'Technology'),
   CategoryModle(image: 'images/general.avif', categoryName: 'General'),
];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length ,
        itemBuilder: (context,index) =>  CategoryCard(
          category: categories[index],
        ),
      
      ),
    );
  }
}