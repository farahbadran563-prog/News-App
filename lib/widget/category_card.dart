import 'package:flutter/material.dart';
import 'package:news/models/category_modle.dart';
import 'package:news/views/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key , required this.category});

final CategoryModle category; 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context)  {
              return  CategoryView(
                category: category.categoryName,
              );
        },
        ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: SizedBox( 
          width: 200,
          height: 125,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(category.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: Colors.grey.shade300),
                ),
                Container(
                  alignment: Alignment.center,
                  color: Colors.black26,
                  child: Text(
                    category.categoryName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
